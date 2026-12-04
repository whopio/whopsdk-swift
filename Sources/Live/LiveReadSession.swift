import Foundation

#if canImport(FoundationNetworking)
    import FoundationNetworking
#endif

struct LiveReadPolicy: Equatable {
    var maxBackoff: TimeInterval = LiveRead.defaultMaxBackoff
    var idleTimeout: TimeInterval = 45
    var steadyConnection: TimeInterval = 30
}

struct LiveReadConnection: Sendable {
    let status: Int
    let headers: [String: String]
    let chunks: AsyncThrowingStream<Data, any Error>
    let cancel: @Sendable () -> Void

    var isEventStream: Bool {
        headers.first { $0.key.caseInsensitiveCompare("Content-Type") == .orderedSame }?
            .value.range(of: LiveRead.eventStream, options: .caseInsensitive) != nil
    }
}

struct LiveReadEnvironment: Sendable {
    var open: @Sendable (Networking.URLRequest, Networking.URLSession) async throws -> LiveReadConnection
    var now: @Sendable () -> TimeInterval
    var sleep: @Sendable (TimeInterval) async throws -> Void
    var random: @Sendable () -> Double

    static let live = LiveReadEnvironment(
        open: { request, session in
            try await URLSessionLiveReadTransport(session: session).open(request)
        },
        now: { TimeInterval(DispatchTime.now().uptimeNanoseconds) / 1_000_000_000 },
        sleep: { seconds in
            try await Task.sleep(nanoseconds: LiveReadEnvironment.nanoseconds(seconds))
        },
        random: { Double.random(in: 0 ..< 1) }
    )

    /// `seconds` as `Task.sleep` takes it: none below zero or for NaN, and the longest sleep for a
    /// span past what `UInt64` holds, such as an infinite `waitFor` timeout, which would trap.
    static func nanoseconds(_ seconds: TimeInterval) -> UInt64 {
        let nanoseconds = max(0, seconds) * 1_000_000_000
        return nanoseconds < Double(UInt64.max) ? UInt64(nanoseconds) : UInt64.max
    }
}

/// One live read's connections: what it sends (`exchange.request`), how an answer is read
/// (`exchange.answer`), and the reconnects between them.
struct LiveReadSession<Answer: Sendable>: Sendable {
    private enum Outcome {
        case ended
        case dropped(cause: (any Error)?, connectedFor: TimeInterval?)
    }

    private enum Delivery {
        case ended
        case dropped(cause: (any Error)?)
    }

    let policy: LiveReadPolicy
    let onDisconnect: LiveRead.OnDisconnect?
    let exchange: LiveReadExchange<Answer>
    let environment: LiveReadEnvironment

    init(
        policy: LiveReadPolicy,
        onDisconnect: LiveRead.OnDisconnect?,
        exchange: LiveReadExchange<Answer>,
        environment: LiveReadEnvironment = .live
    ) {
        self.policy = policy
        self.onDisconnect = onDisconnect
        self.exchange = exchange
        self.environment = environment
    }

    /// Hands `yield` each answer until it returns false, the read stops being live, or the task is cancelled.
    func run(_ yield: (Answer) throws -> Bool) async throws {
        var attempt = 0
        while true {
            guard case let .dropped(cause, connectedFor) = try await connect(yield) else { return }
            try Task.checkCancellation()
            if let cause { onDisconnect?(cause) }
            if let connectedFor, connectedFor >= policy.steadyConnection {
                attempt = 0
            }
            try await environment.sleep(
                LiveRead.backoff(attempt: attempt, maxBackoff: policy.maxBackoff, random: environment.random())
            )
            attempt += 1
        }
    }

    private func connect(_ yield: (Answer) throws -> Bool) async throws -> Outcome {
        let request: Networking.URLRequest
        do {
            request = try await exchange.request()
        } catch {
            try Task.checkCancellation()
            guard LiveRead.dropsBeforeSending(error) else { throw error }
            return .dropped(cause: error, connectedFor: nil)
        }
        let connection: LiveReadConnection
        do {
            connection = try await environment.open(request, exchange.session)
        } catch {
            try Task.checkCancellation()
            if LiveRead.refusesConnection(error) { throw error }
            return .dropped(cause: error, connectedFor: nil)
        }
        defer { connection.cancel() }
        let watchdog = LiveReadWatchdog(timeout: policy.idleTimeout, sleep: environment.sleep, onIdle: connection.cancel)
        defer { watchdog.pause() }
        // When the event stream opened: an error status or a body that never finishes opens none, so
        // however long it took it never counts as a steady connection.
        var streamOpened: TimeInterval?
        do {
            switch try await deliver(connection, watchdog: watchdog, streamOpened: &streamOpened, yield) {
            case .ended:
                return .ended
            case let .dropped(cause):
                return .dropped(cause: cause, connectedFor: streamOpened.map { environment.now() - $0 })
            }
        } catch let drop as LiveReadDrop {
            try Task.checkCancellation()
            return .dropped(cause: drop.cause, connectedFor: streamOpened.map { environment.now() - $0 })
        }
    }

    private func deliver(
        _ connection: LiveReadConnection,
        watchdog: LiveReadWatchdog,
        streamOpened: inout TimeInterval?,
        _ yield: (Answer) throws -> Bool
    ) async throws -> Delivery {
        var chunks = LiveReadChunks(connection.chunks, watchdog: watchdog, idleTimeout: policy.idleTimeout)
        let status = connection.status
        guard (200 ..< 300).contains(status) else {
            guard LiveRead.isFinal(status: status) else {
                let body = try await chunks.remainder()
                return .dropped(cause: WhopSDKError.httpError(HTTPError.from(statusCode: status, data: body, jsonDecoder: Serde.jsonDecoder)))
            }
            let body = try await chunks.remainderUntilDropped()
            _ = try await exchange.answer(status, connection.headers, body)
            throw WhopSDKError.httpError(HTTPError.from(statusCode: status, data: body, jsonDecoder: Serde.jsonDecoder))
        }
        guard connection.isEventStream else {
            let body = try await chunks.remainder()
            let answer = try await exchange.answer(status, connection.headers, body)
            _ = try yield(answer)
            return .ended
        }
        streamOpened = environment.now()
        var parser = ServerSentEventParser()
        var current: LiveReadDocument?
        while let chunk = try await chunks.next() {
            for event in parser.feed(chunk) {
                switch event.name {
                case LiveRead.snapshotEvent, LiveRead.patchEvent:
                    let document = try event.name == LiveRead.patchEvent
                        ? LiveReadDocument.patched(current, by: event)
                        : LiveReadDocument(snapshot: event)
                    let answer = try await exchange.answer(status, ["Content-Type": "application/json"], document.body)
                    current = document
                    guard try yield(answer) else { return .ended }
                case LiveRead.closedEvent:
                    let closed = LiveReadClose(data: event.data)
                    switch closed.outcome {
                    case .end:
                        return .ended
                    case .reconnect:
                        return .dropped(cause: nil)
                    case .fail:
                        throw LiveRead.StreamClosedError(reason: closed.reason, status: closed.status)
                    }
                default:
                    continue
                }
            }
        }
        return .dropped(cause: LiveRead.StreamEndedError())
    }
}

struct LiveReadClose: Equatable {
    enum Outcome: Equatable {
        case end
        case fail
        case reconnect
    }

    private struct Fields: Decodable {
        let reason: String?
        let status: Int?
    }

    let reason: String
    let status: Int?

    init(reason: String, status: Int?) {
        self.reason = reason
        self.status = status
    }

    init(data: String) {
        let fields = try? JSONDecoder().decode(Fields.self, from: Data(data.utf8))
        self.init(reason: fields?.reason ?? "unknown", status: fields?.status)
    }

    var outcome: Outcome {
        switch reason {
        case "not_live":
            guard let status, !(200 ..< 300).contains(status) else { return .end }
            return .fail
        case "unreadable":
            return .fail
        default:
            return .reconnect
        }
    }
}

/// The answer a connection's events built so far, as the JSON the read decodes, and the SSE id of the event that built it.
struct LiveReadDocument {
    private static let maxSafeInteger = 9_007_199_254_740_991

    let body: Data
    let id: String?
    /// `body` as JSON, once a patch has needed it.
    private let json: JSONValue?

    init(snapshot: ServerSentEvent) {
        body = LiveRead.snapshotAnswer(snapshot.data)
        id = snapshot.id
        json = nil
    }

    private init(json: JSONValue, id: String?) throws {
        body = try JSONEncoder().encode(json)
        self.id = id
        self.json = json
    }

    /// The answer `patch` makes of `current`, which its id must follow by one. A patch that cannot make
    /// one throws `LiveRead.StreamOutOfSyncError` as a drop, so the read reconnects for a fresh snapshot.
    static func patched(_ current: LiveReadDocument?, by patch: ServerSentEvent) throws -> LiveReadDocument {
        let operations: JSONValue
        do {
            operations = try JSONDecoder().decode(JSONValue.self, from: Data(patch.data.utf8))
        } catch {
            throw outOfSync("The stream sent a stream.patch whose data is not JSON", error)
        }
        guard let current else { throw outOfSync("The stream sent a stream.patch before any answer") }
        guard follows(patch.id, current.id) else {
            throw outOfSync("The stream sent a stream.patch with id \(patch.id ?? "(none)") after the event with id \(current.id ?? "(none)")")
        }
        do {
            let answer = try current.json ?? JSONDecoder().decode(JSONValue.self, from: current.body)
            return try LiveReadDocument(json: JSONPatch.apply(operations, to: answer), id: patch.id)
        } catch {
            throw outOfSync("The stream sent a stream.patch that does not apply to its answer", error)
        }
    }

    /// Whether `id` is the decimal number one past `previous`, both at most 2^53 - 1.
    private static func follows(_ id: String?, _ previous: String?) -> Bool {
        guard let id = id.flatMap(sequenceNumber), let previous = previous.flatMap(sequenceNumber) else { return false }
        return id - 1 == previous
    }

    private static func sequenceNumber(_ text: String) -> Int? {
        guard !text.isEmpty, text.utf8.allSatisfy({ (UInt8(ascii: "0") ... UInt8(ascii: "9")).contains($0) }) else { return nil }
        return Int(text).flatMap { $0 <= maxSafeInteger ? $0 : nil }
    }

    private static func outOfSync(_ message: String, _ error: (any Error)? = nil) -> LiveReadDrop {
        LiveReadDrop(cause: LiveRead.StreamOutOfSyncError(message, error: error))
    }
}

struct LiveReadDrop: Error {
    let cause: any Error
}

private struct LiveReadChunks {
    private var iterator: AsyncThrowingStream<Data, any Error>.AsyncIterator
    private let watchdog: LiveReadWatchdog
    private let idleTimeout: TimeInterval

    init(_ chunks: AsyncThrowingStream<Data, any Error>, watchdog: LiveReadWatchdog, idleTimeout: TimeInterval) {
        iterator = chunks.makeAsyncIterator()
        self.watchdog = watchdog
        self.idleTimeout = idleTimeout
    }

    mutating func next() async throws -> Data? {
        watchdog.arm()
        defer { watchdog.pause() }
        let chunk: Data?
        do {
            chunk = try await iterator.next()
        } catch {
            throw LiveReadDrop(cause: watchdog.hasFired ? LiveRead.StreamIdleError(idleTimeout: idleTimeout) : error)
        }
        if watchdog.hasFired { throw LiveReadDrop(cause: LiveRead.StreamIdleError(idleTimeout: idleTimeout)) }
        return chunk
    }

    mutating func remainder() async throws -> Data {
        var body = Data()
        while let chunk = try await next() {
            body.append(chunk)
        }
        return body
    }

    /// The body as far as it arrives before the connection drops: a final status fails the read
    /// whether or not its body finishes.
    mutating func remainderUntilDropped() async throws -> Data {
        var body = Data()
        do {
            while let chunk = try await next() {
                body.append(chunk)
            }
        } catch is LiveReadDrop {
            try Task.checkCancellation()
        }
        return body
    }
}

/// Drops a connection that receives nothing for `timeout` seconds: armed while waiting for bytes.
final class LiveReadWatchdog: @unchecked Sendable {
    private let lock = NSLock()
    private let timeout: TimeInterval
    private let sleep: @Sendable (TimeInterval) async throws -> Void
    private let onIdle: @Sendable () -> Void
    private var timer: Task<Void, Never>?
    private var generation = 0
    private var fired = false

    init(
        timeout: TimeInterval,
        sleep: @escaping @Sendable (TimeInterval) async throws -> Void,
        onIdle: @escaping @Sendable () -> Void
    ) {
        self.timeout = timeout
        self.sleep = sleep
        self.onIdle = onIdle
    }

    var hasFired: Bool {
        lock.lock()
        defer { lock.unlock() }
        return fired
    }

    func arm() {
        lock.lock()
        defer { lock.unlock() }
        timer?.cancel()
        generation += 1
        let armed = generation
        timer = Task { [sleep, timeout] in
            do {
                try await sleep(timeout)
            } catch {
                return
            }
            self.fire(armed)
        }
    }

    func pause() {
        lock.lock()
        defer { lock.unlock() }
        timer?.cancel()
        timer = nil
        generation += 1
    }

    private func fire(_ armed: Int) {
        lock.lock()
        let fires = armed == generation && !fired
        if fires { fired = true }
        lock.unlock()
        if fires { onIdle() }
    }
}

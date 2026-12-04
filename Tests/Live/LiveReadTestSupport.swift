import Foundation
import Testing
@testable import WhopSDK

#if canImport(FoundationNetworking)
    import FoundationNetworking
#endif

struct LiveStatusError: Error, Equatable {
    let status: Int
}

struct LiveWaitTimedOut: Error {}

func liveSnapshot(_ data: String, id: Int? = nil) -> String {
    "\(id.map { "id: \($0)\n" } ?? "")event: stream.snapshot\ndata: \(data)\n\n"
}

func livePatch(_ id: Int?, _ operations: String) -> String {
    "\(id.map { "id: \($0)\n" } ?? "")event: stream.patch\ndata: \(operations)\n\n"
}

func liveJSON(_ text: String) throws -> JSONValue {
    try JSONDecoder().decode(JSONValue.self, from: Data(text.utf8))
}

func liveClosed(_ reason: String, _ status: Int?) -> String {
    "event: stream.closed\ndata: {\"reason\":\"\(reason)\",\"status\":\(status.map(String.init) ?? "null")}\n\n"
}

func liveEventually(timeout: TimeInterval = 5, _ condition: () -> Bool) async throws {
    let deadline = Date().addingTimeInterval(timeout)
    while !condition() {
        guard Date() < deadline else { throw LiveWaitTimedOut() }
        try await Task.sleep(nanoseconds: 1_000_000)
    }
}

final class LiveReceived<Value: Sendable>: @unchecked Sendable {
    private let lock = NSLock()
    private var stored: [Value] = []

    var values: [Value] {
        lock.lock()
        defer { lock.unlock() }
        return stored
    }

    func append(_ value: Value) {
        lock.lock()
        stored.append(value)
        lock.unlock()
    }
}

/// A clock that moves only when a test advances it; `sleep` waits for the clock to pass its deadline.
final class LiveManualClock: @unchecked Sendable {
    private struct Sleeper {
        let id: Int
        let deadline: TimeInterval
        let continuation: CheckedContinuation<Void, any Error>
    }

    private let lock = NSLock()
    private var current: TimeInterval = 0
    private var sleepers: [Sleeper] = []
    private var cancelled: Set<Int> = []
    private var requested: [TimeInterval] = []
    private var lastID = 0

    var now: TimeInterval {
        lock.lock()
        defer { lock.unlock() }
        return current
    }

    var pendingDeadlines: [TimeInterval] {
        lock.lock()
        defer { lock.unlock() }
        return sleepers.map(\.deadline).sorted()
    }

    var requestedSleeps: [TimeInterval] {
        lock.lock()
        defer { lock.unlock() }
        return requested
    }

    private func nextID() -> Int {
        lock.lock()
        defer { lock.unlock() }
        lastID += 1
        return lastID
    }

    func sleep(_ seconds: TimeInterval) async throws {
        let id = nextID()
        try await withTaskCancellationHandler {
            try await withCheckedThrowingContinuation { (continuation: CheckedContinuation<Void, any Error>) in
                lock.lock()
                requested.append(seconds)
                let deadline = current + seconds
                let outcome: Result<Void, any Error>?
                if cancelled.remove(id) != nil {
                    outcome = .failure(CancellationError())
                } else if seconds <= 0 {
                    outcome = .success(())
                } else {
                    sleepers.append(Sleeper(id: id, deadline: deadline, continuation: continuation))
                    outcome = nil
                }
                lock.unlock()
                if let outcome { continuation.resume(with: outcome) }
            }
        } onCancel: {
            lock.lock()
            let index = sleepers.firstIndex { $0.id == id }
            let sleeper = index.map { sleepers.remove(at: $0) }
            if sleeper == nil { cancelled.insert(id) }
            lock.unlock()
            sleeper?.continuation.resume(throwing: CancellationError())
        }
    }

    func advance(by seconds: TimeInterval) {
        lock.lock()
        current += seconds
        let due = sleepers.filter { $0.deadline <= current + 1e-9 }.sorted { $0.deadline < $1.deadline }
        sleepers.removeAll { $0.deadline <= current + 1e-9 }
        lock.unlock()
        for sleeper in due {
            sleeper.continuation.resume()
        }
    }
}

/// Stands in for the network: each `open` takes the next script, refusing or answering with a
/// connection the test feeds.
final class FakeLiveTransport: @unchecked Sendable {
    enum Script {
        case refuse
        case fail(URLError)
        case respond(status: Int, contentType: String)
    }

    private let lock = NSLock()
    private var scripts: [Script]
    private var opened: [FakeLiveConnection] = []
    private var sent: [Networking.URLRequest] = []

    init(_ scripts: [Script] = []) {
        self.scripts = scripts
    }

    var requests: [Networking.URLRequest] {
        lock.lock()
        defer { lock.unlock() }
        return sent
    }

    func connection(_ index: Int) async throws -> FakeLiveConnection {
        try await liveEventually { self.openedConnections.count > index }
        return openedConnections[index]
    }

    private var openedConnections: [FakeLiveConnection] {
        lock.lock()
        defer { lock.unlock() }
        return opened
    }

    func open(_ request: Networking.URLRequest) async throws -> LiveReadConnection {
        try connect(request)
    }

    private func connect(_ request: Networking.URLRequest) throws -> LiveReadConnection {
        lock.lock()
        defer { lock.unlock() }
        sent.append(request)
        let script = scripts.isEmpty ? .respond(status: 200, contentType: LiveRead.eventStream) : scripts.removeFirst()
        switch script {
        case .refuse:
            throw URLError(.cannotConnectToHost)
        case let .fail(error):
            throw error
        case .respond:
            break
        }
        guard case let .respond(status, contentType) = script else { throw URLError(.unknown) }
        let connection = FakeLiveConnection()
        opened.append(connection)
        return connection.open(status: status, contentType: contentType)
    }
}

final class FakeLiveConnection: @unchecked Sendable {
    private let lock = NSLock()
    private var continuation: AsyncThrowingStream<Data, any Error>.Continuation?
    private var cancelled = false

    var isCancelled: Bool {
        lock.lock()
        defer { lock.unlock() }
        return cancelled
    }

    func open(status: Int, contentType: String) -> LiveReadConnection {
        var made: AsyncThrowingStream<Data, any Error>.Continuation?
        let chunks = AsyncThrowingStream<Data, any Error> { made = $0 }
        lock.lock()
        continuation = made
        lock.unlock()
        return LiveReadConnection(status: status, headers: ["Content-Type": contentType], chunks: chunks, cancel: { self.cancel() })
    }

    func send(_ text: String) {
        lock.lock()
        let continuation = self.continuation
        lock.unlock()
        continuation?.yield(Data(text.utf8))
    }

    func end() {
        lock.lock()
        let continuation = self.continuation
        lock.unlock()
        continuation?.finish()
    }

    func drop(_ error: any Error) {
        lock.lock()
        let continuation = self.continuation
        lock.unlock()
        continuation?.finish(throwing: error)
    }

    private func cancel() {
        lock.lock()
        cancelled = true
        let continuation = self.continuation
        lock.unlock()
        continuation?.finish()
    }
}

/// What building a live read's request throws, one error per attempt, before it builds one.
final class LiveRequestFailures: @unchecked Sendable {
    private let lock = NSLock()
    private var errors: [any Error]
    private var count = 0

    init(_ errors: [any Error]) {
        self.errors = errors
    }

    var attempts: Int {
        lock.lock()
        defer { lock.unlock() }
        return count
    }

    func next() throws {
        lock.lock()
        defer { lock.unlock() }
        count += 1
        if !errors.isEmpty { throw errors.removeFirst() }
    }
}

/// A live read of an `Int` over `transport`, on `clock`, with every jitter at its midpoint.
func liveSession(
    _ transport: FakeLiveTransport,
    _ clock: LiveManualClock,
    maxBackoff: TimeInterval = LiveRead.defaultMaxBackoff,
    requestFailures: LiveRequestFailures? = nil,
    onDisconnect: LiveRead.OnDisconnect? = nil
) -> LiveReadSession<Int> {
    liveSession(of: Int.self, transport, clock, maxBackoff: maxBackoff, requestFailures: requestFailures, onDisconnect: onDisconnect)
}

/// A live read of an `Answer` decoded from each answer's JSON, over `transport`, on `clock`, with every jitter at its midpoint.
func liveSession<Answer: Decodable & Sendable>(
    of _: Answer.Type,
    _ transport: FakeLiveTransport,
    _ clock: LiveManualClock,
    maxBackoff: TimeInterval = LiveRead.defaultMaxBackoff,
    requestFailures: LiveRequestFailures? = nil,
    onDisconnect: LiveRead.OnDisconnect? = nil
) -> LiveReadSession<Answer> {
    LiveReadSession(
        policy: LiveReadPolicy(maxBackoff: maxBackoff),
        onDisconnect: onDisconnect,
        exchange: LiveReadExchange(
            request: {
                try requestFailures?.next()
                return Networking.URLRequest(url: URL(string: "https://api.whop.com/api/v1/stats/time_series/gmv")!)
            },
            answer: { status, _, body in
                guard (200 ..< 300).contains(status) else { throw LiveStatusError(status: status) }
                return try JSONDecoder().decode(Answer.self, from: body)
            },
            session: Networking.URLSession(configuration: .ephemeral)
        ),
        environment: LiveReadEnvironment(
            open: { request, _ in try await transport.open(request) },
            now: { clock.now },
            sleep: { try await clock.sleep($0) },
            random: { 0.5 }
        )
    )
}

func liveRun<Answer: Sendable>(_ session: LiveReadSession<Answer>) -> (Task<Void, any Error>, LiveReceived<Answer>) {
    let received = LiveReceived<Answer>()
    let task = Task {
        try await session.run { answer in
            received.append(answer)
            return true
        }
    }
    return (task, received)
}

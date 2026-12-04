import Foundation

#if canImport(FoundationNetworking)
    import FoundationNetworking
#endif

/// Live reads: a read's answer now, then again each time it changes.
///
/// A live read is a GET the API also answers as an event stream: the same request with
/// `Accept: text/event-stream` gets the read's whole answer now and again each time it changes. Its
/// resource client carries `watch` and `waitFor` beside the read, taking exactly the read's
/// parameters, then their own options:
///
/// ```swift
/// for try await series in client.stats.timeSeries.watch(metric: "gmv_usd", from: from, to: to) {
///     print(series.data)
/// }
///
/// let series = try await client.stats.timeSeries.waitFor(
///     metric: "gmv_usd", from: from, to: to,
///     until: { $0.data.points.count == 30 },
///     timeout: 120
/// )
/// ```
///
/// Each connection sends the request the read itself builds, with `Accept: text/event-stream`: the
/// read runs against a second client whose session records its request instead of sending it, so
/// path, query, headers, auth and `requestOptions` are the read's. Each answer is decoded by the
/// read itself, replayed through that second client, so it is the read's own type and a client
/// error is the error the read throws.
///
/// `watch` reconnects after a drop (each connection opens with a fresh answer, so nothing is
/// replayed) and ends when the stream closes for good:
///
/// - `not_live` with no status or a 2xx status ends it quietly: the last answer stands.
/// - `not_live` with any other status, or `unreadable`, throws `LiveRead.StreamClosedError`.
/// - any other close reconnects.
/// - a stream that ends without a close, or receives nothing for 45 seconds, is a drop:
///   `onDisconnect` gets `LiveRead.StreamEndedError` or `LiveRead.StreamIdleError`, then it reconnects.
/// - a client error throws the error the read throws for it; 408, 429, a server error or a network
///   error is a drop.
/// - a server certificate that fails verification, or that the session's delegate refuses, throws
///   the `URLError` the connection failed with: a reconnect would meet the same certificate.
/// - a success that is not an event stream is the read's one answer: it is yielded, then it ends.
///
/// Each connection asks for changes as JSON Patch (`Prefer: stream-patch="application/json-patch+json"`,
/// added to any `Prefer` the read sends). A server that honors it sends the answer as a `stream.snapshot`,
/// then each change as a `stream.patch`: an RFC 6902 operations array that applies to the answer the event
/// before it built, its SSE `id` one past that event's. `watch` applies each one (`JSONPatch`) and decodes
/// and yields the whole patched answer, as it does a snapshot; a snapshot may still come at any time and
/// replaces the answer. A server that does not honor the preference sends snapshots alone. A patch whose id
/// does not follow the event before it, whose data is not JSON, or that cannot be applied is a drop:
/// `onDisconnect` gets `LiveRead.StreamOutOfSyncError`, then it reconnects for a fresh snapshot.
///
/// Reconnects back off: the first waits a random 0 to 1 second (at most `maxBackoff`), each after it
/// 1 second doubling up to `maxBackoff`, plus up to 25% jitter. The count starts over only after a
/// connection that stayed open at least 30 seconds, since every connection opens with an answer.
/// A client `timeout` below 15 seconds, the server's keep-alive interval, drops an idle stream.
///
/// Cancelling the task iterating a `watch` stream ends it and closes its connection; `waitFor`
/// closes its connection as it returns.
///
/// Each connection is a task of the client's own `URLSession`, so the session's delegate decides
/// authentication challenges and redirects for it as for every other request. On Linux, where
/// Foundation gives a task no delegate of its own, a live read refuses a session with a delegate
/// (`LiveRead.UnsupportedSessionError`) rather than bypass it.
public enum LiveRead {
    /// Observes each drop before the reconnect that follows it.
    public typealias OnDisconnect = @Sendable (any Error) -> Void

    public static let defaultMaxBackoff: TimeInterval = 30
    public static let defaultWaitForTimeout: TimeInterval = 30

    static let eventStream = "text/event-stream"
    static let snapshotEvent = "stream.snapshot"
    static let patchEvent = "stream.patch"
    static let closedEvent = "stream.closed"
    /// The preference each connection sends: changes as JSON Patch where the server supports them.
    static let patchPreference = #"stream-patch="application/json-patch+json""#

    /// The stream closed for good: `not_live` with the status the read now answers, or `unreadable`.
    public struct StreamClosedError: Error, Equatable {
        public let reason: String
        public let status: Int?
    }

    /// What `onDisconnect` gets when a stream ends without a `stream.closed` event.
    public struct StreamEndedError: Error, Equatable {}

    /// What `onDisconnect` gets when a connection received nothing, keep-alives included, for `idleTimeout` seconds.
    public struct StreamIdleError: Error, Equatable {
        public let idleTimeout: TimeInterval
    }

    /// What `onDisconnect` gets when a `stream.patch` event does not follow the event before it, is not
    /// JSON, or cannot be applied to the answer it follows; the read reconnects for a fresh snapshot.
    public struct StreamOutOfSyncError: Error, CustomStringConvertible {
        public let message: String
        /// Why the patch could not be applied or read, when that is why.
        public let error: (any Error)?

        init(_ message: String, error: (any Error)? = nil) {
            self.message = message
            self.error = error
        }

        public var description: String {
            error.map { "\(message): \($0)" } ?? message
        }
    }

    /// `waitFor` saw no answer `until` accepts within `timeout` seconds.
    public struct WaitForTimeoutError: Error, Equatable {
        public let timeout: TimeInterval
    }

    /// `waitFor` saw an answer `failWhen` accepts.
    public struct WaitForFailedError<Answer: Sendable>: Error {
        public let answer: Answer
    }

    /// The client a live read was called on keeps its configuration where this SDK cannot read it.
    public struct UnsupportedClientError: Error, Equatable {}

    /// On Linux, the client's `URLSession` has a delegate, which a live read's connection could not
    /// consult: pass a session without one, or read without `watch`.
    public struct UnsupportedSessionError: Error, Equatable, CustomStringConvertible {
        public var description: String {
            "Live reads on Linux need a URLSession without a delegate: Linux Foundation cannot stream a response through a session's delegate."
        }
    }

    /// The wait before reconnect `attempt`: a random 0 to 1 second (at most `maxBackoff`) for
    /// attempt 0, then 1 second doubling up to `maxBackoff`, plus up to 25%; `random` is in 0..<1.
    public static func backoff(attempt: Int, maxBackoff: TimeInterval = defaultMaxBackoff, random: Double) -> TimeInterval {
        guard attempt > 0 else { return min(maxBackoff, 1) * random }
        let base = min(maxBackoff, pow(2, Double(min(attempt - 1, 62))))
        return base + base * 0.25 * random
    }

    static func isFinal(status: Int) -> Bool {
        (400 ..< 500).contains(status) && status != 408 && status != 429
    }

    static func snapshotAnswer(_ data: String) -> Data {
        let body = Data(data.utf8)
        guard var fields = (try? JSONSerialization.jsonObject(with: body)) as? [String: Any],
              fields.removeValue(forKey: "event") != nil,
              let answer = try? JSONSerialization.data(withJSONObject: fields)
        else { return body }
        return answer
    }

    private static let certificateFailures: Set<URLError.Code> = [
        .serverCertificateUntrusted,
        .serverCertificateHasBadDate,
        .serverCertificateHasUnknownRoot,
        .serverCertificateNotYetValid,
        .clientCertificateRejected,
        .clientCertificateRequired,
    ]

    /// A connection that failed for good: the server's certificate failed verification, or the
    /// session's delegate cancelled its challenge (`cancelled` while the live read was not). Linux
    /// Foundation reports a certificate libcurl rejects as `unknown`, with libcurl's message.
    static func refusesConnection(_ error: any Error) -> Bool {
        guard let error = error as? URLError else { return false }
        if certificateFailures.contains(error.code) || error.code == .cancelled { return true }
        let message = error.localizedDescription
        return error.code == .unknown
            && (message.contains("SSL certificate problem") || message.contains("certificate subject name"))
    }

    /// A request that could not be built for a transport reason (a token provider that could not reach
    /// its host), which a reconnect may build; anything else, a refused certificate included, would fail
    /// the same way again.
    static func dropsBeforeSending(_ error: any Error) -> Bool {
        var cause = error
        if case let WhopSDKError.networkError(underlying) = error { cause = underlying }
        return cause is URLError && !refusesConnection(cause)
    }

    static func watch<Client: Sendable, Answer: Sendable>(
        _ client: Client,
        requestOptions: RequestOptions?,
        maxBackoff: TimeInterval,
        onDisconnect: OnDisconnect?,
        rebuild: @escaping @Sendable (ClientConfig) -> Client,
        read: @escaping @Sendable (Client, RequestOptions?) async throws -> Answer
    ) -> AsyncThrowingStream<Answer, any Error> {
        let session: LiveReadSession<Answer>
        do {
            session = try LiveReadSession(
                policy: LiveReadPolicy(maxBackoff: maxBackoff),
                onDisconnect: onDisconnect,
                exchange: LiveReadExchange(client, requestOptions: requestOptions, rebuild: rebuild, read: read)
            )
        } catch {
            return AsyncThrowingStream { $0.finish(throwing: error) }
        }
        return stream(session)
    }

    static func waitFor<Client: Sendable, Answer: Sendable>(
        _ client: Client,
        requestOptions: RequestOptions?,
        until: @escaping @Sendable (Answer) -> Bool,
        failWhen: (@Sendable (Answer) -> Bool)?,
        timeout: TimeInterval?,
        maxBackoff: TimeInterval,
        onDisconnect: OnDisconnect?,
        rebuild: @escaping @Sendable (ClientConfig) -> Client,
        read: @escaping @Sendable (Client, RequestOptions?) async throws -> Answer
    ) async throws -> Answer {
        let session = try LiveReadSession(
            policy: LiveReadPolicy(maxBackoff: maxBackoff),
            onDisconnect: onDisconnect,
            exchange: LiveReadExchange(client, requestOptions: requestOptions, rebuild: rebuild, read: read)
        )
        return try await first(session, until: until, failWhen: failWhen, timeout: timeout)
    }

    static func stream<Answer: Sendable>(_ session: LiveReadSession<Answer>) -> AsyncThrowingStream<Answer, any Error> {
        AsyncThrowingStream(bufferingPolicy: .bufferingNewest(1)) { continuation in
            let task = Task {
                do {
                    try await session.run { answer in
                        continuation.yield(answer)
                        return true
                    }
                    continuation.finish()
                } catch {
                    continuation.finish(throwing: Task.isCancelled || error is CancellationError ? nil : error)
                }
            }
            continuation.onTermination = { _ in task.cancel() }
        }
    }

    static func first<Answer: Sendable>(
        _ session: LiveReadSession<Answer>,
        until: @escaping @Sendable (Answer) -> Bool,
        failWhen: (@Sendable (Answer) -> Bool)?,
        timeout: TimeInterval?
    ) async throws -> Answer {
        try await withThrowingTaskGroup(of: Answer.self) { group in
            group.addTask {
                var match: Answer?
                try await session.run { answer in
                    if let failWhen, failWhen(answer) { throw WaitForFailedError(answer: answer) }
                    guard until(answer) else { return true }
                    match = answer
                    return false
                }
                guard let match else { throw StreamClosedError(reason: "not_live", status: nil) }
                return match
            }
            if let timeout {
                group.addTask {
                    try await session.environment.sleep(timeout)
                    throw WaitForTimeoutError(timeout: timeout)
                }
            }
            defer { group.cancelAll() }
            guard let answer = try await group.next() else { throw CancellationError() }
            return answer
        }
    }
}

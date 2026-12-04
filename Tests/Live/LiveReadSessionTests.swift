import Foundation
import Testing
@testable import WhopSDK

#if canImport(FoundationNetworking)
    import FoundationNetworking
#endif

struct ServerSentEventParserTests {
    @Test("a named event joins its data lines with newlines")
    func namedEvent() {
        var parser = ServerSentEventParser()
        let events = parser.feed(Data("event: stream.snapshot\ndata: {\"a\":\ndata: 1}\n\n".utf8))
        #expect(events == [ServerSentEvent(name: "stream.snapshot", data: "{\"a\":\n1}")])
    }

    @Test("comments and unknown fields are skipped")
    func commentsAndUnknownFields() {
        var parser = ServerSentEventParser()
        let events = parser.feed(Data(":\n: keep-alive\nretry: 100\nevent: stream.closed\ndata: {}\n\n".utf8))
        #expect(events == [ServerSentEvent(name: "stream.closed", data: "{}")])
    }

    @Test("an event carries the stream's last id, which an event without an id field keeps")
    func lastEventID() {
        var parser = ServerSentEventParser()
        let events = parser.feed(Data("id: 1\nevent: stream.snapshot\ndata: a\n\nevent: stream.patch\ndata: b\n\nid: 3\ndata: c\n\nid\ndata: d\n\n".utf8))
        #expect(events == [
            ServerSentEvent(name: "stream.snapshot", data: "a", id: "1"),
            ServerSentEvent(name: "stream.patch", data: "b", id: "1"),
            ServerSentEvent(name: "message", data: "c", id: "3"),
            ServerSentEvent(name: "message", data: "d", id: ""),
        ])
    }

    @Test("an id field holding a null is ignored")
    func idWithANull() {
        var parser = ServerSentEventParser()
        #expect(parser.feed(Data("id: 2\ndata: a\n\nid: 3\0\ndata: b\n\n".utf8)) == [
            ServerSentEvent(name: "message", data: "a", id: "2"),
            ServerSentEvent(name: "message", data: "b", id: "2"),
        ])
    }

    @Test("every line ending ends a line", arguments: ["\r\n", "\r", "\n"])
    func lineEndings(ending: String) {
        var parser = ServerSentEventParser()
        let text = ["event: stream.snapshot", "data: one", "data: two", "", ""].joined(separator: ending)
        #expect(parser.feed(Data(text.utf8)) == [ServerSentEvent(name: "stream.snapshot", data: "one\ntwo")])
    }

    @Test("a carriage return and line feed split across chunks is one line ending")
    func splitLineEnding() {
        var parser = ServerSentEventParser()
        #expect(parser.feed(Data("data: a\r".utf8)).isEmpty)
        #expect(parser.feed(Data("\n\r".utf8)) == [ServerSentEvent(name: "message", data: "a")])
        #expect(parser.feed(Data("\ndata: b\n\n".utf8)) == [ServerSentEvent(name: "message", data: "b")])
    }

    @Test("an event split mid-line across chunks assembles")
    func splitEvent() {
        var parser = ServerSentEventParser()
        #expect(parser.feed(Data("ev".utf8)).isEmpty)
        #expect(parser.feed(Data("ent: stream.closed\nda".utf8)).isEmpty)
        #expect(parser.feed(Data("ta: {}\n\n".utf8)) == [ServerSentEvent(name: "stream.closed", data: "{}")])
    }

    @Test("an event without data is not dispatched and does not name the next one")
    func eventWithoutData() {
        var parser = ServerSentEventParser()
        #expect(parser.feed(Data("event: stream.snapshot\n\ndata: b\n\n".utf8)) == [ServerSentEvent(name: "message", data: "b")])
    }

    @Test("a byte order mark before the first line is skipped")
    func byteOrderMark() {
        var parser = ServerSentEventParser()
        #expect(parser.feed([0xEF, 0xBB, 0xBF] + Array("event: stream.closed\ndata: {}\n\n".utf8)) == [
            ServerSentEvent(name: "stream.closed", data: "{}"),
        ])
    }
}

struct LiveReadRulesTests {
    @Test(
        "a close event ends, fails or reconnects by its reason and status",
        arguments: [
            (#"{"reason":"not_live","status":200}"#, LiveReadClose.Outcome.end),
            (#"{"reason":"not_live","status":null}"#, .end),
            (#"{"reason":"not_live"}"#, .end),
            (#"{"reason":"not_live","status":404}"#, .fail),
            (#"{"reason":"unreadable","status":null}"#, .fail),
            (#"{"reason":"unreadable","status":200}"#, .fail),
            (#"{"reason":"reconnect","status":null}"#, .reconnect),
            (#"{"reason":"draining"}"#, .reconnect),
            ("not json", .reconnect),
        ]
    )
    func closeOutcomes(data: String, outcome: LiveReadClose.Outcome) {
        #expect(LiveReadClose(data: data).outcome == outcome)
    }

    @Test("the first reconnect waits up to a second, later ones double to the cap, plus up to a quarter")
    func backoff() {
        #expect(LiveRead.backoff(attempt: 0, random: 0) == 0)
        #expect(LiveRead.backoff(attempt: 0, random: 0.5) == 0.5)
        #expect((1 ... 8).map { LiveRead.backoff(attempt: $0, random: 0) } == [1, 2, 4, 8, 16, 30, 30, 30])
        #expect(LiveRead.backoff(attempt: 1, random: 1) == 1.25)
        #expect(LiveRead.backoff(attempt: 7, random: 1) == 37.5)
        #expect(LiveRead.backoff(attempt: 10000, random: 0) == 30)
    }

    @Test("the first reconnect never waits past a max backoff under a second")
    func backoffUnderASecond() {
        #expect(LiveRead.backoff(attempt: 0, maxBackoff: 0.2, random: 0.5) == 0.1)
        #expect(LiveRead.backoff(attempt: 0, maxBackoff: 0.2, random: 0.999) < 0.2)
        #expect(LiveRead.backoff(attempt: 3, maxBackoff: 0.2, random: 0) == 0.2)
    }

    @Test("only 4xx answers other than 408 and 429 are final")
    func finalStatuses() {
        #expect([400, 401, 403, 404, 410, 422, 499].allSatisfy(LiveRead.isFinal(status:)))
        #expect(![408, 429, 500, 502, 503, 200, 301].contains(where: LiveRead.isFinal(status:)))
    }
}

enum DropKind: CaseIterable {
    case refused
    case requestTimeout
    case tooManyRequests
    case serverError
    case ended
    case lost
}

enum TransientBuildFailure: String, CaseIterable, Sendable {
    case offline
    case timedOutThroughTheClient

    var error: any Error {
        switch self {
        case .offline:
            return URLError(.notConnectedToInternet)
        case .timedOutThroughTheClient:
            return WhopSDKError.networkError(URLError(.timedOut))
        }
    }
}

struct LiveTokenProviderError: Error {}

enum FinalBuildFailure: String, CaseIterable, Sendable {
    case tokenProvider
    case refusedCertificate
    case cancelledChallenge

    var error: any Error {
        switch self {
        case .tokenProvider:
            return LiveTokenProviderError()
        case .refusedCertificate:
            return URLError(.serverCertificateUntrusted)
        case .cancelledChallenge:
            return URLError(.cancelled)
        }
    }

    func matches(_ error: any Error) -> Bool {
        switch self {
        case .tokenProvider:
            return error is LiveTokenProviderError
        case .refusedCertificate:
            return (error as? URLError)?.code == .serverCertificateUntrusted
        case .cancelledChallenge:
            return (error as? URLError)?.code == .cancelled
        }
    }
}

@Suite(.serialized)
struct LiveReadSessionTests {
    @Test("a snapshot's event name is not part of the read's answer")
    func snapshotAnswerDropsTheEventName() throws {
        let answer = LiveRead.snapshotAnswer(#"{"event":"stream.snapshot","id":"exp_1","count":2,"live":true}"#)
        let fields = try #require(try JSONSerialization.jsonObject(with: answer) as? [String: Any])
        #expect(fields.keys.sorted() == ["count", "id", "live"])
        #expect(fields["id"] as? String == "exp_1")
        #expect(fields["count"] as? Int == 2)
        #expect(fields["live"] as? Bool == true)
    }

    @Test("a snapshot that is not an object, or names no event, is the answer byte for byte", arguments: ["1", #""text""#, "[1,2]", #"{"id":"exp_1"}"#])
    func snapshotAnswerKeepsTheRest(data: String) {
        #expect(LiveRead.snapshotAnswer(data) == Data(data.utf8))
    }

    @Test("snapshots arrive in order and a not_live close with a success status ends quietly")
    func snapshotsThenNotLive() async throws {
        let transport = FakeLiveTransport()
        let (task, received) = liveRun(liveSession(transport, LiveManualClock()))
        let connection = try await transport.connection(0)
        connection.send(liveSnapshot("1") + liveSnapshot("2") + liveClosed("not_live", 200))

        try await task.value
        #expect(received.values == [1, 2])
        #expect(transport.requests.count == 1)
        #expect(connection.isCancelled)
    }

    @Test("a final close throws its reason and status", arguments: [("not_live", 403), ("unreadable", 503), ("unreadable", nil)])
    func finalClose(reason: String, status: Int?) async throws {
        let transport = FakeLiveTransport()
        let (task, received) = liveRun(liveSession(transport, LiveManualClock()))
        try await transport.connection(0).send(liveSnapshot("1") + liveClosed(reason, status))

        await #expect(throws: LiveRead.StreamClosedError(reason: reason, status: status)) { try await task.value }
        #expect(received.values == [1])
        #expect(transport.requests.count == 1)
    }

    @Test(
        "a request that could not be built for a transport reason backs off, is reported, and is built again",
        arguments: TransientBuildFailure.allCases
    )
    func transientRequestFailure(failure: TransientBuildFailure) async throws {
        let transport = FakeLiveTransport()
        let clock = LiveManualClock()
        let failures = LiveRequestFailures([failure.error])
        let disconnects = LiveReceived<String>()
        let (task, received) = liveRun(liveSession(transport, clock, requestFailures: failures) { disconnects.append("\($0)") })

        try await liveEventually { clock.pendingDeadlines == [0.5] }
        #expect(transport.requests.isEmpty)
        clock.advance(by: 0.5)
        try await transport.connection(0).send(liveSnapshot("1") + liveClosed("not_live", nil))

        try await task.value
        #expect(received.values == [1])
        #expect(failures.attempts == 2)
        #expect(disconnects.values.count == 1)
    }

    @Test(
        "a request that fails to build for any other reason ends the read with its error, without reconnecting",
        arguments: FinalBuildFailure.allCases
    )
    func finalRequestFailure(failure: FinalBuildFailure) async throws {
        let transport = FakeLiveTransport()
        let clock = LiveManualClock()
        let failures = LiveRequestFailures([failure.error])
        let (task, received) = liveRun(liveSession(transport, clock, requestFailures: failures))

        do {
            try await task.value
            Issue.record("Expected the read to end with the build error")
        } catch {
            #expect(failure.matches(error))
        }
        #expect(received.values.isEmpty)
        #expect(failures.attempts == 1)
        #expect(transport.requests.isEmpty)
        #expect(clock.requestedSleeps.isEmpty)
    }

    @Test("a reconnect close opens a fresh connection after the first backoff, without a disconnect")
    func reconnectClose() async throws {
        let transport = FakeLiveTransport()
        let clock = LiveManualClock()
        let disconnects = LiveReceived<String>()
        let (task, received) = liveRun(liveSession(transport, clock) { disconnects.append("\($0)") })
        try await transport.connection(0).send(liveSnapshot("1") + liveClosed("reconnect", nil))

        try await liveEventually { clock.pendingDeadlines == [0.5] }
        clock.advance(by: 0.5)
        try await transport.connection(1).send(liveSnapshot("2") + liveClosed("not_live", nil))

        try await task.value
        #expect(received.values == [1, 2])
        #expect(disconnects.values.isEmpty)
    }

    @Test("a dropped, refused or retryable connection reconnects and is reported", arguments: DropKind.allCases)
    func drops(kind: DropKind) async throws {
        let status: Int?
        switch kind {
        case .refused: status = nil
        case .requestTimeout: status = 408
        case .tooManyRequests: status = 429
        case .serverError: status = 503
        case .ended, .lost: status = 200
        }
        let transport = FakeLiveTransport([status.map { .respond(status: $0, contentType: LiveRead.eventStream) } ?? .refuse])
        let clock = LiveManualClock()
        let disconnects = LiveReceived<String>()
        let (task, received) = liveRun(liveSession(transport, clock) { disconnects.append(kindOf($0)) })
        switch kind {
        case .refused:
            break
        case .requestTimeout, .tooManyRequests, .serverError, .ended:
            try await transport.connection(0).end()
        case .lost:
            try await transport.connection(0).drop(URLError(.networkConnectionLost))
        }

        try await liveEventually { clock.pendingDeadlines == [0.5] }
        clock.advance(by: 0.5)
        try await transport.connection(kind == .refused ? 0 : 1).send(liveSnapshot("1") + liveClosed("not_live", 200))

        try await task.value
        #expect(received.values == [1])
        #expect(transport.requests.count == 2)
        let reported: String
        switch kind {
        case .refused, .lost: reported = "URLError"
        case .requestTimeout, .tooManyRequests, .serverError: reported = "WhopSDKError"
        case .ended: reported = "StreamEndedError"
        }
        #expect(disconnects.values == [reported])
    }

    private func kindOf(_ error: any Error) -> String {
        switch error {
        case is URLError: return "URLError"
        case is WhopSDKError: return "WhopSDKError"
        case is LiveRead.StreamEndedError: return "StreamEndedError"
        default: return "\(error)"
        }
    }

    @Test(
        "a connection the server's certificate fails, or the session's delegate refuses, throws without a reconnect",
        arguments: [
            URLError(.serverCertificateUntrusted),
            URLError(.serverCertificateHasBadDate),
            URLError(.serverCertificateHasUnknownRoot),
            URLError(.serverCertificateNotYetValid),
            URLError(.clientCertificateRejected),
            URLError(.cancelled),
            URLError(.unknown, userInfo: [NSLocalizedDescriptionKey: "SSL certificate problem: self-signed certificate"]),
        ]
    )
    func refusedConnection(error: URLError) async throws {
        let transport = FakeLiveTransport([.fail(error)])
        let clock = LiveManualClock()
        let disconnects = LiveReceived<String>()
        let (task, _) = liveRun(liveSession(transport, clock) { disconnects.append("\($0)") })

        await #expect(throws: error) { try await task.value }
        #expect(transport.requests.count == 1)
        #expect(clock.requestedSleeps.isEmpty)
        #expect(disconnects.values.isEmpty)
    }

    @Test(
        "any other failure to get a response reconnects",
        arguments: [
            URLError(.timedOut),
            URLError(.networkConnectionLost),
            URLError(.secureConnectionFailed),
            URLError(.notConnectedToInternet),
            URLError(.unknown, userInfo: [NSLocalizedDescriptionKey: "Connection reset by peer"]),
        ]
    )
    func failedConnection(error: URLError) async throws {
        let transport = FakeLiveTransport([.fail(error)])
        let clock = LiveManualClock()
        let (task, received) = liveRun(liveSession(transport, clock))

        try await liveEventually { clock.pendingDeadlines == [0.5] }
        clock.advance(by: 0.5)
        try await transport.connection(0).send(liveSnapshot("1") + liveClosed("not_live", 200))

        try await task.value
        #expect(received.values == [1])
        #expect(transport.requests.count == 2)
    }

    @Test("quick drops back off exponentially up to the max backoff")
    func exponentialBackoff() async throws {
        let transport = FakeLiveTransport(Array(repeating: .refuse, count: 8))
        let clock = LiveManualClock()
        let (task, _) = liveRun(liveSession(transport, clock))
        let expected: [TimeInterval] = [0.5, 1.125, 2.25, 4.5, 9, 18, 33.75, 33.75]

        for (index, delay) in expected.enumerated() {
            try await liveEventually { transport.requests.count == index + 1 && clock.pendingDeadlines.count == 1 }
            #expect(clock.requestedSleeps.last == delay)
            clock.advance(by: delay)
        }
        task.cancel()
        _ = await task.result
    }

    @Test("only a connection that stayed open thirty seconds resets the backoff", arguments: [(30.0, 0.5), (29.0, 2.25)])
    func steadyConnection(open: TimeInterval, nextDelay: TimeInterval) async throws {
        let transport = FakeLiveTransport([.refuse, .refuse])
        let clock = LiveManualClock()
        let (task, _) = liveRun(liveSession(transport, clock))
        try await liveEventually { clock.pendingDeadlines.count == 1 }
        clock.advance(by: 0.5)
        try await liveEventually { transport.requests.count == 2 && clock.pendingDeadlines.count == 1 }
        clock.advance(by: 1.125)
        let connection = try await transport.connection(0)
        try await liveEventually { clock.pendingDeadlines == [clock.now + 45] }

        clock.advance(by: open)
        connection.end()

        try await liveEventually { clock.requestedSleeps.last == nextDelay }
        task.cancel()
        _ = await task.result
    }

    @Test("an error status whose body stalls past thirty seconds does not reset the backoff")
    func stalledErrorBodyKeepsBackingOff() async throws {
        let transport = FakeLiveTransport([.refuse, .refuse, .respond(status: 503, contentType: "application/json")])
        let clock = LiveManualClock()
        let (task, _) = liveRun(liveSession(transport, clock))
        try await liveEventually { clock.pendingDeadlines.count == 1 }
        clock.advance(by: 0.5)
        try await liveEventually { transport.requests.count == 2 && clock.pendingDeadlines.count == 1 }
        clock.advance(by: 1.125)
        _ = try await transport.connection(0)
        try await liveEventually { clock.pendingDeadlines == [clock.now + 45] }

        clock.advance(by: 45)

        try await liveEventually { clock.requestedSleeps.last == 2.25 }
        task.cancel()
        _ = await task.result
    }

    @Test("no bytes for 45 seconds drops the connection as idle and reconnects")
    func idleWatchdog() async throws {
        let transport = FakeLiveTransport()
        let clock = LiveManualClock()
        let disconnects = LiveReceived<String>()
        let (task, received) = liveRun(liveSession(transport, clock) { disconnects.append("\($0)") })
        let connection = try await transport.connection(0)
        connection.send(liveSnapshot("1"))
        try await liveEventually { received.values == [1] && clock.pendingDeadlines == [45] }

        clock.advance(by: 44)
        #expect(clock.pendingDeadlines == [45])
        #expect(!connection.isCancelled)

        clock.advance(by: 1)
        try await liveEventually { connection.isCancelled && clock.pendingDeadlines == [45.5] }
        #expect(disconnects.values == ["\(LiveRead.StreamIdleError(idleTimeout: 45))"])
        clock.advance(by: 0.5)
        try await transport.connection(1).send(liveSnapshot("2") + liveClosed("not_live", 200))

        try await task.value
        #expect(received.values == [1, 2])
    }

    @Test("keep-alive comments hold a quiet connection open")
    func keepAlive() async throws {
        let transport = FakeLiveTransport()
        let clock = LiveManualClock()
        let (task, _) = liveRun(liveSession(transport, clock))
        let connection = try await transport.connection(0)
        try await liveEventually { clock.pendingDeadlines == [45] }

        clock.advance(by: 30)
        connection.send(":\n")
        try await liveEventually { clock.pendingDeadlines == [75] }
        clock.advance(by: 44)
        #expect(clock.pendingDeadlines == [75])
        #expect(!connection.isCancelled)

        clock.advance(by: 1)
        try await liveEventually { connection.isCancelled }
        task.cancel()
        _ = await task.result
    }

    @Test("a success that is not an event stream is the one answer, and the read ends")
    func plainAnswer() async throws {
        let transport = FakeLiveTransport([.respond(status: 200, contentType: "application/json; charset=utf-8")])
        let (task, received) = liveRun(liveSession(transport, LiveManualClock()))
        let connection = try await transport.connection(0)
        connection.send("4")
        connection.send("2")
        connection.end()

        try await task.value
        #expect(received.values == [42])
        #expect(transport.requests.count == 1)
    }

    @Test("a client error a reconnect would get again throws the read's own error", arguments: [400, 401, 403, 404, 410, 422, 499])
    func finalStatus(status: Int) async throws {
        let transport = FakeLiveTransport([.respond(status: status, contentType: "application/json")])
        let (task, _) = liveRun(liveSession(transport, LiveManualClock()))
        try await transport.connection(0).end()

        await #expect(throws: LiveStatusError(status: status)) { try await task.value }
        #expect(transport.requests.count == 1)
    }

    @Test("a client error whose body stalls past the idle timeout still throws the read's own error, without a reconnect", arguments: [401, 403])
    func finalStatusWithAStalledBody(status: Int) async throws {
        let transport = FakeLiveTransport([.respond(status: status, contentType: "application/json")])
        let clock = LiveManualClock()
        let (task, _) = liveRun(liveSession(transport, clock))
        defer { task.cancel() }
        _ = try await transport.connection(0)
        try await liveEventually { clock.pendingDeadlines == [45] }
        let outcome = LiveReceived<String>()
        Task {
            do {
                try await task.value
                outcome.append("ended")
            } catch {
                outcome.append("\(error)")
            }
        }

        clock.advance(by: 45)

        try await liveEventually { !outcome.values.isEmpty }
        #expect(outcome.values == ["\(LiveStatusError(status: status))"])
        #expect(transport.requests.count == 1)
    }

    @Test("a snapshot that does not decode fails the read")
    func undecodableSnapshot() async throws {
        let transport = FakeLiveTransport()
        let (task, _) = liveRun(liveSession(transport, LiveManualClock()))
        try await transport.connection(0).send(liveSnapshot("\"not a number\""))

        await #expect(throws: DecodingError.self) { try await task.value }
        #expect(transport.requests.count == 1)
    }

    @Test("a patched answer that does not decode fails the read, as a snapshot that does not decode does")
    func undecodablePatchedAnswer() async throws {
        let transport = FakeLiveTransport()
        let (task, received) = liveRun(liveSession(transport, LiveManualClock()))
        try await transport.connection(0).send(
            liveSnapshot("1", id: 1) + livePatch(2, #"[{"op":"replace","path":"","value":2}]"#)
                + livePatch(3, #"[{"op":"replace","path":"","value":"not a number"}]"#)
        )

        await #expect(throws: DecodingError.self) { try await task.value }
        #expect(received.values == [1, 2])
        #expect(transport.requests.count == 1)
    }

    @Test("cancelling closes the connection and ends without reconnecting or reporting a drop")
    func cancelWhileConnected() async throws {
        let transport = FakeLiveTransport()
        let clock = LiveManualClock()
        let disconnects = LiveReceived<String>()
        let (task, received) = liveRun(liveSession(transport, clock) { disconnects.append("\($0)") })
        let connection = try await transport.connection(0)
        connection.send(liveSnapshot("1"))
        try await liveEventually { received.values == [1] }

        task.cancel()
        await #expect(throws: CancellationError.self) { try await task.value }
        #expect(connection.isCancelled)
        #expect(clock.pendingDeadlines.isEmpty)
        #expect(transport.requests.count == 1)
        #expect(disconnects.values.isEmpty)
    }

    @Test("cancelling during a backoff wait ends promptly")
    func cancelWhileBackingOff() async throws {
        let transport = FakeLiveTransport([.refuse])
        let clock = LiveManualClock()
        let (task, _) = liveRun(liveSession(transport, clock))
        try await liveEventually { clock.pendingDeadlines.count == 1 }

        task.cancel()
        await #expect(throws: CancellationError.self) { try await task.value }
        #expect(transport.requests.count == 1)
    }
}

/// A snapshot whose answer is one point, at `timestamp`, worth 1.5, and whose SSE id is `id`.
func livePointSnapshot(_ id: Int, timestamp: Int? = nil) -> String {
    liveSnapshot(#"{"data":{"points":[{"timestamp":\#(timestamp ?? id),"value":1.5}]},"event":"stream.snapshot"}"#, id: id)
}

/// The answer of one point at `timestamp`, worth `value`.
func livePoint(_ timestamp: Int, _ value: Double = 1.5) throws -> JSONValue {
    try liveJSON(#"{"data":{"points":[{"timestamp":\#(timestamp),"value":\#(value)}]}}"#)
}

@Suite(.serialized)
struct LiveReadPatchSessionTests {
    @Test("yields each patch's whole answer, as a snapshot would")
    func patches() async throws {
        let transport = FakeLiveTransport()
        let (task, received) = liveRun(liveSession(of: JSONValue.self, transport, LiveManualClock()))
        try await transport.connection(0).send(
            livePointSnapshot(1)
                + livePatch(2, #"[{"op":"replace","path":"/data/points/0/value","value":2.5}]"#)
                + ": keep-alive\n\n"
                + livePatch(3, #"[{"op":"add","path":"/data/points/-","value":{"timestamp":3,"value":4}}]"#)
                + liveClosed("not_live", 200)
        )

        try await task.value
        #expect(try received.values == [
            livePoint(1),
            livePoint(1, 2.5),
            liveJSON(#"{"data":{"points":[{"timestamp":1,"value":2.5},{"timestamp":3,"value":4}]}}"#),
        ])
        #expect(transport.requests.count == 1)
    }

    @Test("applies every operation: add, remove, replace, move, copy and test")
    func everyOperation() async throws {
        let transport = FakeLiveTransport()
        let (task, received) = liveRun(liveSession(of: JSONValue.self, transport, LiveManualClock()))
        try await transport.connection(0).send(
            livePointSnapshot(1)
                + livePatch(
                    2,
                    #"""
                    [{"op":"test","path":"/data/points/0/timestamp","value":1},\#
                    {"op":"copy","from":"/data/points/0","path":"/data/points/-"},\#
                    {"op":"replace","path":"/data/points/1/timestamp","value":2},\#
                    {"op":"add","path":"/data/total","value":3},\#
                    {"op":"move","from":"/data/total","path":"/data/sum"},\#
                    {"op":"remove","path":"/data/points/0"}]
                    """#
                )
                + liveClosed("not_live", 200)
        )

        try await task.value
        #expect(try received.values.last == liveJSON(#"{"data":{"points":[{"timestamp":2,"value":1.5}],"sum":3}}"#))
    }

    @Test("takes a snapshot mid-stream as the whole answer, and applies the patches after it to it")
    func snapshotMidStream() async throws {
        let transport = FakeLiveTransport()
        let (task, received) = liveRun(liveSession(of: JSONValue.self, transport, LiveManualClock()))
        try await transport.connection(0).send(
            livePointSnapshot(1)
                + livePatch(2, #"[{"op":"replace","path":"/data/points/0/value","value":2}]"#)
                + livePointSnapshot(3)
                + livePatch(4, #"[{"op":"replace","path":"/data/points/0/value","value":9}]"#)
                + liveClosed("not_live", 200)
        )

        try await task.value
        #expect(try received.values == [livePoint(1), livePoint(1, 2), livePoint(3), livePoint(3, 9)])
    }

    @Test(
        "reconnects for a fresh snapshot when a patch is out of sync",
        arguments: [
            ("skips an id", livePointSnapshot(1) + livePatch(3, #"[{"op":"replace","path":"/data/points/0/value","value":2}]"#)),
            ("repeats an id", livePointSnapshot(1) + livePatch(1, #"[{"op":"replace","path":"/data/points/0/value","value":2}]"#)),
            ("has no id", livePointSnapshot(1) + livePatch(nil, #"[{"op":"remove","path":"/data"}]"#)),
            ("comes before any snapshot", livePatch(1, #"[{"op":"replace","path":"/data/points/0/value","value":2}]"#)),
            ("is not JSON", livePointSnapshot(1) + "id: 2\nevent: stream.patch\ndata: [{\n\n"),
        ]
    )
    func outOfSync(name _: String, frames: String) async throws {
        let (received, drops) = try await reconnectsAfter(frames)

        #expect(try received.last == livePoint(5))
        #expect(try !received.contains(livePoint(1, 2)))
        #expect(drops.count == 1)
        #expect(drops.first is LiveRead.StreamOutOfSyncError)
    }

    @Test(
        "reconnects for a fresh snapshot when a patch does not apply",
        arguments: [
            ("a path that does not exist", #"[{"op":"remove","path":"/data/missing"}]"#),
            ("a test that fails", #"[{"op":"test","path":"/data/points/0/timestamp","value":2}]"#),
            ("data that is not an array of operations", #"{"op":"remove","path":"/data"}"#),
        ]
    )
    func doesNotApply(name _: String, operations: String) async throws {
        let (received, drops) = try await reconnectsAfter(livePointSnapshot(1) + livePatch(2, operations))

        #expect(try received == [livePoint(1), livePoint(5)])
        #expect(drops.count == 1)
        let drop = try #require(drops.first as? LiveRead.StreamOutOfSyncError)
        #expect(drop.error is JSONPatchError)
    }

    @Test("keeps working with a server that never honors the preference, whatever its snapshots' ids")
    func neverNegotiated() async throws {
        let transport = FakeLiveTransport()
        let drops = LiveReceived<any Error>()
        let (task, received) = liveRun(liveSession(of: JSONValue.self, transport, LiveManualClock()) { drops.append($0) })
        try await transport.connection(0).send(
            livePointSnapshot(100) + livePointSnapshot(250) + ": keep-alive\n\n" + livePointSnapshot(240) + liveClosed("not_live", 200)
        )

        try await task.value
        #expect(try received.values == [livePoint(100), livePoint(250), livePoint(240)])
        #expect(drops.values.isEmpty)
        #expect(transport.requests.count == 1)
    }

    /// Runs a read whose first connection sends `frames` and holds, and whose second sends a snapshot at 5
    /// and ends; returns its answers and drops once the first connection was closed.
    private func reconnectsAfter(_ frames: String) async throws -> ([JSONValue], [any Error]) {
        let transport = FakeLiveTransport()
        let clock = LiveManualClock()
        let drops = LiveReceived<any Error>()
        let (task, received) = liveRun(liveSession(of: JSONValue.self, transport, clock) { drops.append($0) })
        let first = try await transport.connection(0)
        first.send(frames)

        try await liveEventually { clock.pendingDeadlines == [0.5] }
        #expect(first.isCancelled)
        clock.advance(by: 0.5)
        try await transport.connection(1).send(livePointSnapshot(5) + liveClosed("not_live", 200))

        try await task.value
        #expect(transport.requests.count == 2)
        return (received.values, drops.values)
    }
}

@Suite(.serialized)
struct LiveReadStreamTests {
    @Test("watch's stream yields each answer and finishes when the read stops being live")
    func streamFinishes() async throws {
        let transport = FakeLiveTransport()
        let stream = LiveRead.stream(liveSession(transport, LiveManualClock()))
        let consumer = Task {
            var values: [Int] = []
            for try await value in stream {
                values.append(value)
            }
            return values
        }
        try await transport.connection(0).send(liveSnapshot("1") + liveSnapshot("2") + liveClosed("not_live", nil))

        let values = try await consumer.value
        #expect(values.last == 2)
    }

    @Test("cancelling the task iterating watch's stream ends it quietly and closes the connection")
    func cancellingTheConsumer() async throws {
        let transport = FakeLiveTransport()
        let stream = LiveRead.stream(liveSession(transport, LiveManualClock()))
        let received = LiveReceived<Int>()
        let consumer = Task {
            for try await value in stream {
                received.append(value)
            }
        }
        let connection = try await transport.connection(0)
        connection.send(liveSnapshot("1"))
        try await liveEventually { received.values == [1] }

        consumer.cancel()
        try await consumer.value
        try await liveEventually { connection.isCancelled }
        #expect(transport.requests.count == 1)
    }

    @Test("a final error ends watch's stream with that error")
    func streamThrows() async throws {
        let transport = FakeLiveTransport()
        let stream = LiveRead.stream(liveSession(transport, LiveManualClock()))
        let consumer = Task {
            for try await _ in stream {}
        }
        try await transport.connection(0).send(liveClosed("unreadable", 500))

        await #expect(throws: LiveRead.StreamClosedError(reason: "unreadable", status: 500)) { try await consumer.value }
    }
}

@Suite(.serialized)
struct LiveReadWaitForTests {
    @Test("waitFor returns the first answer until accepts, the current one included, and closes its connection")
    func returnsTheMatch() async throws {
        let transport = FakeLiveTransport()
        let clock = LiveManualClock()
        let waiting = Task {
            try await LiveRead.first(liveSession(transport, clock), until: { $0 >= 2 }, failWhen: nil, timeout: 30)
        }
        let connection = try await transport.connection(0)
        connection.send(liveSnapshot("1") + liveSnapshot("2") + liveSnapshot("3"))

        #expect(try await waiting.value == 2)
        try await liveEventually { connection.isCancelled }
    }

    @Test("waitFor throws on the first answer failWhen accepts, checked before until")
    func failWhen() async throws {
        let transport = FakeLiveTransport()
        let waiting = Task {
            try await LiveRead.first(liveSession(transport, LiveManualClock()), until: { $0 == 2 }, failWhen: { $0 == 2 }, timeout: nil)
        }
        try await transport.connection(0).send(liveSnapshot("1") + liveSnapshot("2"))

        let error = await #expect(throws: LiveRead.WaitForFailedError<Int>.self) { try await waiting.value }
        #expect(error?.answer == 2)
    }

    @Test("waitFor gives up after its timeout and closes its connection")
    func timesOut() async throws {
        let transport = FakeLiveTransport()
        let clock = LiveManualClock()
        let waiting = Task {
            try await LiveRead.first(liveSession(transport, clock), until: { $0 > 9 }, failWhen: nil, timeout: 30)
        }
        let connection = try await transport.connection(0)
        connection.send(liveSnapshot("1"))
        try await liveEventually { clock.pendingDeadlines.contains(30) }

        clock.advance(by: 30)
        await #expect(throws: LiveRead.WaitForTimeoutError(timeout: 30)) { try await waiting.value }
        try await liveEventually { connection.isCancelled }
    }

    @Test("waitFor matches a patched answer and closes its connection")
    func matchesAPatchedAnswer() async throws {
        let transport = FakeLiveTransport()
        let expected = try livePoint(1, 7)
        let waiting = Task {
            try await LiveRead.first(
                liveSession(of: JSONValue.self, transport, LiveManualClock()),
                until: { $0 == expected },
                failWhen: nil,
                timeout: nil
            )
        }
        let connection = try await transport.connection(0)
        connection.send(livePointSnapshot(1) + livePatch(2, #"[{"op":"replace","path":"/data/points/0/value","value":7}]"#))

        #expect(try await waiting.value == expected)
        try await liveEventually { connection.isCancelled }
    }

    @Test("waitFor throws not_live when the read stops being live before an answer matches")
    func stopsBeingLive() async throws {
        let transport = FakeLiveTransport()
        let waiting = Task {
            try await LiveRead.first(liveSession(transport, LiveManualClock()), until: { $0 > 9 }, failWhen: nil, timeout: nil)
        }
        try await transport.connection(0).send(liveSnapshot("1") + liveClosed("not_live", 200))

        await #expect(throws: LiveRead.StreamClosedError(reason: "not_live", status: nil)) { try await waiting.value }
    }
}

struct LiveReadSleepTests {
    @Test("a sleep converts to nanoseconds without trapping on an infinite, huge or negative span")
    func nanoseconds() {
        #expect(LiveReadEnvironment.nanoseconds(1.5) == 1_500_000_000)
        #expect(LiveReadEnvironment.nanoseconds(0) == 0)
        #expect(LiveReadEnvironment.nanoseconds(-3) == 0)
        #expect(LiveReadEnvironment.nanoseconds(.nan) == 0)
        #expect(LiveReadEnvironment.nanoseconds(.infinity) == UInt64.max)
        #expect(LiveReadEnvironment.nanoseconds(1e30) == UInt64.max)
    }
}

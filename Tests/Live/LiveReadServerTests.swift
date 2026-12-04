import Foundation
import Testing
@testable import WhopSDK

#if canImport(FoundationNetworking)
    import FoundationNetworking
#endif

/// A resource client shaped like the ones Fern generates, with one read the tests make live.
final class LiveProbeClient: Sendable {
    private let httpClient: HTTPClient

    init(config: ClientConfig) {
        httpClient = HTTPClient(config: config)
    }

    func retrieve(name: String, since: String? = nil, requestOptions: RequestOptions? = nil) async throws -> LiveProbe {
        try await httpClient.performRequest(
            method: .get,
            path: "/probes/\(name)",
            queryParams: ["since": since.map { .string($0) }],
            requestOptions: requestOptions,
            responseType: LiveProbe.self
        )
    }

    func watch(
        name: String,
        since: String? = nil,
        requestOptions: RequestOptions? = nil,
        maxBackoff: TimeInterval = LiveRead.defaultMaxBackoff,
        onDisconnect: LiveRead.OnDisconnect? = nil
    ) -> AsyncThrowingStream<LiveProbe, any Error> {
        LiveRead.watch(
            self,
            requestOptions: requestOptions,
            maxBackoff: maxBackoff,
            onDisconnect: onDisconnect,
            rebuild: { LiveProbeClient(config: $0) }
        ) { client, requestOptions in
            try await client.retrieve(name: name, since: since, requestOptions: requestOptions)
        }
    }

    func waitFor(
        name: String,
        since: String? = nil,
        requestOptions: RequestOptions? = nil,
        until: @escaping @Sendable (LiveProbe) -> Bool,
        failWhen: (@Sendable (LiveProbe) -> Bool)? = nil,
        timeout: TimeInterval? = LiveRead.defaultWaitForTimeout,
        maxBackoff: TimeInterval = LiveRead.defaultMaxBackoff,
        onDisconnect: LiveRead.OnDisconnect? = nil
    ) async throws -> LiveProbe {
        try await LiveRead.waitFor(
            self,
            requestOptions: requestOptions,
            until: until,
            failWhen: failWhen,
            timeout: timeout,
            maxBackoff: maxBackoff,
            onDisconnect: onDisconnect,
            rebuild: { LiveProbeClient(config: $0) }
        ) { client, requestOptions in
            try await client.retrieve(name: name, since: since, requestOptions: requestOptions)
        }
    }
}

struct LiveProbe: Codable, Hashable, Sendable {
    let value: Int
}

private func probeClient(_ server: LocalEventServer, session: Networking.URLSession? = nil) -> LiveProbeClient {
    probeClient(baseURL: server.baseURL, session: session)
}

private func probeClient(baseURL: String, session: Networking.URLSession? = nil) -> LiveProbeClient {
    LiveProbeClient(
        config: ClientConfig(baseURL: baseURL, bearerAuth: .init(token: .staticToken("probe-token")), maxRetries: 0, urlSession: session)
    )
}

/// A session delegate of the kind a caller installs: it records the challenges and redirects it is
/// asked about, refuses every server certificate (pinning nothing), and follows every redirect.
private final class CallerSessionDelegate: NSObject, URLSessionTaskDelegate, @unchecked Sendable {
    let challenges = LiveReceived<String>()
    let redirects = LiveReceived<String>()

    func urlSession(
        _: Networking.URLSession,
        didReceive challenge: URLAuthenticationChallenge,
        completionHandler: @escaping (Networking.URLSession.AuthChallengeDisposition, URLCredential?) -> Void
    ) {
        challenges.append(challenge.protectionSpace.authenticationMethod)
        completionHandler(.cancelAuthenticationChallenge, nil)
    }

    func urlSession(
        _: Networking.URLSession,
        task _: URLSessionTask,
        willPerformHTTPRedirection _: Networking.HTTPURLResponse,
        newRequest request: Networking.URLRequest,
        completionHandler: @escaping (Networking.URLRequest?) -> Void
    ) {
        redirects.append(request.url?.path ?? "")
        completionHandler(request)
    }
}

private func probe(_ value: Int, id: Int? = nil) -> String {
    liveSnapshot(#"{"value":\#(value),"event":"stream.snapshot"}"#, id: id)
}

/// The live runtime against a real HTTP server on 127.0.0.1, through URLSession: what it sends, what it
/// reads, and that stopping it closes the socket.
@Suite(.serialized)
struct LiveReadServerTests {
    @Test("watch sends the read's request asking for the event stream and patches, and yields each snapshot as the read's answer type")
    func snapshots() async throws {
        let server = try LocalEventServer { connection in
            connection.startEventStream()
            connection.send(": keep-alive\n\n")
            connection.send(probe(1))
            connection.send(probe(2))
            connection.send(liveClosed("not_live", 200))
            connection.endStream()
        }
        defer { server.stop() }

        var values: [Int] = []
        for try await answer in probeClient(server).watch(name: "gmv", since: "2026-11-01") {
            values.append(answer.value)
        }

        #expect(values.last == 2)
        let head = try #require(server.requestHeads.first)
        #expect(head.hasPrefix("GET /probes/gmv?since=2026-11-01 HTTP/1.1\r\n"))
        let lines = head.lowercased().split(separator: "\r\n").map(String.init)
        #expect(lines.contains("accept: text/event-stream"))
        #expect(lines.contains(#"prefer: stream-patch="application/json-patch+json""#))
        #expect(lines.contains("authorization: bearer probe-token"))
        #expect(!lines.contains { $0.hasPrefix(LiveReadExchangeProtocol.header.lowercased()) })
    }

    @Test("watch asks every connection for patches and keeps any preference the read sends")
    func asksForPatches() async throws {
        let attempts = LiveReceived<Int>()
        let server = try LocalEventServer { connection in
            attempts.append(1)
            connection.startEventStream()
            connection.send(probe(attempts.values.count))
            connection.send(liveClosed(attempts.values.count == 1 ? "reconnect" : "not_live", nil))
            connection.endStream()
        }
        defer { server.stop() }

        var values: [Int] = []
        for try await answer in probeClient(server).watch(
            name: "gmv",
            requestOptions: RequestOptions(additionalHeaders: ["Prefer": "respond-async"]),
            maxBackoff: 0.05
        ) {
            values.append(answer.value)
        }

        #expect(values == [1, 2])
        let prefers = server.requestHeads.map { head in
            head.split(separator: "\r\n").filter { $0.lowercased().hasPrefix("prefer:") }.map(String.init)
        }
        #expect(prefers.count == 2)
        #expect(prefers.allSatisfy { $0.map { $0.lowercased() } == [#"prefer: respond-async, stream-patch="application/json-patch+json""#] })
    }

    @Test("watch applies each patch a server sends and yields the whole answer as the read's answer type, a snapshot mid-stream replacing it")
    func patches() async throws {
        let server = try LocalEventServer { connection in
            connection.startEventStream(preferenceApplied: LiveRead.patchPreference)
            connection.send(probe(1, id: 1))
            connection.send(livePatch(2, #"[{"op":"replace","path":"/value","value":2}]"#))
            connection.send(": keep-alive\n\n")
            connection.send(livePatch(
                3,
                #"""
                [{"op":"test","path":"/value","value":2},\#
                {"op":"copy","from":"/value","path":"/copied"},\#
                {"op":"add","path":"/added","value":3},\#
                {"op":"move","from":"/added","path":"/value"},\#
                {"op":"remove","path":"/copied"}]
                """#
            ))
            connection.send(probe(10, id: 4))
            connection.send(livePatch(5, #"[{"op":"replace","path":"/value","value":11}]"#))
            connection.send(liveClosed("not_live", 200))
            connection.endStream()
        }
        defer { server.stop() }
        let disconnects = LiveReceived<String>()

        var values: [Int] = []
        for try await answer in probeClient(server).watch(name: "gmv", onDisconnect: { disconnects.append("\($0)") }) {
            values.append(answer.value)
        }

        #expect(values == [1, 2, 3, 10, 11])
        #expect(disconnects.values.isEmpty)
        #expect(server.requestHeads.count == 1)
    }

    @Test(
        "a patch out of sync with its answer drops the connection, and the reconnect starts from a fresh snapshot",
        arguments: [
            ("an id gap", livePatch(3, #"[{"op":"replace","path":"/value","value":2}]"#)),
            ("a patch that does not apply", livePatch(2, #"[{"op":"remove","path":"/missing"}]"#)),
        ]
    )
    func outOfSync(name _: String, patch: String) async throws {
        let attempts = LiveReceived<Int>()
        let closes = LiveReceived<Bool>()
        let server = try LocalEventServer { connection in
            attempts.append(1)
            connection.startEventStream(preferenceApplied: LiveRead.patchPreference)
            if attempts.values.count == 1 {
                connection.send(probe(1, id: 1))
                connection.send(patch)
                closes.append(connection.waitForClientToClose(timeout: 30))
            } else {
                connection.send(probe(5, id: 1))
                connection.send(liveClosed("not_live", 200))
                connection.endStream()
            }
        }
        defer { server.stop() }
        let disconnects = LiveReceived<String>()

        var values: [Int] = []
        for try await answer in probeClient(server).watch(name: "gmv", maxBackoff: 0.05, onDisconnect: {
            disconnects.append(String(describing: type(of: $0)))
        }) {
            values.append(answer.value)
        }

        #expect(values == [1, 5])
        #expect(disconnects.values == ["StreamOutOfSyncError"])
        #expect(server.requestHeads.count == 2)
        try await liveEventually { closes.values == [true] }
    }

    @Test("cancelling the task iterating watch ends it promptly and closes the connection")
    func cancelClosesTheSocket() async throws {
        let closes = LiveReceived<Bool>()
        let server = try LocalEventServer { connection in
            connection.startEventStream()
            connection.send(probe(1))
            closes.append(connection.waitForClientToClose(timeout: 30))
        }
        defer { server.stop() }
        let received = LiveReceived<Int>()
        let consumer = Task {
            for try await answer in probeClient(server).watch(name: "gmv") {
                received.append(answer.value)
            }
        }
        try await liveEventually { received.values == [1] }

        let cancelled = Date()
        consumer.cancel()
        try await consumer.value
        try await liveEventually(timeout: 5) { closes.values == [true] }
        #expect(Date().timeIntervalSince(cancelled) < 3)
        #expect(server.requestHeads.count == 1)
    }

    @Test("waitFor returns the matching answer and closes the connection as it returns")
    func waitForClosesTheSocket() async throws {
        let closes = LiveReceived<Bool>()
        let server = try LocalEventServer { connection in
            connection.startEventStream()
            connection.send(probe(1))
            connection.send(probe(5))
            closes.append(connection.waitForClientToClose(timeout: 30))
        }
        defer { server.stop() }

        let answer = try await probeClient(server).waitFor(name: "gmv", until: { $0.value > 3 })

        #expect(answer.value == 5)
        try await liveEventually(timeout: 5) { closes.values == [true] }
    }

    @Test("a waitFor that starts on a cancelled task ends promptly instead of waiting on a connection that never opens")
    func cancelledBeforeOpening() async throws {
        let server = try LocalEventServer { connection in
            connection.startEventStream()
            _ = connection.waitForClientToClose(timeout: 30)
        }
        defer { server.stop() }
        let client = probeClient(server)

        let started = Date()
        let reading = Task {
            withUnsafeCurrentTask { $0?.cancel() }
            return try? await client.waitFor(name: "gmv", until: { _ in true }, timeout: 60)
        }
        _ = await reading.value

        #expect(Date().timeIntervalSince(started) < 10)
    }

    @Test("a waitFor cancelled before its request exists throws CancellationError, not the client's WhopSDKError.networkError")
    func cancelledBeforeTheRequestExists() async throws {
        let client = LiveProbeClient(
            config: ClientConfig(
                baseURL: "https://live.audit.invalid",
                bearerAuth: .init(token: .provider {
                    try Task.checkCancellation()
                    return "probe-token"
                }),
                maxRetries: 0
            )
        )

        let reading = Task {
            withUnsafeCurrentTask { $0?.cancel() }
            return try await client.waitFor(name: "gmv", until: { _ in true }, timeout: nil)
        }

        await #expect(throws: CancellationError.self) { try await reading.value }
    }

    @Test("a waitFor on a cancelled task throws CancellationError, however far its send got")
    func cancelledReadThrowsCancellation() async throws {
        let server = try LocalEventServer { connection in
            connection.startEventStream()
            _ = connection.waitForClientToClose(timeout: 30)
        }
        defer { server.stop() }
        let client = probeClient(server)

        let reading = Task {
            withUnsafeCurrentTask { $0?.cancel() }
            return try await client.waitFor(name: "gmv", until: { _ in true }, timeout: nil)
        }

        await #expect(throws: CancellationError.self) { try await reading.value }
    }

    @Test("a client error from the server throws the error the read throws for it")
    func clientError() async throws {
        let server = try LocalEventServer { connection in
            connection.respond(status: 403, contentType: "application/json", body: #"{"error":{"message":"no stats for you"}}"#)
        }
        defer { server.stop() }
        let client = probeClient(server)

        let read = await #expect(throws: WhopSDKError.self) { _ = try await client.retrieve(name: "gmv") }
        let watched = await #expect(throws: WhopSDKError.self) {
            for try await _ in client.watch(name: "gmv") {}
        }

        guard case let .httpError(readError) = read, case let .httpError(watchError) = watched else {
            Issue.record("expected the read's HTTP error from both, got \(String(describing: read)) and \(String(describing: watched))")
            return
        }
        #expect(watchError.statusCode == 403)
        #expect(watchError.kind == readError.kind)
        #expect(watchError.body?.message == readError.body?.message)
        #expect(server.requestHeads.count == 2)
    }

    @Test("a dropped connection reconnects and is reported to onDisconnect")
    func reconnectsAfterADrop() async throws {
        let attempts = LiveReceived<Int>()
        let server = try LocalEventServer { connection in
            attempts.append(1)
            connection.startEventStream()
            if attempts.values.count == 1 {
                connection.send(probe(1))
                connection.endStream()
            } else {
                connection.send(probe(2))
                connection.send(liveClosed("not_live", nil))
                connection.endStream()
            }
        }
        defer { server.stop() }
        let disconnects = LiveReceived<String>()

        var values: [Int] = []
        for try await answer in probeClient(server).watch(name: "gmv", maxBackoff: 0.05, onDisconnect: {
            disconnects.append(String(describing: type(of: $0)))
        }) {
            values.append(answer.value)
        }

        #expect(values.last == 2)
        #expect(server.requestHeads.count == 2)
        #expect(disconnects.values == ["StreamEndedError"])
    }

    @Test("a read the server answers once is that answer, then the stream ends")
    func plainAnswer() async throws {
        let server = try LocalEventServer { connection in
            connection.respond(status: 200, contentType: "application/json", body: #"{"value":7}"#)
        }
        defer { server.stop() }

        var values: [Int] = []
        for try await answer in probeClient(server).watch(name: "gmv") {
            values.append(answer.value)
        }

        #expect(values == [7])
    }

    @Test("a server certificate that fails verification ends watch with the connection's error, without a reconnect")
    func untrustedCertificate() async throws {
        let server = try LocalTLSServer()
        defer { server.stop() }
        let disconnects = LiveReceived<String>()
        let started = Date()

        let error = await #expect(throws: URLError.self) {
            for try await _ in probeClient(baseURL: "https://127.0.0.1:\(server.port)").watch(
                name: "gmv",
                maxBackoff: 0.05,
                onDisconnect: { disconnects.append("\($0)") }
            ) {}
        }

        #expect(error.map(LiveRead.refusesConnection) == true)
        #expect(disconnects.values.isEmpty)
        #expect(Date().timeIntervalSince(started) < 10)
    }

    #if canImport(FoundationNetworking)
        @Test("on Linux, a live read refuses a session with a delegate rather than bypass it")
        func sessionWithADelegate() async throws {
            let server = try LocalEventServer { connection in
                connection.respond(status: 200, contentType: "application/json", body: #"{"value":7}"#)
            }
            defer { server.stop() }
            let session = Networking.URLSession(configuration: .ephemeral, delegate: CallerSessionDelegate(), delegateQueue: nil)
            defer { session.invalidateAndCancel() }

            await #expect(throws: LiveRead.UnsupportedSessionError()) {
                for try await _ in probeClient(server, session: session).watch(name: "gmv") {}
            }
            #expect(server.requestHeads.isEmpty)
        }
    #else
        @Test("the session's delegate decides a live read's server certificate, as for every request")
        func sessionDelegateDecidesTheCertificate() async throws {
            let server = try LocalTLSServer()
            defer { server.stop() }
            let delegate = CallerSessionDelegate()
            let session = Networking.URLSession(configuration: .ephemeral, delegate: delegate, delegateQueue: nil)
            defer { session.invalidateAndCancel() }

            let error = await #expect(throws: URLError.self) {
                for try await _ in probeClient(baseURL: "https://127.0.0.1:\(server.port)", session: session).watch(name: "gmv", maxBackoff: 0.05) {}
            }

            #expect(error?.code == .cancelled)
            #expect(delegate.challenges.values.contains(NSURLAuthenticationMethodServerTrust))
        }

        @Test("the session's delegate sees a live read's redirects, and its streams arrive through the session")
        func sessionDelegateSeesRedirects() async throws {
            let server = try LocalEventServer { connection in
                if connection.head.hasPrefix("GET /probes/gmv") {
                    connection.respond(status: 302, location: "/probes/moved")
                } else {
                    connection.startEventStream()
                    connection.send(probe(3))
                    connection.send(liveClosed("not_live", nil))
                    connection.endStream()
                }
            }
            defer { server.stop() }
            let delegate = CallerSessionDelegate()
            let session = Networking.URLSession(configuration: .ephemeral, delegate: delegate, delegateQueue: nil)
            defer { session.invalidateAndCancel() }

            var values: [Int] = []
            for try await answer in probeClient(server, session: session).watch(name: "gmv") {
                values.append(answer.value)
            }

            #expect(values == [3])
            #expect(delegate.redirects.values == ["/probes/moved"])
            #expect(server.requestHeads.last?.lowercased().contains("accept: text/event-stream") == true)
        }
    #endif
}

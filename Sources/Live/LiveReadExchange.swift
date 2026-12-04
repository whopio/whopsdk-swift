import Foundation

#if canImport(FoundationNetworking)
    import FoundationNetworking
#endif

/// What a live read sends and how it reads an answer, both through the generated read itself.
///
/// The read runs on a second resource client, built from the caller's client configuration, whose
/// session (`LiveReadExchangeProtocol`) records the request the read builds instead of sending it,
/// or answers it with what the stream received, so the read itself decodes it or throws for it.
struct LiveReadExchange<Answer: Sendable>: @unchecked Sendable {
    let request: @Sendable () async throws -> Networking.URLRequest
    let answer: @Sendable (_ status: Int, _ headers: [String: String], _ body: Data) async throws -> Answer
    /// The caller's session, which each connection goes through.
    let session: Networking.URLSession

    init(
        request: @escaping @Sendable () async throws -> Networking.URLRequest,
        answer: @escaping @Sendable (_ status: Int, _ headers: [String: String], _ body: Data) async throws -> Answer,
        session: Networking.URLSession
    ) {
        self.request = request
        self.answer = answer
        self.session = session
    }

    init<Client: Sendable>(
        _ client: Client,
        requestOptions: RequestOptions?,
        rebuild: @escaping @Sendable (ClientConfig) -> Client,
        read: @escaping @Sendable (Client, RequestOptions?) async throws -> Answer
    ) throws {
        guard let config = Mirror(reflecting: client).descendant("httpClient", "clientConfig") as? ClientConfig else {
            throw LiveRead.UnsupportedClientError()
        }
        #if canImport(FoundationNetworking)
            if config.urlSession.delegate != nil { throw LiveRead.UnsupportedSessionError() }
        #endif
        let options = LiveReadOptions(value: requestOptions)
        let through = { @Sendable (id: String) in rebuild(LiveReadExchangeProtocol.config(config, exchange: id)) }
        self.init(
            request: {
                let id = UUID().uuidString
                let client = through(id)
                var request = try await LiveReadExchangeProtocol.capture(id: id) {
                    _ = try await read(client, options.value)
                }
                request.setValue(LiveRead.eventStream, forHTTPHeaderField: "Accept")
                let prefer = request.value(forHTTPHeaderField: "Prefer").flatMap { $0.isEmpty ? nil : $0 }
                request.setValue(prefer.map { "\($0), \(LiveRead.patchPreference)" } ?? LiveRead.patchPreference, forHTTPHeaderField: "Prefer")
                return request
            },
            answer: { status, headers, body in
                let id = UUID().uuidString
                let client = through(id)
                return try await LiveReadExchangeProtocol.replay(id: id, status: status, headers: headers, body: body) {
                    try await read(client, options.value)
                }
            },
            session: config.urlSession
        )
    }
}

private struct LiveReadOptions: @unchecked Sendable {
    let value: RequestOptions?
}

final class LiveReadExchangeProtocol: Networking.URLProtocol {
    private enum Slot {
        case capturing
        case captured(Networking.URLRequest)
        case answering(status: Int, headers: [String: String], body: Data)
    }

    private struct NothingSent: Error {}

    private final class Slots: @unchecked Sendable {
        private let lock = NSLock()
        private var slots: [String: Slot] = [:]

        func fill(_ id: String, with slot: Slot) {
            lock.lock()
            defer { lock.unlock() }
            slots[id] = slot
        }

        func empty(_ id: String) -> Slot? {
            lock.lock()
            defer { lock.unlock() }
            return slots.removeValue(forKey: id)
        }

        func claim(_ id: String, request: Networking.URLRequest) -> Slot? {
            lock.lock()
            defer { lock.unlock() }
            let slot = slots[id]
            if case .capturing = slot {
                slots[id] = .captured(request)
            }
            return slot
        }
    }

    static let header = "X-Whop-Live-Exchange"
    private static let slots = Slots()
    private static let session: Networking.URLSession = {
        let configuration = Networking.URLSessionConfiguration.ephemeral
        configuration.protocolClasses = [LiveReadExchangeProtocol.self]
        configuration.urlCache = nil
        configuration.httpShouldSetCookies = false
        configuration.httpCookieAcceptPolicy = .never
        return Networking.URLSession(configuration: configuration)
    }()

    /// `config` sending through the exchange: one try, the exchange's session, and the id the exchange knows its requests by.
    static func config(_ config: ClientConfig, exchange id: String) -> ClientConfig {
        ClientConfig(
            environment: config.environment,
            baseURL: config.baseURL,
            headerAuth: config.headerAuth,
            bearerAuth: config.bearerAuth,
            basicAuth: config.basicAuth,
            headers: (config.headers ?? [:]).merging([header: id]) { _, exchange in exchange },
            timeout: config.timeout,
            maxRetries: 0,
            urlSession: session
        )
    }

    static func capture(id: String, _ send: () async throws -> Void) async throws -> Networking.URLRequest {
        slots.fill(id, with: .capturing)
        do {
            try await send()
        } catch {
            let slot = slots.empty(id)
            // The client reports a cancelled send as WhopSDKError.networkError; a cancelled read throws
            // CancellationError however far its send got.
            try Task.checkCancellation()
            if case var .captured(request) = slot {
                request.setValue(nil, forHTTPHeaderField: header)
                return request
            }
            throw error
        }
        _ = slots.empty(id)
        throw NothingSent()
    }

    static func replay<Answer>(
        id: String,
        status: Int,
        headers: [String: String],
        body: Data,
        _ send: () async throws -> Answer
    ) async throws -> Answer {
        slots.fill(id, with: .answering(status: status, headers: headers, body: body))
        defer { _ = slots.empty(id) }
        return try await send()
    }

    override class func canInit(with _: Networking.URLRequest) -> Bool {
        true
    }

    override class func canonicalRequest(for request: Networking.URLRequest) -> Networking.URLRequest {
        request
    }

    override func startLoading() {
        let slot = request.value(forHTTPHeaderField: Self.header).flatMap { Self.slots.claim($0, request: request) }
        guard case let .answering(status, headers, body) = slot else {
            client?.urlProtocol(self, didFailWithError: URLError(.timedOut))
            return
        }
        guard
            let url = request.url,
            let response = Networking.HTTPURLResponse(
                url: url,
                statusCode: status,
                httpVersion: "HTTP/1.1",
                headerFields: headers.filter { $0.key.caseInsensitiveCompare("Content-Type") == .orderedSame }
            )
        else {
            client?.urlProtocol(self, didFailWithError: URLError(.badURL))
            return
        }
        client?.urlProtocol(self, didReceive: response, cacheStoragePolicy: .notAllowed)
        client?.urlProtocol(self, didLoad: body)
        client?.urlProtocolDidFinishLoading(self)
    }

    override func stopLoading() {}
}

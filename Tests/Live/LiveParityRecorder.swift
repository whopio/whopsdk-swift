import Foundation
import Testing
@testable import WhopSDK

#if canImport(FoundationNetworking)
    import FoundationNetworking
#endif

/// Records every request a client sends through its session, at the session's protocol layer, and
/// answers each one 404, so the rendered parity tests can hold each live read's `watch` and
/// `waitFor` requests to the read's own.
final class LiveParityRecorder: @unchecked Sendable {
    /// Request options every parity call passes, so they reach the streamed request as they reach the read's.
    static let requestOptions = RequestOptions(
        timeout: 20,
        additionalHeaders: ["X-Live-Parity": "a b/c"],
        additionalQueryParameters: ["live_parity": "1/2"]
    )

    let host = "\(UUID().uuidString.lowercased()).live-parity.invalid"
    let session: Networking.URLSession = {
        let configuration = Networking.URLSessionConfiguration.ephemeral
        configuration.protocolClasses = [LiveParityProtocol.self]
        return Networking.URLSession(configuration: configuration)
    }()

    var baseURL: String {
        "https://\(host)/api/v1"
    }

    /// The read sent first, then `times` streamed requests: each the read's, but for `Accept: text/event-stream`
    /// and the JSON Patch preference (`Prefer`).
    func expectStreamedTheRead(times: Int) throws {
        let requests = LiveParityProtocol.requests(to: host)
        try #require(requests.count == times + 1)
        let read = requests[0]
        #expect(read.value(forHTTPHeaderField: "Accept") != LiveRead.eventStream)
        #expect(read.value(forHTTPHeaderField: "Prefer") == nil)
        for streamed in requests.dropFirst() {
            #expect(streamed.httpMethod == read.httpMethod)
            #expect(streamed.url == read.url)
            #expect(streamed.httpBody == read.httpBody)
            #expect(streamed.timeoutInterval == read.timeoutInterval)
            #expect(Self.headers(of: streamed) == Self.headers(of: read))
            #expect(streamed.value(forHTTPHeaderField: "Accept") == LiveRead.eventStream)
            #expect(streamed.value(forHTTPHeaderField: "Prefer") == LiveRead.patchPreference)
        }
        #expect(read.url?.query?.contains("live_parity=1/2") == true)
        #expect(Self.headers(of: read)["x-live-parity"] == "a b/c")
        #expect(Self.headers(of: read)["authorization"] == "Bearer parity-token")
    }

    private static func headers(of request: Networking.URLRequest) -> [String: String] {
        Dictionary(
            (request.allHTTPHeaderFields ?? [:]).map { ($0.key.lowercased(), $0.value) },
            uniquingKeysWith: { first, _ in first }
        ).filter { $0.key != "accept" && $0.key != "prefer" }
    }
}

private final class LiveParityProtocol: Networking.URLProtocol {
    private final class Recorded: @unchecked Sendable {
        private let lock = NSLock()
        private var requests: [String: [Networking.URLRequest]] = [:]

        func append(_ request: Networking.URLRequest) {
            lock.lock()
            requests[request.url?.host ?? "", default: []].append(request)
            lock.unlock()
        }

        func requests(to host: String) -> [Networking.URLRequest] {
            lock.lock()
            defer { lock.unlock() }
            return requests[host] ?? []
        }
    }

    private static let recorded = Recorded()

    static func requests(to host: String) -> [Networking.URLRequest] {
        recorded.requests(to: host)
    }

    override class func canInit(with request: Networking.URLRequest) -> Bool {
        request.url?.host?.hasSuffix(".live-parity.invalid") == true
    }

    override class func canonicalRequest(for request: Networking.URLRequest) -> Networking.URLRequest {
        request
    }

    override func startLoading() {
        Self.recorded.append(request)
        guard
            let url = request.url,
            let response = Networking.HTTPURLResponse(
                url: url,
                statusCode: 404,
                httpVersion: "HTTP/1.1",
                headerFields: ["Content-Type": "application/json"]
            )
        else {
            client?.urlProtocol(self, didFailWithError: URLError(.badURL))
            return
        }
        client?.urlProtocol(self, didReceive: response, cacheStoragePolicy: .notAllowed)
        client?.urlProtocol(self, didLoad: Data(#"{"error":{"message":"recorded"}}"#.utf8))
        client?.urlProtocolDidFinishLoading(self)
    }

    override func stopLoading() {}
}

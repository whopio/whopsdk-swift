import Foundation
import Testing
@testable import WhopSDK

#if canImport(FoundationNetworking)
    import FoundationNetworking
#endif

struct EnvironmentTests {
    private static let cardPaths = ["/payments/direct", "/setup_intents/direct"]

    @Test("the default environment sends the card calls to its vault host and everything else to its API host")
    func defaultEnvironment() async throws {
        for path in Self.cardPaths {
            #expect(try await sentTo(server: .vault, path: path) == "https://vault-api.whop.com/api/v1" + path)
        }
        #expect(try await sentTo(path: "/payments") == "https://api.whop.com/api/v1/payments")
    }

    @Test("the sandbox environment sends them to its sandbox hosts")
    func sandboxEnvironment() async throws {
        for path in Self.cardPaths {
            #expect(try await sentTo(environment: .sandbox, server: .vault, path: path) == "https://sandbox-vault-api.whop.com/api/v1" + path)
        }
        #expect(try await sentTo(environment: .sandbox, path: "/payments") == "https://sandbox-api.whop.com/api/v1/payments")
    }

    @Test("an explicit base URL receives every call, whatever its server")
    func explicitBaseURL() async throws {
        let proxy = "https://proxy.environment.invalid/api/v1"
        for path in Self.cardPaths {
            #expect(try await sentTo(environment: .sandbox, baseURL: proxy, server: .vault, path: path) == proxy + path)
        }
        #expect(try await sentTo(baseURL: proxy, path: "/payments") == proxy + "/payments")
    }

    @Test("the client takes an environment, and a base URL alone as before")
    func initializers() {
        _ = Whop(token: "token")
        _ = Whop(environment: .sandbox, token: "token")
        _ = Whop(baseURL: "https://proxy.environment.invalid/api/v1", token: "token")
        _ = Whop(environment: WhopEnvironment(api: "https://api.environment.invalid", vault: "https://vault.environment.invalid"), token: { "token" })
        #expect(WhopEnvironment.production == WhopEnvironment(api: "https://api.whop.com/api/v1", vault: "https://vault-api.whop.com/api/v1"))
        #expect(WhopEnvironment.sandbox == WhopEnvironment(api: "https://sandbox-api.whop.com/api/v1", vault: "https://sandbox-vault-api.whop.com/api/v1"))
    }

    private func sentTo(
        environment: WhopEnvironment = .production,
        baseURL: String? = nil,
        server: WhopServer = .api,
        path: String
    ) async throws -> String {
        let configuration = Networking.URLSessionConfiguration.ephemeral
        configuration.protocolClasses = [EnvironmentEchoProtocol.self]
        let session = Networking.URLSession(configuration: configuration)
        let client = HTTPClient(config: ClientConfig(environment: environment, baseURL: baseURL, maxRetries: 0, urlSession: session))
        let echoed = try await client.performRequest(method: .post, server: server, path: path, responseType: Foundation.Data.self)
        return String(decoding: echoed, as: UTF8.self)
    }
}

private final class EnvironmentEchoProtocol: Networking.URLProtocol {
    override class func canInit(with request: Networking.URLRequest) -> Bool {
        true
    }

    override class func canonicalRequest(for request: Networking.URLRequest) -> Networking.URLRequest {
        request
    }

    override func startLoading() {
        guard let url = request.url,
              let response = Networking.HTTPURLResponse(url: url, statusCode: 200, httpVersion: nil, headerFields: ["Content-Type": "text/plain"])
        else { return }
        client?.urlProtocol(self, didReceive: response, cacheStoragePolicy: .notAllowed)
        client?.urlProtocol(self, didLoad: Data(url.absoluteString.utf8))
        client?.urlProtocolDidFinishLoading(self)
    }

    override func stopLoading() {}
}

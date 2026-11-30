import Foundation

public struct WhopEnvironment: Swift.Sendable, Swift.Hashable {
    public let api: Swift.String
    public let vault: Swift.String

    public init(api: Swift.String, vault: Swift.String) {
        self.api = api
        self.vault = vault
    }

    public static let production = WhopEnvironment(
        api: "https://api.whop.com/api/v1",
        vault: "https://vault-api.whop.com/api/v1"
    )
    public static let sandbox = WhopEnvironment(
        api: "https://sandbox-api.whop.com/api/v1",
        vault: "https://sandbox-vault-api.whop.com/api/v1"
    )

    func url(for server: WhopServer) -> Swift.String {
        switch server {
        case .api:
            return api
        case .vault:
            return vault
        }
    }
}

enum WhopServer: Swift.Sendable {
    case api
    case vault
}

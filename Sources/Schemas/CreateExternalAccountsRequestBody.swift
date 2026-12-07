import Foundation

public enum CreateExternalAccountsRequestBody: Codable, Hashable, Sendable {
    case aimerce(CreateAimerceExternalAccount)
    case facebook(CreateFacebookExternalAccount)
    case klaviyo(CreateKlaviyoExternalAccount)
    case shopify(CreateShopifyExternalAccount)
    case tiktok(CreateTiktokExternalAccount)

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        let discriminant = try container.decode(String.self, forKey: .platform)
        switch discriminant {
        case "aimerce":
            self = .aimerce(try CreateAimerceExternalAccount(from: decoder))
        case "facebook":
            self = .facebook(try CreateFacebookExternalAccount(from: decoder))
        case "klaviyo":
            self = .klaviyo(try CreateKlaviyoExternalAccount(from: decoder))
        case "shopify":
            self = .shopify(try CreateShopifyExternalAccount(from: decoder))
        case "tiktok":
            self = .tiktok(try CreateTiktokExternalAccount(from: decoder))
        default:
            throw DecodingError.dataCorrupted(
                DecodingError.Context(
                    codingPath: decoder.codingPath,
                    debugDescription: "Unknown shape discriminant value: \(discriminant)"
                )
            )
        }
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        switch self {
        case .aimerce(let data):
            try container.encode("aimerce", forKey: .platform)
            try data.encode(to: encoder)
        case .facebook(let data):
            try container.encode("facebook", forKey: .platform)
            try data.encode(to: encoder)
        case .klaviyo(let data):
            try container.encode("klaviyo", forKey: .platform)
            try data.encode(to: encoder)
        case .shopify(let data):
            try container.encode("shopify", forKey: .platform)
            try data.encode(to: encoder)
        case .tiktok(let data):
            try container.encode("tiktok", forKey: .platform)
            try data.encode(to: encoder)
        }
    }

    enum CodingKeys: String, CodingKey, CaseIterable {
        case platform
    }
}
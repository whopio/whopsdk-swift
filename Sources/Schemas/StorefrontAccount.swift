import Foundation

public struct StorefrontAccount: Codable, Hashable, Sendable {
    /// Account banner image URL. `null` when the account has not set one.
    public let bannerImageUrl: Nullable<String>
    /// Account ID, prefixed `biz_`.
    public let id: String
    /// Account logo image URL. `null` when the account has not set one.
    public let logoUrl: Nullable<String>
    /// Account public route identifier, used in the `whop.com/{route}` storefront path.
    public let route: String
    /// Account display name.
    public let title: String
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        bannerImageUrl: Nullable<String>,
        id: String,
        logoUrl: Nullable<String>,
        route: String,
        title: String,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.bannerImageUrl = bannerImageUrl
        self.id = id
        self.logoUrl = logoUrl
        self.route = route
        self.title = title
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.bannerImageUrl = try container.decode(Nullable<String>.self, forKey: .bannerImageUrl)
        self.id = try container.decode(String.self, forKey: .id)
        self.logoUrl = try container.decode(Nullable<String>.self, forKey: .logoUrl)
        self.route = try container.decode(String.self, forKey: .route)
        self.title = try container.decode(String.self, forKey: .title)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.bannerImageUrl, forKey: .bannerImageUrl)
        try container.encode(self.id, forKey: .id)
        try container.encode(self.logoUrl, forKey: .logoUrl)
        try container.encode(self.route, forKey: .route)
        try container.encode(self.title, forKey: .title)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case bannerImageUrl = "banner_image_url"
        case id
        case logoUrl = "logo_url"
        case route
        case title
    }
}
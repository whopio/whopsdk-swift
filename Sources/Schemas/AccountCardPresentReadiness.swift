import Foundation

public struct AccountCardPresentReadiness: Codable, Hashable, Sendable {
    /// The Tap to Pay platform this entry is for.
    public let platform: AccountCardPresentReadinessPlatform
    /// Whether the account can collect in-person payments on this platform. `active`: the account can collect. `needs_onboarding`: the account is eligible but Tap to Pay is off. Turn it on with `card_present_enabled` in the account preferences. `pending`: Tap to Pay is on and Whop is still enabling card payments on the account. `unsupported`: the country, the account state, or the payment account does not allow it.
    public let status: AccountCardPresentReadinessStatus
    public let supportedCountries: [String]
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        platform: AccountCardPresentReadinessPlatform,
        status: AccountCardPresentReadinessStatus,
        supportedCountries: [String],
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.platform = platform
        self.status = status
        self.supportedCountries = supportedCountries
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.platform = try container.decode(AccountCardPresentReadinessPlatform.self, forKey: .platform)
        self.status = try container.decode(AccountCardPresentReadinessStatus.self, forKey: .status)
        self.supportedCountries = try container.decode([String].self, forKey: .supportedCountries)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.platform, forKey: .platform)
        try container.encode(self.status, forKey: .status)
        try container.encode(self.supportedCountries, forKey: .supportedCountries)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case platform
        case status
        case supportedCountries = "supported_countries"
    }
}
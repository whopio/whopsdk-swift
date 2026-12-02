import Foundation

public struct CardPresentOnboardingAndroid: Codable, Hashable, Sendable {
    /// Always `card_present_onboarding`.
    public let object: CardPresentOnboardingAndroidObject
    /// Whether the account can collect in-person payments. `active`: the account can collect. `needs_onboarding`: the account is eligible but not enabled, so request onboarding. `pending`: onboarding was requested and Whop is still enabling card payments on the account. `unsupported`: the country, the account state, or the payment account does not allow it.
    public let status: CardPresentOnboardingAndroidStatus
    public let supportedCountries: [String]
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        object: CardPresentOnboardingAndroidObject,
        status: CardPresentOnboardingAndroidStatus,
        supportedCountries: [String],
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.object = object
        self.status = status
        self.supportedCountries = supportedCountries
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.object = try container.decode(CardPresentOnboardingAndroidObject.self, forKey: .object)
        self.status = try container.decode(CardPresentOnboardingAndroidStatus.self, forKey: .status)
        self.supportedCountries = try container.decode([String].self, forKey: .supportedCountries)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.object, forKey: .object)
        try container.encode(self.status, forKey: .status)
        try container.encode(self.supportedCountries, forKey: .supportedCountries)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case object
        case status
        case supportedCountries = "supported_countries"
    }
}
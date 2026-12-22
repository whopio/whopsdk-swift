import Foundation

public struct CardPresentOnboardingAndroid: Codable, Hashable, Sendable {
    /// The country of the business address that in-person payments are taken at. A two-letter ISO 3166-1 code. Null when the account has no address or country.
    public let businessCountry: Nullable<String>
    /// Always `card_present_onboarding`.
    public let object: CardPresentOnboardingAndroidObject
    /// Whether the account can collect in-person payments. `active`: the account can collect. `needs_onboarding`: the account is eligible but not enabled, so request onboarding. `pending`: onboarding was requested and Whop is still enabling card payments on the account. `unsupported`: the country, the account state, or the payment account does not allow it.
    public let status: CardPresentOnboardingAndroidStatus
    public let supportedCountries: [String]
    /// Why the status is `unsupported`. `country_unsupported`: Tap to Pay on Android is not offered in `business_country`. `business_country_mismatch`: the payment account cannot take in-person payments at a business address in `business_country`. `account_unsupported`: the account or its payment account does not allow it. Null when the status is not `unsupported`.
    public let unsupportedReason: Nullable<CardPresentOnboardingAndroidUnsupportedReason>
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        businessCountry: Nullable<String>,
        object: CardPresentOnboardingAndroidObject,
        status: CardPresentOnboardingAndroidStatus,
        supportedCountries: [String],
        unsupportedReason: Nullable<CardPresentOnboardingAndroidUnsupportedReason>,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.businessCountry = businessCountry
        self.object = object
        self.status = status
        self.supportedCountries = supportedCountries
        self.unsupportedReason = unsupportedReason
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.businessCountry = try container.decode(Nullable<String>.self, forKey: .businessCountry)
        self.object = try container.decode(CardPresentOnboardingAndroidObject.self, forKey: .object)
        self.status = try container.decode(CardPresentOnboardingAndroidStatus.self, forKey: .status)
        self.supportedCountries = try container.decode([String].self, forKey: .supportedCountries)
        self.unsupportedReason = try container.decode(Nullable<CardPresentOnboardingAndroidUnsupportedReason>.self, forKey: .unsupportedReason)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.businessCountry, forKey: .businessCountry)
        try container.encode(self.object, forKey: .object)
        try container.encode(self.status, forKey: .status)
        try container.encode(self.supportedCountries, forKey: .supportedCountries)
        try container.encode(self.unsupportedReason, forKey: .unsupportedReason)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case businessCountry = "business_country"
        case object
        case status
        case supportedCountries = "supported_countries"
        case unsupportedReason = "unsupported_reason"
    }
}
import Foundation

public struct AccountTaxRegistration: Codable, Hashable, Sendable {
    /// Code of the country that issued the registration, in ISO 3166-1 alpha-2 format. `XI` for a Northern Ireland registration. `null` for an EU OSS registration, or an EU VAT number without a recognized country prefix.
    public let country: Nullable<String>
    /// Tax identifier ID, prefixed `txid_`.
    public let id: String
    /// Last four letters or digits of the registration number.
    public let last4: String
    /// Tax ID type.
    public let type: AccountTaxRegistrationType
    public let validation: AccountTaxValidation
    /// Full registration number for public registration types only, for example `DE123456789`. See the [tax IDs guide](/developer/guides/tax-ids). `null` for other types, which show only `last4`.
    public let value: Nullable<String>
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        country: Nullable<String>,
        id: String,
        last4: String,
        type: AccountTaxRegistrationType,
        validation: AccountTaxValidation,
        value: Nullable<String>,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.country = country
        self.id = id
        self.last4 = last4
        self.type = type
        self.validation = validation
        self.value = value
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.country = try container.decode(Nullable<String>.self, forKey: .country)
        self.id = try container.decode(String.self, forKey: .id)
        self.last4 = try container.decode(String.self, forKey: .last4)
        self.type = try container.decode(AccountTaxRegistrationType.self, forKey: .type)
        self.validation = try container.decode(AccountTaxValidation.self, forKey: .validation)
        self.value = try container.decode(Nullable<String>.self, forKey: .value)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.country, forKey: .country)
        try container.encode(self.id, forKey: .id)
        try container.encode(self.last4, forKey: .last4)
        try container.encode(self.type, forKey: .type)
        try container.encode(self.validation, forKey: .validation)
        try container.encode(self.value, forKey: .value)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case country
        case id
        case last4
        case type
        case validation
        case value
    }
}
import Foundation

public struct ShipmentLabelAddress: Codable, Hashable, Sendable {
    /// The city.
    public let city: String
    /// The two-letter country code. Only `US` is supported.
    public let country: ShipmentLabelAddressCountry
    /// The street address.
    public let line1: String
    /// The apartment, suite or unit.
    public let line2: Nullable<String>
    /// The sender's name or business name.
    public let name: String
    /// The phone number the carrier can reach.
    public let phone: Nullable<String>
    /// The ZIP code.
    public let postalCode: String
    /// The two-letter state code.
    public let state: String
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        city: String,
        country: ShipmentLabelAddressCountry,
        line1: String,
        line2: Nullable<String>,
        name: String,
        phone: Nullable<String>,
        postalCode: String,
        state: String,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.city = city
        self.country = country
        self.line1 = line1
        self.line2 = line2
        self.name = name
        self.phone = phone
        self.postalCode = postalCode
        self.state = state
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.city = try container.decode(String.self, forKey: .city)
        self.country = try container.decode(ShipmentLabelAddressCountry.self, forKey: .country)
        self.line1 = try container.decode(String.self, forKey: .line1)
        self.line2 = try container.decode(Nullable<String>.self, forKey: .line2)
        self.name = try container.decode(String.self, forKey: .name)
        self.phone = try container.decode(Nullable<String>.self, forKey: .phone)
        self.postalCode = try container.decode(String.self, forKey: .postalCode)
        self.state = try container.decode(String.self, forKey: .state)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.city, forKey: .city)
        try container.encode(self.country, forKey: .country)
        try container.encode(self.line1, forKey: .line1)
        try container.encode(self.line2, forKey: .line2)
        try container.encode(self.name, forKey: .name)
        try container.encode(self.phone, forKey: .phone)
        try container.encode(self.postalCode, forKey: .postalCode)
        try container.encode(self.state, forKey: .state)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case city
        case country
        case line1
        case line2
        case name
        case phone
        case postalCode = "postal_code"
        case state
    }
}
import Foundation

public struct MailingAddress: Codable, Hashable, Sendable {
    /// The city. `null` when none was entered.
    public let city: Nullable<String>
    /// The ISO 3166-1 alpha-2 country code, such as `US`. `null` when none was entered.
    public let country: Nullable<String>
    /// When the address was first saved, as an ISO 8601 timestamp.
    public let createdAt: String
    /// Mailing address ID, prefixed `ma_`.
    public let id: String
    /// The first street address line. `null` when none was entered.
    public let line1: Nullable<String>
    /// The second street address line, such as an apartment or suite. `null` when none was entered.
    public let line2: Nullable<String>
    /// The name entered with the address. `null` when none was entered.
    public let name: Nullable<String>
    /// The phone number last saved with this address. `null` when none was saved, or for a member's address without `member:phone:read` on the account.
    public let phone: Nullable<String>
    /// The postal or ZIP code. `null` when none was entered.
    public let postalCode: Nullable<String>
    /// The state, province or region, such as `CA`. `null` when none was entered.
    public let state: Nullable<String>
    /// When the address was last changed, as an ISO 8601 timestamp.
    public let updatedAt: String
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        city: Nullable<String>,
        country: Nullable<String>,
        createdAt: String,
        id: String,
        line1: Nullable<String>,
        line2: Nullable<String>,
        name: Nullable<String>,
        phone: Nullable<String>,
        postalCode: Nullable<String>,
        state: Nullable<String>,
        updatedAt: String,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.city = city
        self.country = country
        self.createdAt = createdAt
        self.id = id
        self.line1 = line1
        self.line2 = line2
        self.name = name
        self.phone = phone
        self.postalCode = postalCode
        self.state = state
        self.updatedAt = updatedAt
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.city = try container.decode(Nullable<String>.self, forKey: .city)
        self.country = try container.decode(Nullable<String>.self, forKey: .country)
        self.createdAt = try container.decode(String.self, forKey: .createdAt)
        self.id = try container.decode(String.self, forKey: .id)
        self.line1 = try container.decode(Nullable<String>.self, forKey: .line1)
        self.line2 = try container.decode(Nullable<String>.self, forKey: .line2)
        self.name = try container.decode(Nullable<String>.self, forKey: .name)
        self.phone = try container.decode(Nullable<String>.self, forKey: .phone)
        self.postalCode = try container.decode(Nullable<String>.self, forKey: .postalCode)
        self.state = try container.decode(Nullable<String>.self, forKey: .state)
        self.updatedAt = try container.decode(String.self, forKey: .updatedAt)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.city, forKey: .city)
        try container.encode(self.country, forKey: .country)
        try container.encode(self.createdAt, forKey: .createdAt)
        try container.encode(self.id, forKey: .id)
        try container.encode(self.line1, forKey: .line1)
        try container.encode(self.line2, forKey: .line2)
        try container.encode(self.name, forKey: .name)
        try container.encode(self.phone, forKey: .phone)
        try container.encode(self.postalCode, forKey: .postalCode)
        try container.encode(self.state, forKey: .state)
        try container.encode(self.updatedAt, forKey: .updatedAt)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case city
        case country
        case createdAt = "created_at"
        case id
        case line1
        case line2
        case name
        case phone
        case postalCode = "postal_code"
        case state
        case updatedAt = "updated_at"
    }
}
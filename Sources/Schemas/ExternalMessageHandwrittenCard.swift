import Foundation

public struct ExternalMessageHandwrittenCard: Codable, Hashable, Sendable {
    /// ID of the payment for the card, prefixed `pay_`.
    public let id: String
    /// When the card was mailed, as an ISO 8601 timestamp. `null` until then.
    public let mailedAt: Nullable<String>
    /// ID of the address the card is mailed to, prefixed `ma_`.
    public let mailingAddressId: String
    /// Status of the card. A `canceled` card is refunded and never mailed.
    public let status: ExternalMessageHandwrittenCardStatus
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        id: String,
        mailedAt: Nullable<String>,
        mailingAddressId: String,
        status: ExternalMessageHandwrittenCardStatus,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.id = id
        self.mailedAt = mailedAt
        self.mailingAddressId = mailingAddressId
        self.status = status
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.id = try container.decode(String.self, forKey: .id)
        self.mailedAt = try container.decode(Nullable<String>.self, forKey: .mailedAt)
        self.mailingAddressId = try container.decode(String.self, forKey: .mailingAddressId)
        self.status = try container.decode(ExternalMessageHandwrittenCardStatus.self, forKey: .status)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.id, forKey: .id)
        try container.encode(self.mailedAt, forKey: .mailedAt)
        try container.encode(self.mailingAddressId, forKey: .mailingAddressId)
        try container.encode(self.status, forKey: .status)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case id
        case mailedAt = "mailed_at"
        case mailingAddressId = "mailing_address_id"
        case status
    }
}
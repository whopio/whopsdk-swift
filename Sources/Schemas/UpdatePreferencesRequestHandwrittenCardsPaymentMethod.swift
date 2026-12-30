import Foundation

/// How the account pays for handwritten cards, replaced as a whole.
public struct UpdatePreferencesRequestHandwrittenCardsPaymentMethod: Codable, Hashable, Sendable {
    /// The signed-in user's saved card, from `GET /payment_methods`, prefixed `payt_`. Required for `card`. Leave it out for the account's balance.
    public let id: String?
    /// The funding source kind.
    public let type: UpdatePreferencesRequestHandwrittenCardsPaymentMethodType
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        id: String? = nil,
        type: UpdatePreferencesRequestHandwrittenCardsPaymentMethodType,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.id = id
        self.type = type
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.id = try container.decodeIfPresent(String.self, forKey: .id)
        self.type = try container.decode(UpdatePreferencesRequestHandwrittenCardsPaymentMethodType.self, forKey: .type)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.id, forKey: .id)
        try container.encode(self.type, forKey: .type)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case id
        case type
    }
}
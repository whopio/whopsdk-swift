import Foundation

/// The Basis Theory token that holds the card details.
public struct CreateSessionCardsResponseSession: Codable, Hashable, Sendable {
    /// When the session and the token expire, as an ISO 8601 timestamp.
    public let expiresAt: Date
    /// Whether the card has a PIN, so you can offer to set one without reading the token. It is `null` when the token holds no PIN, or when the card issuer could not say.
    public let hasPin: Nullable<Bool>
    /// Whether the token holds the PIN. Only the cardholder of the card gets the PIN.
    public let pinIncluded: Bool
    /// The ID of the Basis Theory token. Retrieve it with your session key in Basis Theory Elements. Its data holds `number`, `cvc`, and `pin`.
    public let tokenId: String
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        expiresAt: Date,
        hasPin: Nullable<Bool>,
        pinIncluded: Bool,
        tokenId: String,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.expiresAt = expiresAt
        self.hasPin = hasPin
        self.pinIncluded = pinIncluded
        self.tokenId = tokenId
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.expiresAt = try container.decode(Date.self, forKey: .expiresAt)
        self.hasPin = try container.decode(Nullable<Bool>.self, forKey: .hasPin)
        self.pinIncluded = try container.decode(Bool.self, forKey: .pinIncluded)
        self.tokenId = try container.decode(String.self, forKey: .tokenId)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.expiresAt, forKey: .expiresAt)
        try container.encode(self.hasPin, forKey: .hasPin)
        try container.encode(self.pinIncluded, forKey: .pinIncluded)
        try container.encode(self.tokenId, forKey: .tokenId)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case expiresAt = "expires_at"
        case hasPin = "has_pin"
        case pinIncluded = "pin_included"
        case tokenId = "token_id"
    }
}
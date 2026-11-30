import Foundation

/// The card to save. Present when `type` is `card`.
public struct CreateDirectRequestPaymentMethodCardType: Codable, Hashable, Sendable {
    /// The card's raw fields. Sent to the vault host and tokenized before it reaches Whop; Whop's servers never receive the number.
    public let details: CreateDirectRequestPaymentMethodCardDetailsType
    /// The network transaction id of the card's most recent customer-initiated transaction on another processor, when the caller brings a card it has charged before. Required for an `off_session` charge; on a setup it is kept with the saved card for its later charges. Up to 64 characters.
    public let networkTransactionId: Nullable<String>?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        details: CreateDirectRequestPaymentMethodCardDetailsType,
        networkTransactionId: Nullable<String>? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.details = details
        self.networkTransactionId = networkTransactionId
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.details = try container.decode(CreateDirectRequestPaymentMethodCardDetailsType.self, forKey: .details)
        self.networkTransactionId = try container.decodeNullableIfPresent(String.self, forKey: .networkTransactionId)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.details, forKey: .details)
        try container.encodeNullableIfPresent(self.networkTransactionId, forKey: .networkTransactionId)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case details
        case networkTransactionId = "network_transaction_id"
    }
}
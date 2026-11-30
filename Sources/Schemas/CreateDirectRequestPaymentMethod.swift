import Foundation

/// The payment method to charge, as the raw details the caller holds. Raw details are accepted only on the vault host, where Whop's vault tokenizes them in transit; the official SDKs route this operation there. Whop's own clients, which tokenize with the Basis Theory SDK, send the resulting token intent id to the regular host.
public struct CreateDirectRequestPaymentMethod: Codable, Hashable, Sendable {
    /// The card to charge. Present when `type` is `card`.
    public let card: CreateDirectRequestPaymentMethodCard?
    /// The kind of payment method; the member named after it carries the credential.
    public let type: CreateDirectRequestPaymentMethodType
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        card: CreateDirectRequestPaymentMethodCard? = nil,
        type: CreateDirectRequestPaymentMethodType,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.card = card
        self.type = type
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.card = try container.decodeIfPresent(CreateDirectRequestPaymentMethodCard.self, forKey: .card)
        self.type = try container.decode(CreateDirectRequestPaymentMethodType.self, forKey: .type)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.card, forKey: .card)
        try container.encode(self.type, forKey: .type)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case card
        case type
    }
}
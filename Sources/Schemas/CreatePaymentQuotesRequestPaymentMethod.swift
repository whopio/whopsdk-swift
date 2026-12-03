import Foundation

/// Prices the purchase as an in-person sale. Send `{ "type": "card_present" }` to quote what a `card_present` payment charges: tax is calculated at the account's business address, and `discount` and `line_items[].discount` are taken off before tax. A `card_present` payment then charges the quote with `quote_id`. An in-person quote takes no `address`, `shipping_address`, `tax_ids`, `ip_address`, `presentment_currency` or `presentment_country`.
public struct CreatePaymentQuotesRequestPaymentMethod: Codable, Hashable, Sendable {
    /// The kind of payment the quote prices.
    public let type: CreatePaymentQuotesRequestPaymentMethodType
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        type: CreatePaymentQuotesRequestPaymentMethodType,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.type = type
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.type = try container.decode(CreatePaymentQuotesRequestPaymentMethodType.self, forKey: .type)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.type, forKey: .type)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case type
    }
}
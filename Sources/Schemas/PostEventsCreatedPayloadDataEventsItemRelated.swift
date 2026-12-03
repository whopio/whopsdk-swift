import Foundation

/// Records the event relates to. Left out when the event has none.
public struct PostEventsCreatedPayloadDataEventsItemRelated: Codable, Hashable, Sendable {
    /// On `checkout_started`, the cart: one entry per item, shaped like a payment's line items. Amounts are before tax and fees.
    public let lineItems: [ReceiptLineItem]?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        lineItems: [ReceiptLineItem]? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.lineItems = lineItems
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.lineItems = try container.decodeIfPresent([ReceiptLineItem].self, forKey: .lineItems)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.lineItems, forKey: .lineItems)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case lineItems = "line_items"
    }
}
import Foundation

public struct CreateQuoteShipmentsRequestLineItemsItem: Codable, Hashable, Sendable {
    /// The payment line item to ship, prefixed `li_`.
    public let lineItemId: String
    /// How many units of the line to ship. Defaults to the line's units that are not yet in a shipment or refunded.
    public let quantity: Nullable<Double>?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        lineItemId: String,
        quantity: Nullable<Double>? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.lineItemId = lineItemId
        self.quantity = quantity
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.lineItemId = try container.decode(String.self, forKey: .lineItemId)
        self.quantity = try container.decodeNullableIfPresent(Double.self, forKey: .quantity)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.lineItemId, forKey: .lineItemId)
        try container.encodeNullableIfPresent(self.quantity, forKey: .quantity)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case lineItemId = "line_item_id"
        case quantity
    }
}
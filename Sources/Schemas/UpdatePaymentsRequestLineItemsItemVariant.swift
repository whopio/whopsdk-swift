import Foundation

/// A line to add. Each product holds one added line, so a new line for the same product replaces it.
public struct UpdatePaymentsRequestLineItemsItemVariant: Codable, Hashable, Sendable {
    /// Price in the payment's currency, up to two decimal places. `0` removes the product's added line.
    public let initialPrice: Double
    /// Product for the line, matched by `external_identifier`. Created hidden if it doesn't exist. An existing product must be hidden.
    public let product: UpdatePaymentsRequestLineItemsItemVariantProduct
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        initialPrice: Double,
        product: UpdatePaymentsRequestLineItemsItemVariantProduct,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.initialPrice = initialPrice
        self.product = product
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.initialPrice = try container.decode(Double.self, forKey: .initialPrice)
        self.product = try container.decode(UpdatePaymentsRequestLineItemsItemVariantProduct.self, forKey: .product)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.initialPrice, forKey: .initialPrice)
        try container.encode(self.product, forKey: .product)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case initialPrice = "initial_price"
        case product
    }
}
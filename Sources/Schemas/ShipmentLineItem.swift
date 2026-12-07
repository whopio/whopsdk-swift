import Foundation

public struct ShipmentLineItem: Codable, Hashable, Sendable {
    /// Shipment line item ID, prefixed `li_`.
    public let id: String
    /// The item's name as shown at checkout.
    public let label: Nullable<String>
    /// The product the variant belongs to, prefixed `prod_`. Null for a variant with no product.
    public let productId: Nullable<String>
    /// The product's current title, or `null` when the item has no product.
    public let productTitle: Nullable<String>
    /// How many units of the line this parcel carries.
    public let quantity: Double
    /// The variant this parcel carries, prefixed `plan_`. It names the line of the shipment's payment that this parcel fulfills. Null when the variant has since been deleted.
    public let variantId: Nullable<String>
    /// The variant's current title, or `null` when the variant has been deleted or has no title.
    public let variantTitle: Nullable<String>
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        id: String,
        label: Nullable<String>,
        productId: Nullable<String>,
        productTitle: Nullable<String>,
        quantity: Double,
        variantId: Nullable<String>,
        variantTitle: Nullable<String>,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.id = id
        self.label = label
        self.productId = productId
        self.productTitle = productTitle
        self.quantity = quantity
        self.variantId = variantId
        self.variantTitle = variantTitle
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.id = try container.decode(String.self, forKey: .id)
        self.label = try container.decode(Nullable<String>.self, forKey: .label)
        self.productId = try container.decode(Nullable<String>.self, forKey: .productId)
        self.productTitle = try container.decode(Nullable<String>.self, forKey: .productTitle)
        self.quantity = try container.decode(Double.self, forKey: .quantity)
        self.variantId = try container.decode(Nullable<String>.self, forKey: .variantId)
        self.variantTitle = try container.decode(Nullable<String>.self, forKey: .variantTitle)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.id, forKey: .id)
        try container.encode(self.label, forKey: .label)
        try container.encode(self.productId, forKey: .productId)
        try container.encode(self.productTitle, forKey: .productTitle)
        try container.encode(self.quantity, forKey: .quantity)
        try container.encode(self.variantId, forKey: .variantId)
        try container.encode(self.variantTitle, forKey: .variantTitle)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case id
        case label
        case productId = "product_id"
        case productTitle = "product_title"
        case quantity
        case variantId = "variant_id"
        case variantTitle = "variant_title"
    }
}
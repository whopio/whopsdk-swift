import Foundation

public struct ReceiptLineItem: Codable, Hashable, Sendable {
    /// The amount taken off this item's `subtotal` by discounts and the promo code, before tax. Returns `null` when no discount was recorded for the item.
    public let discountAmount: Nullable<Money>
    /// Line item ID, prefixed `li_`. `null` on an older payment whose line is read from the payment's variant. A line item whose `id` is `null` can't be shipped.
    public let id: Nullable<String>
    /// The item's name as shown at checkout (the product title, else the variant title).
    public let label: Nullable<String>
    /// The product the variant belongs to, prefixed `prod_`. When the line item's `id` is `null`, this falls back to the variant's product, so it can be set where the parent's own `product_id` is null. Null for a variant with no product.
    public let productId: Nullable<String>
    /// The product's current title, or `null` when the item has no product.
    public let productTitle: Nullable<String>
    /// How many units were bought.
    public let quantity: Double
    /// How many units of this item were paid back by this payment's pending or succeeded refunds. A refund of an amount, not of items, adds nothing.
    public let refundedQuantity: Double
    /// How many units of this item are left to ship: the units that no shipment carries and no refund paid back. A shipment counts as soon as it has tracking, before the carrier reports on it. This is the default `quantity` when you create a shipment. 0 when the line item's `id` is `null`.
    public let shippableQuantity: Double
    /// How many units of this item have shipped. Only units on shipments that the carrier has reported on count.
    public let shippedQuantity: Double
    /// The variant's stock keeping unit, such as `TSHIRT-LARGE-BLUE`. The seller sets it as free text. An account with billing-reason SKU suffixes gets a suffix that tells why the charge happened. `-S` is a first subscription charge, `-R` is a renewal, and `-C` is a one-time purchase. `-U` means the payment's own metadata has `upsell: true`, and `-F` means nothing was charged. Other billing reasons get the bare SKU. `null` when the variant has no SKU or was deleted.
    public let sku: Nullable<String>
    /// The recorded amount for this item's full quantity, before discounts, tax, and fees, in its purchase currency. Returns `null` when no item amount was recorded.
    public let subtotal: Nullable<Money>
    /// The variant bought, prefixed `plan_`. Null when the variant has since been deleted.
    public let variantId: Nullable<String>
    /// The variant's current title, or `null` when the variant has been deleted or has no title.
    public let variantTitle: Nullable<String>
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        discountAmount: Nullable<Money>,
        id: Nullable<String>,
        label: Nullable<String>,
        productId: Nullable<String>,
        productTitle: Nullable<String>,
        quantity: Double,
        refundedQuantity: Double,
        shippableQuantity: Double,
        shippedQuantity: Double,
        sku: Nullable<String>,
        subtotal: Nullable<Money>,
        variantId: Nullable<String>,
        variantTitle: Nullable<String>,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.discountAmount = discountAmount
        self.id = id
        self.label = label
        self.productId = productId
        self.productTitle = productTitle
        self.quantity = quantity
        self.refundedQuantity = refundedQuantity
        self.shippableQuantity = shippableQuantity
        self.shippedQuantity = shippedQuantity
        self.sku = sku
        self.subtotal = subtotal
        self.variantId = variantId
        self.variantTitle = variantTitle
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.discountAmount = try container.decode(Nullable<Money>.self, forKey: .discountAmount)
        self.id = try container.decode(Nullable<String>.self, forKey: .id)
        self.label = try container.decode(Nullable<String>.self, forKey: .label)
        self.productId = try container.decode(Nullable<String>.self, forKey: .productId)
        self.productTitle = try container.decode(Nullable<String>.self, forKey: .productTitle)
        self.quantity = try container.decode(Double.self, forKey: .quantity)
        self.refundedQuantity = try container.decode(Double.self, forKey: .refundedQuantity)
        self.shippableQuantity = try container.decode(Double.self, forKey: .shippableQuantity)
        self.shippedQuantity = try container.decode(Double.self, forKey: .shippedQuantity)
        self.sku = try container.decode(Nullable<String>.self, forKey: .sku)
        self.subtotal = try container.decode(Nullable<Money>.self, forKey: .subtotal)
        self.variantId = try container.decode(Nullable<String>.self, forKey: .variantId)
        self.variantTitle = try container.decode(Nullable<String>.self, forKey: .variantTitle)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.discountAmount, forKey: .discountAmount)
        try container.encode(self.id, forKey: .id)
        try container.encode(self.label, forKey: .label)
        try container.encode(self.productId, forKey: .productId)
        try container.encode(self.productTitle, forKey: .productTitle)
        try container.encode(self.quantity, forKey: .quantity)
        try container.encode(self.refundedQuantity, forKey: .refundedQuantity)
        try container.encode(self.shippableQuantity, forKey: .shippableQuantity)
        try container.encode(self.shippedQuantity, forKey: .shippedQuantity)
        try container.encode(self.sku, forKey: .sku)
        try container.encode(self.subtotal, forKey: .subtotal)
        try container.encode(self.variantId, forKey: .variantId)
        try container.encode(self.variantTitle, forKey: .variantTitle)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case discountAmount = "discount_amount"
        case id
        case label
        case productId = "product_id"
        case productTitle = "product_title"
        case quantity
        case refundedQuantity = "refunded_quantity"
        case shippableQuantity = "shippable_quantity"
        case shippedQuantity = "shipped_quantity"
        case sku
        case subtotal
        case variantId = "variant_id"
        case variantTitle = "variant_title"
    }
}
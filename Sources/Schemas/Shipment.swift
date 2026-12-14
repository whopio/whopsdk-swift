import Foundation

public struct Shipment: Codable, Hashable, Sendable {
    /// The account that owns this shipment, prefixed `biz_`.
    public let accountId: String
    public let checkpoints: [ShipmentCheckpoint]
    /// The datetime the shipment was created (ISO 8601).
    public let createdAt: String
    /// Shipment ID, prefixed `ship_`.
    public let id: String
    /// The shipment's label with its tracking number, carrier and tracking URL, whether it was bought through Whop or added with a tracking number. `null` for a shipment with no label.
    public let label: Nullable<ShipmentLabel>
    public let lineItems: [ShipmentLineItem]
    /// The membership of the order this parcel ships, prefixed `mem_`. `null` when the payment has no membership.
    public let membershipId: Nullable<String>
    /// The parcel the shipment was packed in. `null` for a shipment with no Whop label.
    public let parcel: Nullable<ShipmentLabelParcel>
    public let paymentIds: [String]
    /// The product bought with the payment this shipment fulfills. `null` when the payment has no product.
    public let product: Nullable<ShipmentProduct>
    /// The current delivery status of this shipment.
    public let status: ShipmentStatus
    /// The datetime the shipment was last updated (ISO 8601).
    public let updatedAt: String
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        accountId: String,
        checkpoints: [ShipmentCheckpoint],
        createdAt: String,
        id: String,
        label: Nullable<ShipmentLabel>,
        lineItems: [ShipmentLineItem],
        membershipId: Nullable<String>,
        parcel: Nullable<ShipmentLabelParcel>,
        paymentIds: [String],
        product: Nullable<ShipmentProduct>,
        status: ShipmentStatus,
        updatedAt: String,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.accountId = accountId
        self.checkpoints = checkpoints
        self.createdAt = createdAt
        self.id = id
        self.label = label
        self.lineItems = lineItems
        self.membershipId = membershipId
        self.parcel = parcel
        self.paymentIds = paymentIds
        self.product = product
        self.status = status
        self.updatedAt = updatedAt
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.accountId = try container.decode(String.self, forKey: .accountId)
        self.checkpoints = try container.decode([ShipmentCheckpoint].self, forKey: .checkpoints)
        self.createdAt = try container.decode(String.self, forKey: .createdAt)
        self.id = try container.decode(String.self, forKey: .id)
        self.label = try container.decode(Nullable<ShipmentLabel>.self, forKey: .label)
        self.lineItems = try container.decode([ShipmentLineItem].self, forKey: .lineItems)
        self.membershipId = try container.decode(Nullable<String>.self, forKey: .membershipId)
        self.parcel = try container.decode(Nullable<ShipmentLabelParcel>.self, forKey: .parcel)
        self.paymentIds = try container.decode([String].self, forKey: .paymentIds)
        self.product = try container.decode(Nullable<ShipmentProduct>.self, forKey: .product)
        self.status = try container.decode(ShipmentStatus.self, forKey: .status)
        self.updatedAt = try container.decode(String.self, forKey: .updatedAt)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.accountId, forKey: .accountId)
        try container.encode(self.checkpoints, forKey: .checkpoints)
        try container.encode(self.createdAt, forKey: .createdAt)
        try container.encode(self.id, forKey: .id)
        try container.encode(self.label, forKey: .label)
        try container.encode(self.lineItems, forKey: .lineItems)
        try container.encode(self.membershipId, forKey: .membershipId)
        try container.encode(self.parcel, forKey: .parcel)
        try container.encode(self.paymentIds, forKey: .paymentIds)
        try container.encode(self.product, forKey: .product)
        try container.encode(self.status, forKey: .status)
        try container.encode(self.updatedAt, forKey: .updatedAt)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case accountId = "account_id"
        case checkpoints
        case createdAt = "created_at"
        case id
        case label
        case lineItems = "line_items"
        case membershipId = "membership_id"
        case parcel
        case paymentIds = "payment_ids"
        case product
        case status
        case updatedAt = "updated_at"
    }
}
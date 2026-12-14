import Foundation

public struct ShipmentLabel: Codable, Hashable, Sendable {
    /// Price of the label, including postage and the label fee. `null` for external labels and buyers.
    public let amount: Nullable<Money>
    /// Carrier for the selected rate or external tracking number. `null` until a tracking update identifies the external carrier.
    public let carrier: Nullable<String>
    /// Checkout configuration ID, prefixed `ch_`. Pass it as `checkout_configuration` to create a checkout session. `null` unless the label awaits payment and you have `shipment:create`.
    public let checkoutConfigurationId: Nullable<String>
    /// The file format of the label at `label_url`. `null` for an external label and until purchased.
    public let labelFormat: Nullable<ShipmentLabelLabelFormat>
    /// A URL to download the 4x6 label. `null` for an external label and until purchased.
    public let labelUrl: Nullable<String>
    /// Payment ID for the label, prefixed `pay_`. `null` before payment, for external labels and for buyers.
    public let paymentId: Nullable<String>
    /// The datetime the label was purchased (ISO 8601). `null` for an external label and until purchased.
    public let purchasedAt: Nullable<String>
    /// Whop Shipping account ID for the payment element, prefixed `biz_`. `null` unless the label awaits payment and you have `shipment:create`.
    public let sellerAccountId: Nullable<String>
    /// Carrier service for the selected rate. `null` for external labels and buyers.
    public let service: Nullable<String>
    /// The address the parcel ships from. `null` for an external label.
    public let shipFrom: Nullable<ShipmentLabelAddress>
    /// `whop` for a label bought through Whop, `external` for a tracking number added directly.
    public let source: ShipmentLabelSource
    /// `awaiting_payment` until you pay for the label. `purchasing` while Whop buys the label. `purchased` once the label exists, and always for an external label. `voiding` while Whop waits for the carrier to refund a void. `voided` after a refund.
    public let status: ShipmentLabelStatus
    /// The carrier-assigned tracking number used to look up shipment progress. `null` while a label is still being purchased.
    public let trackingNumber: Nullable<String>
    /// A customer-facing URL to track this shipment's progress. `null` while a label is still being purchased.
    public let trackingUrl: Nullable<String>
    /// Variant ID for the selected price, prefixed `plan_`. Use it to render the payment element. `null` unless the label awaits payment and you have `shipment:create`.
    public let variantId: Nullable<String>
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        amount: Nullable<Money>,
        carrier: Nullable<String>,
        checkoutConfigurationId: Nullable<String>,
        labelFormat: Nullable<ShipmentLabelLabelFormat>,
        labelUrl: Nullable<String>,
        paymentId: Nullable<String>,
        purchasedAt: Nullable<String>,
        sellerAccountId: Nullable<String>,
        service: Nullable<String>,
        shipFrom: Nullable<ShipmentLabelAddress>,
        source: ShipmentLabelSource,
        status: ShipmentLabelStatus,
        trackingNumber: Nullable<String>,
        trackingUrl: Nullable<String>,
        variantId: Nullable<String>,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.amount = amount
        self.carrier = carrier
        self.checkoutConfigurationId = checkoutConfigurationId
        self.labelFormat = labelFormat
        self.labelUrl = labelUrl
        self.paymentId = paymentId
        self.purchasedAt = purchasedAt
        self.sellerAccountId = sellerAccountId
        self.service = service
        self.shipFrom = shipFrom
        self.source = source
        self.status = status
        self.trackingNumber = trackingNumber
        self.trackingUrl = trackingUrl
        self.variantId = variantId
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.amount = try container.decode(Nullable<Money>.self, forKey: .amount)
        self.carrier = try container.decode(Nullable<String>.self, forKey: .carrier)
        self.checkoutConfigurationId = try container.decode(Nullable<String>.self, forKey: .checkoutConfigurationId)
        self.labelFormat = try container.decode(Nullable<ShipmentLabelLabelFormat>.self, forKey: .labelFormat)
        self.labelUrl = try container.decode(Nullable<String>.self, forKey: .labelUrl)
        self.paymentId = try container.decode(Nullable<String>.self, forKey: .paymentId)
        self.purchasedAt = try container.decode(Nullable<String>.self, forKey: .purchasedAt)
        self.sellerAccountId = try container.decode(Nullable<String>.self, forKey: .sellerAccountId)
        self.service = try container.decode(Nullable<String>.self, forKey: .service)
        self.shipFrom = try container.decode(Nullable<ShipmentLabelAddress>.self, forKey: .shipFrom)
        self.source = try container.decode(ShipmentLabelSource.self, forKey: .source)
        self.status = try container.decode(ShipmentLabelStatus.self, forKey: .status)
        self.trackingNumber = try container.decode(Nullable<String>.self, forKey: .trackingNumber)
        self.trackingUrl = try container.decode(Nullable<String>.self, forKey: .trackingUrl)
        self.variantId = try container.decode(Nullable<String>.self, forKey: .variantId)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.amount, forKey: .amount)
        try container.encode(self.carrier, forKey: .carrier)
        try container.encode(self.checkoutConfigurationId, forKey: .checkoutConfigurationId)
        try container.encode(self.labelFormat, forKey: .labelFormat)
        try container.encode(self.labelUrl, forKey: .labelUrl)
        try container.encode(self.paymentId, forKey: .paymentId)
        try container.encode(self.purchasedAt, forKey: .purchasedAt)
        try container.encode(self.sellerAccountId, forKey: .sellerAccountId)
        try container.encode(self.service, forKey: .service)
        try container.encode(self.shipFrom, forKey: .shipFrom)
        try container.encode(self.source, forKey: .source)
        try container.encode(self.status, forKey: .status)
        try container.encode(self.trackingNumber, forKey: .trackingNumber)
        try container.encode(self.trackingUrl, forKey: .trackingUrl)
        try container.encode(self.variantId, forKey: .variantId)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case amount
        case carrier
        case checkoutConfigurationId = "checkout_configuration_id"
        case labelFormat = "label_format"
        case labelUrl = "label_url"
        case paymentId = "payment_id"
        case purchasedAt = "purchased_at"
        case sellerAccountId = "seller_account_id"
        case service
        case shipFrom = "ship_from"
        case source
        case status
        case trackingNumber = "tracking_number"
        case trackingUrl = "tracking_url"
        case variantId = "variant_id"
    }
}
import Foundation

extension Requests {
    public struct CreateQuoteShipmentsRequest: Codable, Hashable, Sendable {
        /// The account that owns the payments, prefixed `biz_`.
        public let accountId: String?
        /// The payment lines the parcel carries. Their shipping address is where the parcel goes.
        public let lineItems: [CreateQuoteShipmentsRequestLineItemsItem]?
        public let parcel: CreateQuoteShipmentsRequestParcel
        public let shipFrom: CreateQuoteShipmentsRequestShipFrom
        /// Existing shipment ID, prefixed `ship_`. Omit `line_items` for an existing shipment.
        public let shipmentId: String?
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            accountId: String? = nil,
            lineItems: [CreateQuoteShipmentsRequestLineItemsItem]? = nil,
            parcel: CreateQuoteShipmentsRequestParcel,
            shipFrom: CreateQuoteShipmentsRequestShipFrom,
            shipmentId: String? = nil,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.accountId = accountId
            self.lineItems = lineItems
            self.parcel = parcel
            self.shipFrom = shipFrom
            self.shipmentId = shipmentId
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.accountId = try container.decodeIfPresent(String.self, forKey: .accountId)
            self.lineItems = try container.decodeIfPresent([CreateQuoteShipmentsRequestLineItemsItem].self, forKey: .lineItems)
            self.parcel = try container.decode(CreateQuoteShipmentsRequestParcel.self, forKey: .parcel)
            self.shipFrom = try container.decode(CreateQuoteShipmentsRequestShipFrom.self, forKey: .shipFrom)
            self.shipmentId = try container.decodeIfPresent(String.self, forKey: .shipmentId)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encodeIfPresent(self.accountId, forKey: .accountId)
            try container.encodeIfPresent(self.lineItems, forKey: .lineItems)
            try container.encode(self.parcel, forKey: .parcel)
            try container.encode(self.shipFrom, forKey: .shipFrom)
            try container.encodeIfPresent(self.shipmentId, forKey: .shipmentId)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case accountId = "account_id"
            case lineItems = "line_items"
            case parcel
            case shipFrom = "ship_from"
            case shipmentId = "shipment_id"
        }
    }
}
import Foundation

extension Requests {
    public struct UpdateShipmentsRequest: Codable, Hashable, Sendable {
        /// The lines this box carries, replaced as a whole. Each line must be on a paid payment of the shipment's order.
        public let lineItems: [UpdateShipmentsRequestLineItemsItem]?
        /// The new carrier-assigned tracking number.
        public let trackingNumber: String?
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            lineItems: [UpdateShipmentsRequestLineItemsItem]? = nil,
            trackingNumber: String? = nil,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.lineItems = lineItems
            self.trackingNumber = trackingNumber
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.lineItems = try container.decodeIfPresent([UpdateShipmentsRequestLineItemsItem].self, forKey: .lineItems)
            self.trackingNumber = try container.decodeIfPresent(String.self, forKey: .trackingNumber)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encodeIfPresent(self.lineItems, forKey: .lineItems)
            try container.encodeIfPresent(self.trackingNumber, forKey: .trackingNumber)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case lineItems = "line_items"
            case trackingNumber = "tracking_number"
        }
    }
}
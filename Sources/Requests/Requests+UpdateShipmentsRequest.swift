import Foundation

extension Requests {
    public struct UpdateShipmentsRequest: Codable, Hashable, Sendable {
        /// Pass exactly one of `tracking_number` or `rate_id`.
        public let label: UpdateShipmentsRequestLabel?
        /// The lines this box carries, replaced as a whole. Each line must be on a paid payment of the shipment's order.
        public let lineItems: [UpdateShipmentsRequestLineItemsItem]?
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            label: UpdateShipmentsRequestLabel? = nil,
            lineItems: [UpdateShipmentsRequestLineItemsItem]? = nil,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.label = label
            self.lineItems = lineItems
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.label = try container.decodeIfPresent(UpdateShipmentsRequestLabel.self, forKey: .label)
            self.lineItems = try container.decodeIfPresent([UpdateShipmentsRequestLineItemsItem].self, forKey: .lineItems)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encodeIfPresent(self.label, forKey: .label)
            try container.encodeIfPresent(self.lineItems, forKey: .lineItems)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case label
            case lineItems = "line_items"
        }
    }
}
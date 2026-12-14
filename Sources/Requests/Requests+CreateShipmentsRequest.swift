import Foundation

extension Requests {
    public struct CreateShipmentsRequest: Codable, Hashable, Sendable {
        /// The unique identifier of the account, prefixed `biz_`.
        public let accountId: String?
        /// Pass exactly one of `tracking_number` or `rate_id`.
        public let label: CreateShipmentsRequestLabel
        /// The payment lines this box carries. The payments come from these lines.
        public let lineItems: [CreateShipmentsRequestLineItemsItem]
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            accountId: String? = nil,
            label: CreateShipmentsRequestLabel,
            lineItems: [CreateShipmentsRequestLineItemsItem],
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.accountId = accountId
            self.label = label
            self.lineItems = lineItems
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.accountId = try container.decodeIfPresent(String.self, forKey: .accountId)
            self.label = try container.decode(CreateShipmentsRequestLabel.self, forKey: .label)
            self.lineItems = try container.decode([CreateShipmentsRequestLineItemsItem].self, forKey: .lineItems)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encodeIfPresent(self.accountId, forKey: .accountId)
            try container.encode(self.label, forKey: .label)
            try container.encode(self.lineItems, forKey: .lineItems)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case accountId = "account_id"
            case label
            case lineItems = "line_items"
        }
    }
}
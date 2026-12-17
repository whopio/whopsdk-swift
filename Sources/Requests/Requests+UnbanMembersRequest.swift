import Foundation

extension Requests {
    public struct UnbanMembersRequest: Codable, Hashable, Sendable {
        /// Remove only the ban from this product, prefixed `prod_`. Leave it out to remove every ban the member has on the account.
        public let productId: String?
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            productId: String? = nil,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.productId = productId
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.productId = try container.decodeIfPresent(String.self, forKey: .productId)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encodeIfPresent(self.productId, forKey: .productId)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case productId = "product_id"
        }
    }
}
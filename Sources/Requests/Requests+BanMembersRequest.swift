import Foundation

extension Requests {
    public struct BanMembersRequest: Codable, Hashable, Sendable {
        /// A note about the ban, in your own words.
        public let customReason: String?
        /// Whether to delete the member's posts on the account.
        public let deletePosts: Bool?
        /// Ban the member from this product only, prefixed `prod_`. The member keeps their other memberships. Leave it out to ban the member from the whole account.
        public let productId: String?
        /// Why the member is banned.
        public let reason: BanMembersRequestReason?
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            customReason: String? = nil,
            deletePosts: Bool? = nil,
            productId: String? = nil,
            reason: BanMembersRequestReason? = nil,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.customReason = customReason
            self.deletePosts = deletePosts
            self.productId = productId
            self.reason = reason
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.customReason = try container.decodeIfPresent(String.self, forKey: .customReason)
            self.deletePosts = try container.decodeIfPresent(Bool.self, forKey: .deletePosts)
            self.productId = try container.decodeIfPresent(String.self, forKey: .productId)
            self.reason = try container.decodeIfPresent(BanMembersRequestReason.self, forKey: .reason)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encodeIfPresent(self.customReason, forKey: .customReason)
            try container.encodeIfPresent(self.deletePosts, forKey: .deletePosts)
            try container.encodeIfPresent(self.productId, forKey: .productId)
            try container.encodeIfPresent(self.reason, forKey: .reason)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case customReason = "custom_reason"
            case deletePosts = "delete_posts"
            case productId = "product_id"
            case reason
        }
    }
}
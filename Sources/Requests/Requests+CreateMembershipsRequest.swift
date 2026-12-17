import Foundation

extension Requests {
    public struct CreateMembershipsRequest: Codable, Hashable, Sendable {
        /// The ID of the user to add, prefixed `user_`. The user must already be a member of the variant's account.
        public let userId: String
        /// The ID of the free variant to grant, prefixed `plan_`. Its initial and renewal prices must both be zero.
        public let variantId: String
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            userId: String,
            variantId: String,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.userId = userId
            self.variantId = variantId
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.userId = try container.decode(String.self, forKey: .userId)
            self.variantId = try container.decode(String.self, forKey: .variantId)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encode(self.userId, forKey: .userId)
            try container.encode(self.variantId, forKey: .variantId)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case userId = "user_id"
            case variantId = "variant_id"
        }
    }
}
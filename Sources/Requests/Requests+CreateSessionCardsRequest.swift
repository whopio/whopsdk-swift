import Foundation

extension Requests {
    public struct CreateSessionCardsRequest: Codable, Hashable, Sendable {
        /// The owning account ID: a biz_ identifier for a business, or a user_ identifier for a personal account. Provide this or user_id.
        public let accountId: String?
        /// The nonce of a Basis Theory session that your Elements client created.
        public let nonce: String
        /// The owning user ID (a user_ identifier). Provide this or account_id.
        public let userId: String?
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            accountId: String? = nil,
            nonce: String,
            userId: String? = nil,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.accountId = accountId
            self.nonce = nonce
            self.userId = userId
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.accountId = try container.decodeIfPresent(String.self, forKey: .accountId)
            self.nonce = try container.decode(String.self, forKey: .nonce)
            self.userId = try container.decodeIfPresent(String.self, forKey: .userId)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encodeIfPresent(self.accountId, forKey: .accountId)
            try container.encode(self.nonce, forKey: .nonce)
            try container.encodeIfPresent(self.userId, forKey: .userId)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case accountId = "account_id"
            case nonce
            case userId = "user_id"
        }
    }
}
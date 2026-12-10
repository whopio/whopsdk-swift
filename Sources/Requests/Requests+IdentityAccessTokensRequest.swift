import Foundation

extension Requests {
    public struct IdentityAccessTokensRequest: Codable, Hashable, Sendable {
        /// The service that verifies the token, as that service names itself. It becomes the `aud` claim. The service must reject a token with another audience. It must be a URL or a hostname, such as `https://database.example.com` or `sts.amazonaws.com`.
        public let audience: String
        /// The permissions that the token lists in its `permissions` claim, such as `stats:read`. Your credential must hold each one on `resource_id`. Send it together with `resource_id`.
        public let permissions: [String]?
        /// The resource that the token names in its `resource_id` claim: an account (`biz_`), product (`prod_`), experience (`exp_`), or app (`app_`). Send it together with `permissions`.
        public let resourceId: String?
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            audience: String,
            permissions: [String]? = nil,
            resourceId: String? = nil,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.audience = audience
            self.permissions = permissions
            self.resourceId = resourceId
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.audience = try container.decode(String.self, forKey: .audience)
            self.permissions = try container.decodeIfPresent([String].self, forKey: .permissions)
            self.resourceId = try container.decodeIfPresent(String.self, forKey: .resourceId)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encode(self.audience, forKey: .audience)
            try container.encodeIfPresent(self.permissions, forKey: .permissions)
            try container.encodeIfPresent(self.resourceId, forKey: .resourceId)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case audience
            case permissions
            case resourceId = "resource_id"
        }
    }
}
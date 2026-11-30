import Foundation

extension Requests {
    public struct IdentityAccessTokensRequest: Codable, Hashable, Sendable {
        /// The service that verifies the token, as that service names itself. It becomes the `aud` claim. The service must reject a token with another audience. It must be a URL or a hostname, such as `https://database.example.com` or `sts.amazonaws.com`.
        public let audience: String
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            audience: String,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.audience = audience
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.audience = try container.decode(String.self, forKey: .audience)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encode(self.audience, forKey: .audience)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case audience
        }
    }
}
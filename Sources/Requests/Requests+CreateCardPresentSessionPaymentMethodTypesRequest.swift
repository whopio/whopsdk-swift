import Foundation

extension Requests {
    public struct CreateCardPresentSessionPaymentMethodTypesRequest: Codable, Hashable, Sendable {
        /// The account (`biz_`) the device collects for. The caller must hold `payment:charge` on it.
        public let accountId: String
        /// The platform the reader runs on. Tap to Pay is offered in different countries on each platform, so Whop checks the account against the named one.
        public let platform: CreateCardPresentSessionPaymentMethodTypesRequestPlatform
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            accountId: String,
            platform: CreateCardPresentSessionPaymentMethodTypesRequestPlatform,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.accountId = accountId
            self.platform = platform
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.accountId = try container.decode(String.self, forKey: .accountId)
            self.platform = try container.decode(CreateCardPresentSessionPaymentMethodTypesRequestPlatform.self, forKey: .platform)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encode(self.accountId, forKey: .accountId)
            try container.encode(self.platform, forKey: .platform)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case accountId = "account_id"
            case platform
        }
    }
}
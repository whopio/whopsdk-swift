import Foundation

extension Requests {
    public struct RequestCardPresentOnboardingPaymentMethodTypesRequest: Codable, Hashable, Sendable {
        /// The account (`biz_`) to onboard. Defaults to the caller's own account.
        public let accountId: String?
        /// The Tap to Pay platform to answer for.
        public let platform: RequestCardPresentOnboardingPaymentMethodTypesRequestPlatform
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            accountId: String? = nil,
            platform: RequestCardPresentOnboardingPaymentMethodTypesRequestPlatform,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.accountId = accountId
            self.platform = platform
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.accountId = try container.decodeIfPresent(String.self, forKey: .accountId)
            self.platform = try container.decode(RequestCardPresentOnboardingPaymentMethodTypesRequestPlatform.self, forKey: .platform)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encodeIfPresent(self.accountId, forKey: .accountId)
            try container.encode(self.platform, forKey: .platform)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case accountId = "account_id"
            case platform
        }
    }
}
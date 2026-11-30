import Foundation

extension Requests {
    public struct CreateSuspensionAppealsRequest: Codable, Hashable, Sendable {
        /// Direct subaccount ID, prefixed biz_. Required for platform API keys. Whop sessions may omit it for a personal appeal.
        public let accountId: Nullable<String>?
        public let suspensionAppealSubmission: CreateSuspensionAppealsRequestSuspensionAppealSubmission
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            accountId: Nullable<String>? = nil,
            suspensionAppealSubmission: CreateSuspensionAppealsRequestSuspensionAppealSubmission,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.accountId = accountId
            self.suspensionAppealSubmission = suspensionAppealSubmission
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.accountId = try container.decodeNullableIfPresent(String.self, forKey: .accountId)
            self.suspensionAppealSubmission = try container.decode(CreateSuspensionAppealsRequestSuspensionAppealSubmission.self, forKey: .suspensionAppealSubmission)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encodeNullableIfPresent(self.accountId, forKey: .accountId)
            try container.encode(self.suspensionAppealSubmission, forKey: .suspensionAppealSubmission)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case accountId = "account_id"
            case suspensionAppealSubmission = "suspension_appeal_submission"
        }
    }
}
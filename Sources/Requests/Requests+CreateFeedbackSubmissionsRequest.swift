import Foundation

extension Requests {
    public struct CreateFeedbackSubmissionsRequest: Codable, Hashable, Sendable {
        /// The ID of the account the feedback is about (biz_...), if any. Recorded as context only; it does not require or grant access to that account.
        public let accountId: String?
        /// The version of the Whop app the feedback was sent from. Whop's iOS and Android apps set this field. Other sources cannot send it.
        public let appVersion: String?
        /// The problem or question in plain text, with enough context to act on. Leave out credentials, personal data, and payment details.
        public let content: String
        /// The model of the device the Whop app runs on. Whop's iOS and Android apps set this field. Other sources cannot send it.
        public let device: String?
        /// The version of the operating system the Whop app runs on. Whop's iOS and Android apps set this field. Other sources cannot send it.
        public let osVersion: String?
        /// What kind of submission this is. Use api_report_feedback for an issue or api_ask_question for an unanswered question. The other values are reserved for Whop's own clients. These are the hosted MCP server, the Whop CLI, Whop AI chat, and the Whop iOS and Android apps.
        public let source: CreateFeedbackSubmissionsRequestSource
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            accountId: String? = nil,
            appVersion: String? = nil,
            content: String,
            device: String? = nil,
            osVersion: String? = nil,
            source: CreateFeedbackSubmissionsRequestSource,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.accountId = accountId
            self.appVersion = appVersion
            self.content = content
            self.device = device
            self.osVersion = osVersion
            self.source = source
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.accountId = try container.decodeIfPresent(String.self, forKey: .accountId)
            self.appVersion = try container.decodeIfPresent(String.self, forKey: .appVersion)
            self.content = try container.decode(String.self, forKey: .content)
            self.device = try container.decodeIfPresent(String.self, forKey: .device)
            self.osVersion = try container.decodeIfPresent(String.self, forKey: .osVersion)
            self.source = try container.decode(CreateFeedbackSubmissionsRequestSource.self, forKey: .source)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encodeIfPresent(self.accountId, forKey: .accountId)
            try container.encodeIfPresent(self.appVersion, forKey: .appVersion)
            try container.encode(self.content, forKey: .content)
            try container.encodeIfPresent(self.device, forKey: .device)
            try container.encodeIfPresent(self.osVersion, forKey: .osVersion)
            try container.encode(self.source, forKey: .source)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case accountId = "account_id"
            case appVersion = "app_version"
            case content
            case device
            case osVersion = "os_version"
            case source
        }
    }
}
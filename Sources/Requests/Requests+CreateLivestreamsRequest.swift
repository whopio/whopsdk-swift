import Foundation

extension Requests {
    public struct CreateLivestreamsRequest: Codable, Hashable, Sendable {
        /// ID of the livestreams experience to go live or schedule the livestream in, prefixed `exp_`.
        public let experienceId: String
        /// When `true`, members get a notification that the livestream is live. Defaults to `true`. Only for going live now, so you cannot send it with `scheduled_at`.
        public let notifyMembers: Bool?
        /// When the host plans to go live, as an ISO 8601 timestamp. Must be in the future and within one year. Leave it out to go live now.
        public let scheduledAt: Date?
        /// Title members see before and during the livestream.
        public let title: String
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            experienceId: String,
            notifyMembers: Bool? = nil,
            scheduledAt: Date? = nil,
            title: String,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.experienceId = experienceId
            self.notifyMembers = notifyMembers
            self.scheduledAt = scheduledAt
            self.title = title
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.experienceId = try container.decode(String.self, forKey: .experienceId)
            self.notifyMembers = try container.decodeIfPresent(Bool.self, forKey: .notifyMembers)
            self.scheduledAt = try container.decodeIfPresent(Date.self, forKey: .scheduledAt)
            self.title = try container.decode(String.self, forKey: .title)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encode(self.experienceId, forKey: .experienceId)
            try container.encodeIfPresent(self.notifyMembers, forKey: .notifyMembers)
            try container.encodeIfPresent(self.scheduledAt, forKey: .scheduledAt)
            try container.encode(self.title, forKey: .title)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case experienceId = "experience_id"
            case notifyMembers = "notify_members"
            case scheduledAt = "scheduled_at"
            case title
        }
    }
}
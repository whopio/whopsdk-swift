import Foundation

extension Requests {
    public struct UpdateLivestreamsRequest: Codable, Hashable, Sendable {
        /// Whether viewers can send live reactions, the emoji that float over the video. Co-hosts can change it too.
        public let liveReactionsEnabled: Bool?
        /// When the host plans to go live, as an ISO 8601 timestamp. Must be in the future and within one year. Only a livestream that has not started can change it.
        public let scheduledAt: Date?
        /// Title members see before and during the livestream.
        public let title: String?
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            liveReactionsEnabled: Bool? = nil,
            scheduledAt: Date? = nil,
            title: String? = nil,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.liveReactionsEnabled = liveReactionsEnabled
            self.scheduledAt = scheduledAt
            self.title = title
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.liveReactionsEnabled = try container.decodeIfPresent(Bool.self, forKey: .liveReactionsEnabled)
            self.scheduledAt = try container.decodeIfPresent(Date.self, forKey: .scheduledAt)
            self.title = try container.decodeIfPresent(String.self, forKey: .title)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encodeIfPresent(self.liveReactionsEnabled, forKey: .liveReactionsEnabled)
            try container.encodeIfPresent(self.scheduledAt, forKey: .scheduledAt)
            try container.encodeIfPresent(self.title, forKey: .title)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case liveReactionsEnabled = "live_reactions_enabled"
            case scheduledAt = "scheduled_at"
            case title
        }
    }
}
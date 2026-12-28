import Foundation

extension Requests {
    public struct StartLivestreamsRequest: Codable, Hashable, Sendable {
        /// When `true`, members get a notification that the livestream is live. Defaults to `true`.
        public let notifyMembers: Bool?
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            notifyMembers: Bool? = nil,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.notifyMembers = notifyMembers
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.notifyMembers = try container.decodeIfPresent(Bool.self, forKey: .notifyMembers)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encodeIfPresent(self.notifyMembers, forKey: .notifyMembers)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case notifyMembers = "notify_members"
        }
    }
}
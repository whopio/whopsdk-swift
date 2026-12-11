import Foundation

extension Requests {
    public struct DeclineAdsRequest: Codable, Hashable, Sendable {
        /// What to change in the ad. The user who added the ad sees this note.
        public let note: String
        /// Why you decline the ad.
        public let reason: DeclineAdsRequestReason
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            note: String,
            reason: DeclineAdsRequestReason,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.note = note
            self.reason = reason
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.note = try container.decode(String.self, forKey: .note)
            self.reason = try container.decode(DeclineAdsRequestReason.self, forKey: .reason)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encode(self.note, forKey: .note)
            try container.encode(self.reason, forKey: .reason)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case note
            case reason
        }
    }
}
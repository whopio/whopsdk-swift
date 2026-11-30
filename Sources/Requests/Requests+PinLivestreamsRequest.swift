import Foundation

extension Requests {
    public struct PinLivestreamsRequest: Codable, Hashable, Sendable {
        /// ID of the livestreams experience that `position` counts in, prefixed `exp_`. Required with `position` when the livestream is in more than one experience.
        public let experienceId: String?
        /// Zero-based index in the experience's pinned livestreams after the change. Omit it to put a new pin first or keep an existing pin in place.
        public let position: Int?
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            experienceId: String? = nil,
            position: Int? = nil,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.experienceId = experienceId
            self.position = position
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.experienceId = try container.decodeIfPresent(String.self, forKey: .experienceId)
            self.position = try container.decodeIfPresent(Int.self, forKey: .position)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encodeIfPresent(self.experienceId, forKey: .experienceId)
            try container.encodeIfPresent(self.position, forKey: .position)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case experienceId = "experience_id"
            case position
        }
    }
}
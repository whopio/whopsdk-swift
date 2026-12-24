import Foundation

public struct LivestreamRecapMoment: Codable, Hashable, Sendable {
    /// One sentence on what happened and how chat reacted, in at most 140 characters.
    public let description: String
    /// Where chat's reaction to the moment ends, in seconds from the same point as `offset_seconds`. Never before `offset_seconds`, and never after the next moment's `offset_seconds`.
    public let endOffsetSeconds: Int
    /// Chat message that best sums up the moment.
    public let message: LivestreamRecapMessage
    /// Where the moment starts, shortly before chat reacted, in seconds from `recording_started_at`, or from `started_at` when the livestream was not recorded.
    public let offsetSeconds: Int
    /// A temporary link to an image from the livestream, captured near the moment. Retrieve the livestream again for a fresh link. `null` when no image was saved, or when the recording was deleted.
    public let thumbnailUrl: Nullable<String>
    /// What happened on stream, in at most 60 characters.
    public let title: String
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        description: String,
        endOffsetSeconds: Int,
        message: LivestreamRecapMessage,
        offsetSeconds: Int,
        thumbnailUrl: Nullable<String>,
        title: String,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.description = description
        self.endOffsetSeconds = endOffsetSeconds
        self.message = message
        self.offsetSeconds = offsetSeconds
        self.thumbnailUrl = thumbnailUrl
        self.title = title
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.description = try container.decode(String.self, forKey: .description)
        self.endOffsetSeconds = try container.decode(Int.self, forKey: .endOffsetSeconds)
        self.message = try container.decode(LivestreamRecapMessage.self, forKey: .message)
        self.offsetSeconds = try container.decode(Int.self, forKey: .offsetSeconds)
        self.thumbnailUrl = try container.decode(Nullable<String>.self, forKey: .thumbnailUrl)
        self.title = try container.decode(String.self, forKey: .title)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.description, forKey: .description)
        try container.encode(self.endOffsetSeconds, forKey: .endOffsetSeconds)
        try container.encode(self.message, forKey: .message)
        try container.encode(self.offsetSeconds, forKey: .offsetSeconds)
        try container.encode(self.thumbnailUrl, forKey: .thumbnailUrl)
        try container.encode(self.title, forKey: .title)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case description
        case endOffsetSeconds = "end_offset_seconds"
        case message
        case offsetSeconds = "offset_seconds"
        case thumbnailUrl = "thumbnail_url"
        case title
    }
}
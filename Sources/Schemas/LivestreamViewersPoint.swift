import Foundation

public struct LivestreamViewersPoint: Codable, Hashable, Sendable {
    /// Seconds from the start of the livestream to the start of this minute.
    public let offsetSeconds: Int
    /// Highest number of viewers watching at once during this minute, not counting the host.
    public let viewers: Int
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        offsetSeconds: Int,
        viewers: Int,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.offsetSeconds = offsetSeconds
        self.viewers = viewers
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.offsetSeconds = try container.decode(Int.self, forKey: .offsetSeconds)
        self.viewers = try container.decode(Int.self, forKey: .viewers)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.offsetSeconds, forKey: .offsetSeconds)
        try container.encode(self.viewers, forKey: .viewers)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case offsetSeconds = "offset_seconds"
        case viewers
    }
}
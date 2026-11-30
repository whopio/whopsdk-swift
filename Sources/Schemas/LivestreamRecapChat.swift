import Foundation

public struct LivestreamRecapChat: Codable, Hashable, Sendable {
    /// How many different people sent those messages.
    public let chatterCount: Int
    /// Chat messages sent from a minute before `recording_started_at`, or `started_at` when the livestream was not recorded, to a minute after `ended_at`.
    public let messageCount: Int
    public let perMinute: [Int]
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        chatterCount: Int,
        messageCount: Int,
        perMinute: [Int],
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.chatterCount = chatterCount
        self.messageCount = messageCount
        self.perMinute = perMinute
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.chatterCount = try container.decode(Int.self, forKey: .chatterCount)
        self.messageCount = try container.decode(Int.self, forKey: .messageCount)
        self.perMinute = try container.decode([Int].self, forKey: .perMinute)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.chatterCount, forKey: .chatterCount)
        try container.encode(self.messageCount, forKey: .messageCount)
        try container.encode(self.perMinute, forKey: .perMinute)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case chatterCount = "chatter_count"
        case messageCount = "message_count"
        case perMinute = "per_minute"
    }
}
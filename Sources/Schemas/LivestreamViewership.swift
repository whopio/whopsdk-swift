import Foundation

public struct LivestreamViewership: Codable, Hashable, Sendable {
    /// Average number of viewers watching at once, not counting the host: `watch_time_seconds` divided by how long the livestream has run, rounded to one decimal place.
    public let averageViewers: Double
    /// Number of members who joined the account between the start of the livestream and its end, or now while it is live. Team members are not counted.
    public let newMembers: Int
    /// Highest number of viewers watching at once, not counting the host.
    public let peakViewers: Int
    /// When the livestream first reached `peak_viewers`, as an ISO 8601 timestamp. `null` when nobody watched.
    public let peakViewersAt: Nullable<String>
    /// Whether viewer activity was tracked for this livestream. `false` before it starts, and after it ends when nothing was recorded, such as for livestreams from before viewer tracking existed. Every viewer count is then `0`.
    public let tracked: Bool
    /// Number of distinct people who watched, not counting the host. A signed-out guest counts once per visit.
    public let uniqueViewers: Int
    public let viewers: [LivestreamViewersPoint]
    /// Total time viewers spent watching, in seconds, not counting the host.
    public let watchTimeSeconds: Int
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        averageViewers: Double,
        newMembers: Int,
        peakViewers: Int,
        peakViewersAt: Nullable<String>,
        tracked: Bool,
        uniqueViewers: Int,
        viewers: [LivestreamViewersPoint],
        watchTimeSeconds: Int,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.averageViewers = averageViewers
        self.newMembers = newMembers
        self.peakViewers = peakViewers
        self.peakViewersAt = peakViewersAt
        self.tracked = tracked
        self.uniqueViewers = uniqueViewers
        self.viewers = viewers
        self.watchTimeSeconds = watchTimeSeconds
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.averageViewers = try container.decode(Double.self, forKey: .averageViewers)
        self.newMembers = try container.decode(Int.self, forKey: .newMembers)
        self.peakViewers = try container.decode(Int.self, forKey: .peakViewers)
        self.peakViewersAt = try container.decode(Nullable<String>.self, forKey: .peakViewersAt)
        self.tracked = try container.decode(Bool.self, forKey: .tracked)
        self.uniqueViewers = try container.decode(Int.self, forKey: .uniqueViewers)
        self.viewers = try container.decode([LivestreamViewersPoint].self, forKey: .viewers)
        self.watchTimeSeconds = try container.decode(Int.self, forKey: .watchTimeSeconds)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.averageViewers, forKey: .averageViewers)
        try container.encode(self.newMembers, forKey: .newMembers)
        try container.encode(self.peakViewers, forKey: .peakViewers)
        try container.encode(self.peakViewersAt, forKey: .peakViewersAt)
        try container.encode(self.tracked, forKey: .tracked)
        try container.encode(self.uniqueViewers, forKey: .uniqueViewers)
        try container.encode(self.viewers, forKey: .viewers)
        try container.encode(self.watchTimeSeconds, forKey: .watchTimeSeconds)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case averageViewers = "average_viewers"
        case newMembers = "new_members"
        case peakViewers = "peak_viewers"
        case peakViewersAt = "peak_viewers_at"
        case tracked
        case uniqueViewers = "unique_viewers"
        case viewers
        case watchTimeSeconds = "watch_time_seconds"
    }
}
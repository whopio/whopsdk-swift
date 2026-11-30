import Foundation

public struct OwnerLevel: Codable, Hashable, Sendable {
    /// The level that applies: the highest the owner reached this month or in the 5 months before, from `0` up to `10`.
    public let current: Int
    /// Points earned this month by the owner and their accounts, rounded down. An account whose month nets below zero counts as zero.
    public let points: Int
    /// This month's points, split by where they were earned. Each source is net of its refunds, so one can be negative.
    public let pointsBySource: OwnerLevelPoints
    /// When this month's points reset to zero, as an ISO 8601 timestamp.
    public let resetsAt: String
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        current: Int,
        points: Int,
        pointsBySource: OwnerLevelPoints,
        resetsAt: String,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.current = current
        self.points = points
        self.pointsBySource = pointsBySource
        self.resetsAt = resetsAt
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.current = try container.decode(Int.self, forKey: .current)
        self.points = try container.decode(Int.self, forKey: .points)
        self.pointsBySource = try container.decode(OwnerLevelPoints.self, forKey: .pointsBySource)
        self.resetsAt = try container.decode(String.self, forKey: .resetsAt)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.current, forKey: .current)
        try container.encode(self.points, forKey: .points)
        try container.encode(self.pointsBySource, forKey: .pointsBySource)
        try container.encode(self.resetsAt, forKey: .resetsAt)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case current
        case points
        case pointsBySource = "points_by_source"
        case resetsAt = "resets_at"
    }
}
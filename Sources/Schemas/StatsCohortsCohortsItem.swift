import Foundation

public struct StatsCohortsCohortsItem: Codable, Hashable, Sendable {
    /// UTC date that the cohort starts, as `YYYY-MM-DD`.
    public let cohort: String
    /// One point for each age that the cohort has reached, by column key. A metric with no rows for the cohort is `null`. In a cohort it has rows for, an age with no rows is `0`.
    public let points: [StatsCohortsCohortsItemPointsItem]
    /// How many accounts the cohort holds: those whose anchor falls in it and, with filters, that have rows of the metric in the values named. `null` across Whop (`mode=global`), for an anchor whose cohorts overlap, and for a read with filters that names several metrics. A live read does not update it.
    public let size: Nullable<Int>
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        cohort: String,
        points: [StatsCohortsCohortsItemPointsItem],
        size: Nullable<Int>,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.cohort = cohort
        self.points = points
        self.size = size
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.cohort = try container.decode(String.self, forKey: .cohort)
        self.points = try container.decode([StatsCohortsCohortsItemPointsItem].self, forKey: .points)
        self.size = try container.decode(Nullable<Int>.self, forKey: .size)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.cohort, forKey: .cohort)
        try container.encode(self.points, forKey: .points)
        try container.encode(self.size, forKey: .size)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case cohort
        case points
        case size
    }
}
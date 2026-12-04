import Foundation

public struct StatsCohortsCohortsItem: Codable, Hashable, Sendable {
    /// UTC date that the cohort starts, as `YYYY-MM-DD`.
    public let cohort: String
    /// One point for each age that the cohort has reached, by column key. A metric with no rows for the cohort is `null`. In a cohort it has rows for, an age with no rows is `0`.
    public let points: [StatsCohortsCohortsItemPointsItem]
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        cohort: String,
        points: [StatsCohortsCohortsItemPointsItem],
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.cohort = cohort
        self.points = points
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.cohort = try container.decode(String.self, forKey: .cohort)
        self.points = try container.decode([StatsCohortsCohortsItemPointsItem].self, forKey: .points)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.cohort, forKey: .cohort)
        try container.encode(self.points, forKey: .points)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case cohort
        case points
    }
}
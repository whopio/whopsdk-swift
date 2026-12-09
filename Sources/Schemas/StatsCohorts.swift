import Foundation

public struct StatsCohorts: Codable, Hashable, Sendable {
    /// Event that puts an owner in a cohort.
    public let anchor: String
    /// One entry for each cohort that has data, oldest first.
    public let cohorts: [StatsCohortsCohortsItem]
    /// The path metric first, then any `additional_metrics` in order.
    public let columns: [StatsColumn]
    /// When the data was read, as an ISO 8601 timestamp.
    public let dataAsOf: String
    /// Length of each cohort and of each age.
    public let interval: String
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        anchor: String,
        cohorts: [StatsCohortsCohortsItem],
        columns: [StatsColumn],
        dataAsOf: String,
        interval: String,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.anchor = anchor
        self.cohorts = cohorts
        self.columns = columns
        self.dataAsOf = dataAsOf
        self.interval = interval
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.anchor = try container.decode(String.self, forKey: .anchor)
        self.cohorts = try container.decode([StatsCohortsCohortsItem].self, forKey: .cohorts)
        self.columns = try container.decode([StatsColumn].self, forKey: .columns)
        self.dataAsOf = try container.decode(String.self, forKey: .dataAsOf)
        self.interval = try container.decode(String.self, forKey: .interval)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.anchor, forKey: .anchor)
        try container.encode(self.cohorts, forKey: .cohorts)
        try container.encode(self.columns, forKey: .columns)
        try container.encode(self.dataAsOf, forKey: .dataAsOf)
        try container.encode(self.interval, forKey: .interval)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case anchor
        case cohorts
        case columns
        case dataAsOf = "data_as_of"
        case interval
    }
}
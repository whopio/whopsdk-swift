import Foundation

public struct StatsTimeSeries: Codable, Hashable, Sendable {
    /// Property that splits each interval, or `null`.
    public let breakdownBy: Nullable<String>
    /// The breakdown first, then each requested metric, in row order.
    public let columns: [StatsColumn]
    /// When the data was read, as an ISO 8601 timestamp.
    public let dataAsOf: String
    /// Length of each row of the series.
    public let interval: String
    /// The period you asked for, then the period it is compared with. Rows have the same order in each period.
    public let periods: [StatsTimeSeriesPeriodsItem]
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        breakdownBy: Nullable<String>,
        columns: [StatsColumn],
        dataAsOf: String,
        interval: String,
        periods: [StatsTimeSeriesPeriodsItem],
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.breakdownBy = breakdownBy
        self.columns = columns
        self.dataAsOf = dataAsOf
        self.interval = interval
        self.periods = periods
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.breakdownBy = try container.decode(Nullable<String>.self, forKey: .breakdownBy)
        self.columns = try container.decode([StatsColumn].self, forKey: .columns)
        self.dataAsOf = try container.decode(String.self, forKey: .dataAsOf)
        self.interval = try container.decode(String.self, forKey: .interval)
        self.periods = try container.decode([StatsTimeSeriesPeriodsItem].self, forKey: .periods)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.breakdownBy, forKey: .breakdownBy)
        try container.encode(self.columns, forKey: .columns)
        try container.encode(self.dataAsOf, forKey: .dataAsOf)
        try container.encode(self.interval, forKey: .interval)
        try container.encode(self.periods, forKey: .periods)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case breakdownBy = "breakdown_by"
        case columns
        case dataAsOf = "data_as_of"
        case interval
        case periods
    }
}
import Foundation

public struct StatsTimeSeriesPeriodsItem: Codable, Hashable, Sendable {
    public let period: StatsPeriod
    /// One row for each interval and value of the property. A metric with no value for the row is `null`.
    public let rows: [StatsTimeSeriesPeriodsItemRowsItem]
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        period: StatsPeriod,
        rows: [StatsTimeSeriesPeriodsItemRowsItem],
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.period = period
        self.rows = rows
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.period = try container.decode(StatsPeriod.self, forKey: .period)
        self.rows = try container.decode([StatsTimeSeriesPeriodsItemRowsItem].self, forKey: .rows)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.period, forKey: .period)
        try container.encode(self.rows, forKey: .rows)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case period
        case rows
    }
}
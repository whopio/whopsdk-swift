import Foundation

public struct StatsColumn: Codable, Hashable, Sendable {
    /// Report metrics only. How the metric became one value over each period. `null` when the metric has one value for the full period.
    public let aggregation: Nullable<StatsColumnAggregation>?
    /// Key of the column, as rows carry it.
    public let key: String
    /// `property` when the column is what the row is. `metric` when it is a value measured over the row.
    public let type: StatsColumnType
    /// Metrics only. A `currency` value is a Money object. Other values are numbers.
    public let unit: StatsColumnUnit?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        aggregation: Nullable<StatsColumnAggregation>? = nil,
        key: String,
        type: StatsColumnType,
        unit: StatsColumnUnit? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.aggregation = aggregation
        self.key = key
        self.type = type
        self.unit = unit
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.aggregation = try container.decodeNullableIfPresent(StatsColumnAggregation.self, forKey: .aggregation)
        self.key = try container.decode(String.self, forKey: .key)
        self.type = try container.decode(StatsColumnType.self, forKey: .type)
        self.unit = try container.decodeIfPresent(StatsColumnUnit.self, forKey: .unit)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeNullableIfPresent(self.aggregation, forKey: .aggregation)
        try container.encode(self.key, forKey: .key)
        try container.encode(self.type, forKey: .type)
        try container.encodeIfPresent(self.unit, forKey: .unit)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case aggregation
        case key
        case type
        case unit
    }
}
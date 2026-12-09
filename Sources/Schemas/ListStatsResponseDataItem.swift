import Foundation

public struct ListStatsResponseDataItem: Codable, Hashable, Sendable {
    /// Aggregations of the metric over a period. The first is the default. Empty when the metric has one value for the full period.
    public let aggregations: [ListStatsResponseDataItemAggregationsItem]
    /// Cohorts that `GET /stats/{metric}/cohorts` builds from the metric. Empty when it builds none.
    public let cohortAnchors: [ListStatsResponseDataItemCohortAnchorsItem]
    /// Values of `window` that the metric takes. Empty when it takes none.
    public let cumulativeWindows: [String]
    /// What the metric measures.
    public let description: Nullable<String>
    /// Intervals of a time series of the metric. Empty when the metric has no time series.
    public let intervals: [String]
    /// Whether a time series or report of the metric can get live updates. A read that also names a metric that is not live gets no live updates. With `breakdown_by` or the `average` aggregation, a live update reads the values again after a change.
    public let isLive: Bool
    /// Key of the metric. Pass it as `metric` in the path, or in `additional_metrics`.
    public let key: String
    /// Params that each value of `mode` takes to name whose figures a read covers.
    public let modeParams: [ListStatsResponseDataItemModeParamsItem]
    /// Values of `mode` that the metric takes.
    public let modes: [String]
    /// Properties that filter the metric or break it down. A filter by one property with a breakdown by another can return a 400 error.
    public let properties: [ListStatsResponseDataItemPropertiesItem]
    /// Unit of the values of the metric.
    public let unit: ListStatsResponseDataItemUnit
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        aggregations: [ListStatsResponseDataItemAggregationsItem],
        cohortAnchors: [ListStatsResponseDataItemCohortAnchorsItem],
        cumulativeWindows: [String],
        description: Nullable<String>,
        intervals: [String],
        isLive: Bool,
        key: String,
        modeParams: [ListStatsResponseDataItemModeParamsItem],
        modes: [String],
        properties: [ListStatsResponseDataItemPropertiesItem],
        unit: ListStatsResponseDataItemUnit,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.aggregations = aggregations
        self.cohortAnchors = cohortAnchors
        self.cumulativeWindows = cumulativeWindows
        self.description = description
        self.intervals = intervals
        self.isLive = isLive
        self.key = key
        self.modeParams = modeParams
        self.modes = modes
        self.properties = properties
        self.unit = unit
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.aggregations = try container.decode([ListStatsResponseDataItemAggregationsItem].self, forKey: .aggregations)
        self.cohortAnchors = try container.decode([ListStatsResponseDataItemCohortAnchorsItem].self, forKey: .cohortAnchors)
        self.cumulativeWindows = try container.decode([String].self, forKey: .cumulativeWindows)
        self.description = try container.decode(Nullable<String>.self, forKey: .description)
        self.intervals = try container.decode([String].self, forKey: .intervals)
        self.isLive = try container.decode(Bool.self, forKey: .isLive)
        self.key = try container.decode(String.self, forKey: .key)
        self.modeParams = try container.decode([ListStatsResponseDataItemModeParamsItem].self, forKey: .modeParams)
        self.modes = try container.decode([String].self, forKey: .modes)
        self.properties = try container.decode([ListStatsResponseDataItemPropertiesItem].self, forKey: .properties)
        self.unit = try container.decode(ListStatsResponseDataItemUnit.self, forKey: .unit)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.aggregations, forKey: .aggregations)
        try container.encode(self.cohortAnchors, forKey: .cohortAnchors)
        try container.encode(self.cumulativeWindows, forKey: .cumulativeWindows)
        try container.encode(self.description, forKey: .description)
        try container.encode(self.intervals, forKey: .intervals)
        try container.encode(self.isLive, forKey: .isLive)
        try container.encode(self.key, forKey: .key)
        try container.encode(self.modeParams, forKey: .modeParams)
        try container.encode(self.modes, forKey: .modes)
        try container.encode(self.properties, forKey: .properties)
        try container.encode(self.unit, forKey: .unit)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case aggregations
        case cohortAnchors = "cohort_anchors"
        case cumulativeWindows = "cumulative_windows"
        case description
        case intervals
        case isLive = "is_live"
        case key
        case modeParams = "mode_params"
        case modes
        case properties
        case unit
    }
}
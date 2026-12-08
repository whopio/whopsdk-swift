import Foundation

public struct ListStatsResponseDataItemCohortAnchorsItem: Codable, Hashable, Sendable {
    /// Value of `anchor`: the event that puts an owner in a cohort.
    public let anchor: String
    /// Values of `interval` that the cohorts take.
    public let intervals: [String]
    /// Whether an owner can be in more than one cohort, such as each interval it is active in. When true, the values of different cohorts must not be added up.
    public let isOverlapping: Bool
    /// Value of `mode` that the cohorts take.
    public let mode: ListStatsResponseDataItemCohortAnchorsItemMode
    /// Keys in `properties` that a filter must name one value of. Filtered by one of them, the cohorts start an owner at its own time in that value. For `source`, that is its first network volume from that source. Without the filter, they start an owner at its time in any value.
    public let oneValueProperties: [String]
    /// Keys of the properties that filter the cohorts. A cohort read that filters by another property returns a 400 error. Empty when the cohorts take no filter.
    public let properties: [String]
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        anchor: String,
        intervals: [String],
        isOverlapping: Bool,
        mode: ListStatsResponseDataItemCohortAnchorsItemMode,
        oneValueProperties: [String],
        properties: [String],
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.anchor = anchor
        self.intervals = intervals
        self.isOverlapping = isOverlapping
        self.mode = mode
        self.oneValueProperties = oneValueProperties
        self.properties = properties
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.anchor = try container.decode(String.self, forKey: .anchor)
        self.intervals = try container.decode([String].self, forKey: .intervals)
        self.isOverlapping = try container.decode(Bool.self, forKey: .isOverlapping)
        self.mode = try container.decode(ListStatsResponseDataItemCohortAnchorsItemMode.self, forKey: .mode)
        self.oneValueProperties = try container.decode([String].self, forKey: .oneValueProperties)
        self.properties = try container.decode([String].self, forKey: .properties)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.anchor, forKey: .anchor)
        try container.encode(self.intervals, forKey: .intervals)
        try container.encode(self.isOverlapping, forKey: .isOverlapping)
        try container.encode(self.mode, forKey: .mode)
        try container.encode(self.oneValueProperties, forKey: .oneValueProperties)
        try container.encode(self.properties, forKey: .properties)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case anchor
        case intervals
        case isOverlapping = "is_overlapping"
        case mode
        case oneValueProperties = "one_value_properties"
        case properties
    }
}
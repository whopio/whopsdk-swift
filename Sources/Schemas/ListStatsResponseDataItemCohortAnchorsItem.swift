import Foundation

public struct ListStatsResponseDataItemCohortAnchorsItem: Codable, Hashable, Sendable {
    /// Value of `anchor`: the event that puts an owner in a cohort.
    public let anchor: String
    /// Values of `interval` that the cohorts take.
    public let intervals: [String]
    /// Value of `mode` that the cohorts take.
    public let mode: ListStatsResponseDataItemCohortAnchorsItemMode
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        anchor: String,
        intervals: [String],
        mode: ListStatsResponseDataItemCohortAnchorsItemMode,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.anchor = anchor
        self.intervals = intervals
        self.mode = mode
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.anchor = try container.decode(String.self, forKey: .anchor)
        self.intervals = try container.decode([String].self, forKey: .intervals)
        self.mode = try container.decode(ListStatsResponseDataItemCohortAnchorsItemMode.self, forKey: .mode)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.anchor, forKey: .anchor)
        try container.encode(self.intervals, forKey: .intervals)
        try container.encode(self.mode, forKey: .mode)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case anchor
        case intervals
        case mode
    }
}
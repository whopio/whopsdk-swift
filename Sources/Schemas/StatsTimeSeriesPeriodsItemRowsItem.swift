import Foundation

public struct StatsTimeSeriesPeriodsItemRowsItem: Codable, Hashable, Sendable {
    /// Start of the interval, as an ISO 8601 timestamp in UTC.
    public let intervalStart: String
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        intervalStart: String,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.intervalStart = intervalStart
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.intervalStart = try container.decode(String.self, forKey: .intervalStart)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.intervalStart, forKey: .intervalStart)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case intervalStart = "interval_start"
    }
}
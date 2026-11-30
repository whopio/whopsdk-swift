import Foundation

public struct RecommendedActionStat: Codable, Hashable, Sendable {
    /// Which way the measure should move.
    public let direction: RecommendedActionStatDirection
    /// The value the measure is expected to reach, in its own unit. `null` when there is no estimate.
    public let estimate: Nullable<Double>
    /// The stats metric, the key of `GET /stats/time_series/{metric}`.
    public let metric: String
    /// The parameters of that metric beyond the account, as the stats API takes them.
    public let params: [String: JSONValue]
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        direction: RecommendedActionStatDirection,
        estimate: Nullable<Double>,
        metric: String,
        params: [String: JSONValue],
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.direction = direction
        self.estimate = estimate
        self.metric = metric
        self.params = params
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.direction = try container.decode(RecommendedActionStatDirection.self, forKey: .direction)
        self.estimate = try container.decode(Nullable<Double>.self, forKey: .estimate)
        self.metric = try container.decode(String.self, forKey: .metric)
        self.params = try container.decode([String: JSONValue].self, forKey: .params)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.direction, forKey: .direction)
        try container.encode(self.estimate, forKey: .estimate)
        try container.encode(self.metric, forKey: .metric)
        try container.encode(self.params, forKey: .params)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case direction
        case estimate
        case metric
        case params
    }
}
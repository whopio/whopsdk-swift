import Foundation

/// A stat with its unit and its arms. `control` is always present. One more key per variant, named as the experiment's variants are, each with its lift over the control. A stat read against the period before the change has the one arm `after`.
public struct ExperimentReading: Codable, Hashable, Sendable {
    /// The control arm, the one arm every reading has: a test's control, or the period before a change.
    public let control: ExperimentArmResults
    /// Which way the measure is expected to move.
    public let direction: ExperimentReadingDirection?
    /// The value the measure is expected to reach, in its own unit. `null` when there is no estimate.
    public let estimate: Nullable<Double>?
    /// The stats metric, the key of `GET /stats/time_series/{metric}`.
    public let metric: String
    /// The parameters of that metric beyond the account, as the stats API takes them.
    public let params: [String: String]
    /// The unit of every arm's `value`, as the stats API names the metric's unit.
    public let unit: String
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        control: ExperimentArmResults,
        direction: ExperimentReadingDirection? = nil,
        estimate: Nullable<Double>? = nil,
        metric: String,
        params: [String: String],
        unit: String,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.control = control
        self.direction = direction
        self.estimate = estimate
        self.metric = metric
        self.params = params
        self.unit = unit
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.control = try container.decode(ExperimentArmResults.self, forKey: .control)
        self.direction = try container.decodeIfPresent(ExperimentReadingDirection.self, forKey: .direction)
        self.estimate = try container.decodeNullableIfPresent(Double.self, forKey: .estimate)
        self.metric = try container.decode(String.self, forKey: .metric)
        self.params = try container.decode([String: String].self, forKey: .params)
        self.unit = try container.decode(String.self, forKey: .unit)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.control, forKey: .control)
        try container.encodeIfPresent(self.direction, forKey: .direction)
        try container.encodeNullableIfPresent(self.estimate, forKey: .estimate)
        try container.encode(self.metric, forKey: .metric)
        try container.encode(self.params, forKey: .params)
        try container.encode(self.unit, forKey: .unit)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case control
        case direction
        case estimate
        case metric
        case params
        case unit
    }
}
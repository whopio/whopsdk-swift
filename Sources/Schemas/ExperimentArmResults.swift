import Foundation

public struct ExperimentArmResults: Codable, Hashable, Sendable {
    /// The lower and upper bound of the confidence interval around `value`, in the same unit. `null` when unknown.
    public let confidenceInterval: Nullable<[Double]>
    /// The lower and upper bound of the confidence interval around `lift_percentage`, in percentage points. `null` when unknown.
    public let liftConfidenceInterval: Nullable<[Double]>?
    /// This arm's change over the control, as a percentage of the control. `null` on the control, or when the control's value is zero.
    public let liftPercentage: Nullable<Double>?
    /// This arm's change over the control, in the reading's unit. `null` on the control.
    public let liftUnit: Nullable<Double>?
    /// This arm's own parameters where they differ from the reading's. `null` when they do not.
    public let params: Nullable<[String: Nullable<String>]>?
    /// How many entered the measure on this arm, such as the visitors shown this version for a funnel. `null` when the measure has no such count.
    public let sampleSize: Nullable<Int>?
    /// Whether the change is statistically significant. If the control has no conversions, this tests the absolute change in conversion rate. Otherwise, `lift_confidence_interval` must exclude zero. `false` for insufficient data. `null` on the control.
    public let statisticallySignificant: Nullable<Bool>?
    /// The measure on this arm, in the reading's unit. `null` when unknown.
    public let value: Nullable<Double>
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        confidenceInterval: Nullable<[Double]>,
        liftConfidenceInterval: Nullable<[Double]>? = nil,
        liftPercentage: Nullable<Double>? = nil,
        liftUnit: Nullable<Double>? = nil,
        params: Nullable<[String: Nullable<String>]>? = nil,
        sampleSize: Nullable<Int>? = nil,
        statisticallySignificant: Nullable<Bool>? = nil,
        value: Nullable<Double>,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.confidenceInterval = confidenceInterval
        self.liftConfidenceInterval = liftConfidenceInterval
        self.liftPercentage = liftPercentage
        self.liftUnit = liftUnit
        self.params = params
        self.sampleSize = sampleSize
        self.statisticallySignificant = statisticallySignificant
        self.value = value
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.confidenceInterval = try container.decode(Nullable<[Double]>.self, forKey: .confidenceInterval)
        self.liftConfidenceInterval = try container.decodeNullableIfPresent([Double].self, forKey: .liftConfidenceInterval)
        self.liftPercentage = try container.decodeNullableIfPresent(Double.self, forKey: .liftPercentage)
        self.liftUnit = try container.decodeNullableIfPresent(Double.self, forKey: .liftUnit)
        self.params = try container.decodeNullableIfPresent([String: Nullable<String>].self, forKey: .params)
        self.sampleSize = try container.decodeNullableIfPresent(Int.self, forKey: .sampleSize)
        self.statisticallySignificant = try container.decodeNullableIfPresent(Bool.self, forKey: .statisticallySignificant)
        self.value = try container.decode(Nullable<Double>.self, forKey: .value)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.confidenceInterval, forKey: .confidenceInterval)
        try container.encodeNullableIfPresent(self.liftConfidenceInterval, forKey: .liftConfidenceInterval)
        try container.encodeNullableIfPresent(self.liftPercentage, forKey: .liftPercentage)
        try container.encodeNullableIfPresent(self.liftUnit, forKey: .liftUnit)
        try container.encodeNullableIfPresent(self.params, forKey: .params)
        try container.encodeNullableIfPresent(self.sampleSize, forKey: .sampleSize)
        try container.encodeNullableIfPresent(self.statisticallySignificant, forKey: .statisticallySignificant)
        try container.encode(self.value, forKey: .value)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case confidenceInterval = "confidence_interval"
        case liftConfidenceInterval = "lift_confidence_interval"
        case liftPercentage = "lift_percentage"
        case liftUnit = "lift_unit"
        case params
        case sampleSize = "sample_size"
        case statisticallySignificant = "statistically_significant"
        case value
    }
}
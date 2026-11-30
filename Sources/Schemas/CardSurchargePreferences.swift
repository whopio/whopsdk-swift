import Foundation

public struct CardSurchargePreferences: Codable, Hashable, Sendable {
    /// Whether credit card payments with `apply_surcharge` add the surcharge. False when the account cannot surcharge, even if it was turned on.
    public let enabled: Bool
    /// The highest percentage this account can set. It is 3, or lower where the business's state sets a lower limit. Null when the account cannot surcharge, such as a business outside the US or in a state that does not allow surcharges.
    public let maximumPercentage: Nullable<Double>
    /// The surcharge as a percentage of the purchase after discounts and before tax, such as `3` for 3%. Null while the surcharge is off.
    public let percentage: Nullable<Double>
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        enabled: Bool,
        maximumPercentage: Nullable<Double>,
        percentage: Nullable<Double>,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.enabled = enabled
        self.maximumPercentage = maximumPercentage
        self.percentage = percentage
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.enabled = try container.decode(Bool.self, forKey: .enabled)
        self.maximumPercentage = try container.decode(Nullable<Double>.self, forKey: .maximumPercentage)
        self.percentage = try container.decode(Nullable<Double>.self, forKey: .percentage)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.enabled, forKey: .enabled)
        try container.encode(self.maximumPercentage, forKey: .maximumPercentage)
        try container.encode(self.percentage, forKey: .percentage)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case enabled
        case maximumPercentage = "maximum_percentage"
        case percentage
    }
}
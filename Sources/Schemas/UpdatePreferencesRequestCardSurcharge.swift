import Foundation

/// The card surcharge a point of sale adds to credit card payments, replaced as a whole. You can always turn it off. You can turn it on only when `card_surcharge.maximum_percentage` is not null. Requires the `company:update` scope on your API key.
public struct UpdatePreferencesRequestCardSurcharge: Codable, Hashable, Sendable {
    /// Whether credit card payments with `apply_surcharge` add the surcharge.
    public let enabled: Bool
    /// The surcharge as a percentage, such as `3` for 3%. Greater than 0, with at most 2 decimal places, and at most `maximum_percentage`. Required when `enabled` is true. Turning the surcharge off clears it.
    public let percentage: Nullable<Double>?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        enabled: Bool,
        percentage: Nullable<Double>? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.enabled = enabled
        self.percentage = percentage
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.enabled = try container.decode(Bool.self, forKey: .enabled)
        self.percentage = try container.decodeNullableIfPresent(Double.self, forKey: .percentage)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.enabled, forKey: .enabled)
        try container.encodeNullableIfPresent(self.percentage, forKey: .percentage)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case enabled
        case percentage
    }
}
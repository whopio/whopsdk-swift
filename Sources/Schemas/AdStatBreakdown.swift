import Foundation

public struct AdStatBreakdown: Codable, Hashable, Sendable {
    /// What the hour is broken down by.
    public let dimension: AdStatBreakdownDimension
    /// The impressions recorded for this value in the hour.
    public let impressions: Int
    /// The spend recorded for this value in the hour, exactly as reported.
    public let spend: Money
    /// The dimension's value, from Whop's list for that dimension. A country is its ISO 3166-1 alpha-2 code.
    public let value: String
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        dimension: AdStatBreakdownDimension,
        impressions: Int,
        spend: Money,
        value: String,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.dimension = dimension
        self.impressions = impressions
        self.spend = spend
        self.value = value
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.dimension = try container.decode(AdStatBreakdownDimension.self, forKey: .dimension)
        self.impressions = try container.decode(Int.self, forKey: .impressions)
        self.spend = try container.decode(Money.self, forKey: .spend)
        self.value = try container.decode(String.self, forKey: .value)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.dimension, forKey: .dimension)
        try container.encode(self.impressions, forKey: .impressions)
        try container.encode(self.spend, forKey: .spend)
        try container.encode(self.value, forKey: .value)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case dimension
        case impressions
        case spend
        case value
    }
}
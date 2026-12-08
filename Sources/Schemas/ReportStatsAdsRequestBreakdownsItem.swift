import Foundation

public struct ReportStatsAdsRequestBreakdownsItem: Codable, Hashable, Sendable {
    /// What the entry is broken down by.
    public let dimension: ReportStatsAdsRequestBreakdownsItemDimension
    /// This value's impressions in the hour so far. Zero when left out.
    public let impressions: ReportStatsAdsRequestBreakdownsItemImpressions?
    /// The USD to be paid for this value in the hour so far, to the cent, like the hour's own `spend`.
    public let spend: ReportStatsAdsRequestBreakdownsItemSpend
    /// One of Whop's values for the dimension, such as `female` or `25-34`. Send a country as its ISO 3166-1 alpha-2 code. A value outside the list is refused, and the error names the values the dimension takes.
    public let value: String
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        dimension: ReportStatsAdsRequestBreakdownsItemDimension,
        impressions: ReportStatsAdsRequestBreakdownsItemImpressions? = nil,
        spend: ReportStatsAdsRequestBreakdownsItemSpend,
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
        self.dimension = try container.decode(ReportStatsAdsRequestBreakdownsItemDimension.self, forKey: .dimension)
        self.impressions = try container.decodeIfPresent(ReportStatsAdsRequestBreakdownsItemImpressions.self, forKey: .impressions)
        self.spend = try container.decode(ReportStatsAdsRequestBreakdownsItemSpend.self, forKey: .spend)
        self.value = try container.decode(String.self, forKey: .value)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.dimension, forKey: .dimension)
        try container.encodeIfPresent(self.impressions, forKey: .impressions)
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
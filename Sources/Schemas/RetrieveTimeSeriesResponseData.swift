import Foundation

public struct RetrieveTimeSeriesResponseData: Codable, Hashable, Sendable {
    /// Present for webhook_deliveries. False while older deliveries are still being counted in the background: the points cover what is counted so far. Responses are cached for up to a minute, so wait a minute before requesting the same range again.
    public let complete: Nullable<Bool>?
    /// ISO currency the values are denominated in. Present for currency-unit metrics: the convert_to currency, or usd.
    public let currency: Nullable<String>?
    /// Present for metrics computed on a schedule. When the values were computed, as an ISO 8601 timestamp.
    public let dataAsOf: Nullable<String>?
    /// One entry per period, oldest first.
    public let points: [RetrieveTimeSeriesResponseDataPointsItem]
    /// Whole-window aggregates, present when the metric computes them. Don't derive these from `points`. A rate is measured across the whole window, not averaged across its points. Whole-window unique people are distinct across every bucket.
    public let totals: Nullable<[RetrieveTimeSeriesResponseDataTotalsItem]>?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        complete: Nullable<Bool>? = nil,
        currency: Nullable<String>? = nil,
        dataAsOf: Nullable<String>? = nil,
        points: [RetrieveTimeSeriesResponseDataPointsItem],
        totals: Nullable<[RetrieveTimeSeriesResponseDataTotalsItem]>? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.complete = complete
        self.currency = currency
        self.dataAsOf = dataAsOf
        self.points = points
        self.totals = totals
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.complete = try container.decodeNullableIfPresent(Bool.self, forKey: .complete)
        self.currency = try container.decodeNullableIfPresent(String.self, forKey: .currency)
        self.dataAsOf = try container.decodeNullableIfPresent(String.self, forKey: .dataAsOf)
        self.points = try container.decode([RetrieveTimeSeriesResponseDataPointsItem].self, forKey: .points)
        self.totals = try container.decodeNullableIfPresent([RetrieveTimeSeriesResponseDataTotalsItem].self, forKey: .totals)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeNullableIfPresent(self.complete, forKey: .complete)
        try container.encodeNullableIfPresent(self.currency, forKey: .currency)
        try container.encodeNullableIfPresent(self.dataAsOf, forKey: .dataAsOf)
        try container.encode(self.points, forKey: .points)
        try container.encodeNullableIfPresent(self.totals, forKey: .totals)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case complete
        case currency
        case dataAsOf = "data_as_of"
        case points
        case totals
    }
}
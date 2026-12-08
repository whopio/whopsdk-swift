import Foundation

extension Requests {
    public struct ReportStatsAdsRequest: Codable, Hashable, Sendable {
        /// The ad's ID, prefixed `ad_`: the campaign's ad or the runner's copy of it.
        public let adId: String
        /// The ad's hour split by audience or placement, such as by gender or age. Each entry is one value of one dimension, with its spend and impressions so far. A dimension sent replaces what the hour held for it, and a value left out of it drops to zero. A dimension not sent keeps what it held. A dimension's values can add up to less than the hour's totals, but not more.
        public let breakdowns: [ReportStatsAdsRequestBreakdownsItem]?
        /// Start of the hour, on the hour, for an hour that has already started.
        public let hourStartedAt: Date
        /// The ad's impressions in the hour so far. Zero when left out.
        public let impressions: ReportStatsAdsRequestImpressions?
        /// The USD to be paid for the ad's hour so far, to the cent: what the ad spent plus any markup, such as 105.00 for 100.00 spent with a 5% markup.
        public let spend: ReportStatsAdsRequestSpend
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            adId: String,
            breakdowns: [ReportStatsAdsRequestBreakdownsItem]? = nil,
            hourStartedAt: Date,
            impressions: ReportStatsAdsRequestImpressions? = nil,
            spend: ReportStatsAdsRequestSpend,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.adId = adId
            self.breakdowns = breakdowns
            self.hourStartedAt = hourStartedAt
            self.impressions = impressions
            self.spend = spend
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.adId = try container.decode(String.self, forKey: .adId)
            self.breakdowns = try container.decodeIfPresent([ReportStatsAdsRequestBreakdownsItem].self, forKey: .breakdowns)
            self.hourStartedAt = try container.decode(Date.self, forKey: .hourStartedAt)
            self.impressions = try container.decodeIfPresent(ReportStatsAdsRequestImpressions.self, forKey: .impressions)
            self.spend = try container.decode(ReportStatsAdsRequestSpend.self, forKey: .spend)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encode(self.adId, forKey: .adId)
            try container.encodeIfPresent(self.breakdowns, forKey: .breakdowns)
            try container.encode(self.hourStartedAt, forKey: .hourStartedAt)
            try container.encodeIfPresent(self.impressions, forKey: .impressions)
            try container.encode(self.spend, forKey: .spend)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case adId = "ad_id"
            case breakdowns
            case hourStartedAt = "hour_started_at"
            case impressions
            case spend
        }
    }
}
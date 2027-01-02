import Foundation

extension Requests {
    public struct ReportStatsAdsRequest: Codable, Hashable, Sendable {
        /// The ad's ID, prefixed `ad_`: the campaign's ad or the runner's copy of it.
        public let adId: String
        /// The bid cap the ad runs under on your network now, in USD to the cent. It's the most the ad bids for a result. Omit or send `null` when it runs without one.
        public let bidCap: Nullable<ReportStatsAdsRequestBidCap>?
        /// The ad's hour split by audience or placement, such as by gender or age. Each entry is one value of one dimension, with its spend and impressions so far. A dimension sent replaces what the hour held for it, and a value left out of it drops to zero. A dimension not sent keeps what it held. A dimension's values can add up to less than the hour's totals, but not more.
        public let breakdowns: [ReportStatsAdsRequestBreakdownsItem]?
        /// Comments on the ad in the hour so far. Zero when left out, which replaces comments already recorded for the hour.
        public let comments: ReportStatsAdsRequestComments?
        /// The cost cap the ad runs under on your network now, in USD to the cent. It's the average cost per result the network keeps the ad to. Omit or send `null` when it runs without one.
        public let costCap: Nullable<ReportStatsAdsRequestCostCap>?
        /// Start of the hour, on the hour, for an hour that has already started.
        public let hourStartedAt: Date
        /// The ad's impressions in the hour so far. Zero when left out.
        public let impressions: ReportStatsAdsRequestImpressions?
        /// Likes on the ad in the hour so far. Zero when left out, which replaces likes already recorded for the hour.
        public let likes: ReportStatsAdsRequestLikes?
        /// Shares of the ad in the hour so far. Zero when left out, which replaces shares already recorded for the hour.
        public let shares: ReportStatsAdsRequestShares?
        /// Total in USD for this ad so far this hour, to the cent, including your margin. Required while the campaign is still running. For a 5% margin on a 100.00 daily budget, spend 95.00 on ads and report 100.00 across the day. After the campaign is completed, leave it out to keep the spend already recorded, or send that same spend. A higher spend is refused.
        public let spend: ReportStatsAdsRequestSpend?
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            adId: String,
            bidCap: Nullable<ReportStatsAdsRequestBidCap>? = nil,
            breakdowns: [ReportStatsAdsRequestBreakdownsItem]? = nil,
            comments: ReportStatsAdsRequestComments? = nil,
            costCap: Nullable<ReportStatsAdsRequestCostCap>? = nil,
            hourStartedAt: Date,
            impressions: ReportStatsAdsRequestImpressions? = nil,
            likes: ReportStatsAdsRequestLikes? = nil,
            shares: ReportStatsAdsRequestShares? = nil,
            spend: ReportStatsAdsRequestSpend? = nil,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.adId = adId
            self.bidCap = bidCap
            self.breakdowns = breakdowns
            self.comments = comments
            self.costCap = costCap
            self.hourStartedAt = hourStartedAt
            self.impressions = impressions
            self.likes = likes
            self.shares = shares
            self.spend = spend
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.adId = try container.decode(String.self, forKey: .adId)
            self.bidCap = try container.decodeNullableIfPresent(ReportStatsAdsRequestBidCap.self, forKey: .bidCap)
            self.breakdowns = try container.decodeIfPresent([ReportStatsAdsRequestBreakdownsItem].self, forKey: .breakdowns)
            self.comments = try container.decodeIfPresent(ReportStatsAdsRequestComments.self, forKey: .comments)
            self.costCap = try container.decodeNullableIfPresent(ReportStatsAdsRequestCostCap.self, forKey: .costCap)
            self.hourStartedAt = try container.decode(Date.self, forKey: .hourStartedAt)
            self.impressions = try container.decodeIfPresent(ReportStatsAdsRequestImpressions.self, forKey: .impressions)
            self.likes = try container.decodeIfPresent(ReportStatsAdsRequestLikes.self, forKey: .likes)
            self.shares = try container.decodeIfPresent(ReportStatsAdsRequestShares.self, forKey: .shares)
            self.spend = try container.decodeIfPresent(ReportStatsAdsRequestSpend.self, forKey: .spend)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encode(self.adId, forKey: .adId)
            try container.encodeNullableIfPresent(self.bidCap, forKey: .bidCap)
            try container.encodeIfPresent(self.breakdowns, forKey: .breakdowns)
            try container.encodeIfPresent(self.comments, forKey: .comments)
            try container.encodeNullableIfPresent(self.costCap, forKey: .costCap)
            try container.encode(self.hourStartedAt, forKey: .hourStartedAt)
            try container.encodeIfPresent(self.impressions, forKey: .impressions)
            try container.encodeIfPresent(self.likes, forKey: .likes)
            try container.encodeIfPresent(self.shares, forKey: .shares)
            try container.encodeIfPresent(self.spend, forKey: .spend)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case adId = "ad_id"
            case bidCap = "bid_cap"
            case breakdowns
            case comments
            case costCap = "cost_cap"
            case hourStartedAt = "hour_started_at"
            case impressions
            case likes
            case shares
            case spend
        }
    }
}
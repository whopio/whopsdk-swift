import Foundation

extension Requests {
    public struct CreateAdGroupsRequest: Codable, Hashable, Sendable {
        /// The ad campaign to create the ad group in, prefixed `adcamp_`.
        public let adCampaignId: String
        /// Saved audiences to deliver to or exclude. Can't be combined with demographics.automatic.
        public let audiences: AdGroupAudiencesBody?
        /// How delivery bids are set in the ad auction. Target-based strategies use `desired_cost_per_result`.
        public let bidType: CreateAdGroupsRequestBidType?
        /// This ad group's budget in USD, which is what it is stored and billed in. Omit when the budget is set on the campaign instead.
        public let budgetAmount: Double?
        /// This ad group's budget stated in the account's ads reporting currency (`budget_currency` on the response) instead of USD. Converted to USD at the current exchange rate and stored as budget_amount; on an update, an amount equal to the current budget_amount_local keeps the stored USD budget as is. Provide this or budget_amount, not both.
        public let budgetAmountLocal: Double?
        /// Whether `budget_amount` is spent per day (`daily`) or over the ad group's full run (`lifetime`). Defaults to `daily`. A lifetime budget needs an `ends_at` before the ad group runs. After launch, an ad group with a daily budget can't switch to `lifetime`.
        public let budgetType: CreateAdGroupsRequestBudgetType?
        public let conversionEvent: Nullable<ConversionEvent>?
        /// Hours the ad group runs in each week, keyed by day, in the account's scheduling time zone. Each window runs from `start` to `end` on the hour, with `24:00` for midnight. A day's windows can't overlap or touch. A day that's empty or left out doesn't run. The schedule is replaced as a whole. `null` runs at every hour. Can't be set while the ad group's campaign runs on its own schedule.
        public let deliverySchedule: Nullable<CreateAdGroupsRequestDeliverySchedule>?
        /// Age, gender, and automatic-audience targeting.
        public let demographics: AdGroupDemographicsBody?
        /// The cost per result you want for this ad group, in USD. For an `awareness` campaign, it's the cost per 1,000 impressions. `null` uses the campaign's `desired_cost_per_result`.
        public let desiredCostPerResult: Nullable<Double>?
        /// Device platforms and operating systems to target.
        public let devices: AdGroupDevicesBody?
        /// When the ad group stops delivering, as an ISO 8601 timestamp. Omit to run until paused.
        public let endsAt: String?
        /// Search terms the ad group's ads can show for, and terms they never show for. Only search campaigns take keywords, and each of their ad groups needs at least one before launch. Replaces the stored list; omit to keep it.
        public let keywords: [CreateAdGroupsRequestKeywordsItem]?
        /// Languages to target, as ISO 639 codes such as `en` or `es`. Empty or omitted targets all languages.
        public let languages: [String]?
        /// The object that shows the ad group's ads. Required in a `physical` campaign.
        public let medium: CreateAdGroupsRequestMedium?
        /// Locations to target and exclude.
        public let regions: AdGroupRegionsBody?
        /// When the ad group starts delivering, as an ISO 8601 timestamp. Omit to start as soon as it's active.
        public let startsAt: String?
        /// Initial status (default: `active`).
        public let status: CreateAdGroupsRequestStatus?
        /// The display name of the ad group.
        public let title: String?
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            adCampaignId: String,
            audiences: AdGroupAudiencesBody? = nil,
            bidType: CreateAdGroupsRequestBidType? = nil,
            budgetAmount: Double? = nil,
            budgetAmountLocal: Double? = nil,
            budgetType: CreateAdGroupsRequestBudgetType? = nil,
            conversionEvent: Nullable<ConversionEvent>? = nil,
            deliverySchedule: Nullable<CreateAdGroupsRequestDeliverySchedule>? = nil,
            demographics: AdGroupDemographicsBody? = nil,
            desiredCostPerResult: Nullable<Double>? = nil,
            devices: AdGroupDevicesBody? = nil,
            endsAt: String? = nil,
            keywords: [CreateAdGroupsRequestKeywordsItem]? = nil,
            languages: [String]? = nil,
            medium: CreateAdGroupsRequestMedium? = nil,
            regions: AdGroupRegionsBody? = nil,
            startsAt: String? = nil,
            status: CreateAdGroupsRequestStatus? = nil,
            title: String? = nil,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.adCampaignId = adCampaignId
            self.audiences = audiences
            self.bidType = bidType
            self.budgetAmount = budgetAmount
            self.budgetAmountLocal = budgetAmountLocal
            self.budgetType = budgetType
            self.conversionEvent = conversionEvent
            self.deliverySchedule = deliverySchedule
            self.demographics = demographics
            self.desiredCostPerResult = desiredCostPerResult
            self.devices = devices
            self.endsAt = endsAt
            self.keywords = keywords
            self.languages = languages
            self.medium = medium
            self.regions = regions
            self.startsAt = startsAt
            self.status = status
            self.title = title
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.adCampaignId = try container.decode(String.self, forKey: .adCampaignId)
            self.audiences = try container.decodeIfPresent(AdGroupAudiencesBody.self, forKey: .audiences)
            self.bidType = try container.decodeIfPresent(CreateAdGroupsRequestBidType.self, forKey: .bidType)
            self.budgetAmount = try container.decodeIfPresent(Double.self, forKey: .budgetAmount)
            self.budgetAmountLocal = try container.decodeIfPresent(Double.self, forKey: .budgetAmountLocal)
            self.budgetType = try container.decodeIfPresent(CreateAdGroupsRequestBudgetType.self, forKey: .budgetType)
            self.conversionEvent = try container.decodeNullableIfPresent(ConversionEvent.self, forKey: .conversionEvent)
            self.deliverySchedule = try container.decodeNullableIfPresent(CreateAdGroupsRequestDeliverySchedule.self, forKey: .deliverySchedule)
            self.demographics = try container.decodeIfPresent(AdGroupDemographicsBody.self, forKey: .demographics)
            self.desiredCostPerResult = try container.decodeNullableIfPresent(Double.self, forKey: .desiredCostPerResult)
            self.devices = try container.decodeIfPresent(AdGroupDevicesBody.self, forKey: .devices)
            self.endsAt = try container.decodeIfPresent(String.self, forKey: .endsAt)
            self.keywords = try container.decodeIfPresent([CreateAdGroupsRequestKeywordsItem].self, forKey: .keywords)
            self.languages = try container.decodeIfPresent([String].self, forKey: .languages)
            self.medium = try container.decodeIfPresent(CreateAdGroupsRequestMedium.self, forKey: .medium)
            self.regions = try container.decodeIfPresent(AdGroupRegionsBody.self, forKey: .regions)
            self.startsAt = try container.decodeIfPresent(String.self, forKey: .startsAt)
            self.status = try container.decodeIfPresent(CreateAdGroupsRequestStatus.self, forKey: .status)
            self.title = try container.decodeIfPresent(String.self, forKey: .title)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encode(self.adCampaignId, forKey: .adCampaignId)
            try container.encodeIfPresent(self.audiences, forKey: .audiences)
            try container.encodeIfPresent(self.bidType, forKey: .bidType)
            try container.encodeIfPresent(self.budgetAmount, forKey: .budgetAmount)
            try container.encodeIfPresent(self.budgetAmountLocal, forKey: .budgetAmountLocal)
            try container.encodeIfPresent(self.budgetType, forKey: .budgetType)
            try container.encodeNullableIfPresent(self.conversionEvent, forKey: .conversionEvent)
            try container.encodeNullableIfPresent(self.deliverySchedule, forKey: .deliverySchedule)
            try container.encodeIfPresent(self.demographics, forKey: .demographics)
            try container.encodeNullableIfPresent(self.desiredCostPerResult, forKey: .desiredCostPerResult)
            try container.encodeIfPresent(self.devices, forKey: .devices)
            try container.encodeIfPresent(self.endsAt, forKey: .endsAt)
            try container.encodeIfPresent(self.keywords, forKey: .keywords)
            try container.encodeIfPresent(self.languages, forKey: .languages)
            try container.encodeIfPresent(self.medium, forKey: .medium)
            try container.encodeIfPresent(self.regions, forKey: .regions)
            try container.encodeIfPresent(self.startsAt, forKey: .startsAt)
            try container.encodeIfPresent(self.status, forKey: .status)
            try container.encodeIfPresent(self.title, forKey: .title)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case adCampaignId = "ad_campaign_id"
            case audiences
            case bidType = "bid_type"
            case budgetAmount = "budget_amount"
            case budgetAmountLocal = "budget_amount_local"
            case budgetType = "budget_type"
            case conversionEvent = "conversion_event"
            case deliverySchedule = "delivery_schedule"
            case demographics
            case desiredCostPerResult = "desired_cost_per_result"
            case devices
            case endsAt = "ends_at"
            case keywords
            case languages
            case medium
            case regions
            case startsAt = "starts_at"
            case status
            case title
        }
    }
}
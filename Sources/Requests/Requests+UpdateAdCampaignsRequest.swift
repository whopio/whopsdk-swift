import Foundation

extension Requests {
    public struct UpdateAdCampaignsRequest: Codable, Hashable, Sendable {
        /// Deprecated: has no effect. An ad that another user adds to this campaign waits for your approval.
        public let allowsOptimizations: Bool?
        /// How a campaign with its own budget bids. `minimum_cost` gets the most results for the budget. `average_target` is a cost cap: it holds the average cost per result to `desired_cost_per_result`. `maximum_target` is a bid cap: it never bids more than `desired_cost_per_result`. Defaults to `minimum_cost`. Ignored when `budget_optimization` is `ad_group`, where each ad group sets its own `bid_type`. An `awareness` campaign takes only `minimum_cost`.
        public let bidType: UpdateAdCampaignsRequestBidType?
        /// The campaign budget in USD, which is what it is stored and billed in. Spent per day, or over the campaign's full run when its `budget_type` is `lifetime`.
        public let budgetAmount: Double?
        /// The campaign budget stated in the account's ads reporting currency (`budget_currency` on the response) instead of USD. Converted to USD at the current exchange rate and stored as budget_amount; an amount equal to the current budget_amount_local keeps the stored USD budget as is. Provide this or budget_amount, not both.
        public let budgetAmountLocal: Double?
        /// Which level owns the budget: the whole campaign (`ad_campaign`) or each ad group individually (`ad_group`). Only changeable before the campaign launches; switching to `ad_campaign` requires budget_amount in the same request, and switching to `ad_group` clears the campaign budget.
        public let budgetOptimization: UpdateAdCampaignsRequestBudgetOptimization?
        /// Whether `budget_amount` is spent per day (`daily`) or over the campaign's full run (`lifetime`). You can change it only while the campaign is a draft. Send `budget_amount` in the same request, or the switch clears the budget.
        public let budgetType: UpdateAdCampaignsRequestBudgetType?
        /// Accepted only when it matches the campaign's current type, so a read can be sent back unchanged. The type is fixed at creation.
        public let campaignType: UpdateAdCampaignsRequestCampaignType?
        /// Hours the campaign runs in each week, keyed by day, in the account's scheduling time zone. Each window runs from `start` to `end` on the hour, with `24:00` for midnight. A day's windows can't overlap or touch. A day that's empty or left out doesn't run. The schedule is replaced as a whole. `null` runs at every hour. Only for campaigns that own the budget. Setting one removes the schedules its ad groups set for themselves.
        public let deliverySchedule: Nullable<UpdateAdCampaignsRequestDeliverySchedule>?
        /// The cost per result, in USD, you want this campaign to achieve. A target only, unless `bid_type` makes it a cost cap or a bid cap. An ad group's own `desired_cost_per_result` overrides it. For an `awareness` campaign, it's the cost per 1,000 impressions. `null` clears it.
        public let desiredCostPerResult: Nullable<Double>?
        /// When the campaign stops delivering, as an ISO 8601 timestamp. Only for campaigns that own the budget.
        public let endsAt: String?
        /// Regulated categories the campaign falls under. Editable on any campaign, draft or launched; pass an empty array to clear.
        public let specialAdCategories: [UpdateAdCampaignsRequestSpecialAdCategoriesItem]?
        /// When the campaign starts delivering, as an ISO 8601 timestamp. Only for campaigns that own the budget. Once the campaign has started, it can only move earlier.
        public let startsAt: String?
        /// Set to active to launch a draft campaign (moderates and pushes it live). Live-campaign pause and resume use the pause and unpause actions.
        public let status: UpdateAdCampaignsRequestStatus?
        /// The name of the campaign.
        public let title: String?
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            allowsOptimizations: Bool? = nil,
            bidType: UpdateAdCampaignsRequestBidType? = nil,
            budgetAmount: Double? = nil,
            budgetAmountLocal: Double? = nil,
            budgetOptimization: UpdateAdCampaignsRequestBudgetOptimization? = nil,
            budgetType: UpdateAdCampaignsRequestBudgetType? = nil,
            campaignType: UpdateAdCampaignsRequestCampaignType? = nil,
            deliverySchedule: Nullable<UpdateAdCampaignsRequestDeliverySchedule>? = nil,
            desiredCostPerResult: Nullable<Double>? = nil,
            endsAt: String? = nil,
            specialAdCategories: [UpdateAdCampaignsRequestSpecialAdCategoriesItem]? = nil,
            startsAt: String? = nil,
            status: UpdateAdCampaignsRequestStatus? = nil,
            title: String? = nil,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.allowsOptimizations = allowsOptimizations
            self.bidType = bidType
            self.budgetAmount = budgetAmount
            self.budgetAmountLocal = budgetAmountLocal
            self.budgetOptimization = budgetOptimization
            self.budgetType = budgetType
            self.campaignType = campaignType
            self.deliverySchedule = deliverySchedule
            self.desiredCostPerResult = desiredCostPerResult
            self.endsAt = endsAt
            self.specialAdCategories = specialAdCategories
            self.startsAt = startsAt
            self.status = status
            self.title = title
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.allowsOptimizations = try container.decodeIfPresent(Bool.self, forKey: .allowsOptimizations)
            self.bidType = try container.decodeIfPresent(UpdateAdCampaignsRequestBidType.self, forKey: .bidType)
            self.budgetAmount = try container.decodeIfPresent(Double.self, forKey: .budgetAmount)
            self.budgetAmountLocal = try container.decodeIfPresent(Double.self, forKey: .budgetAmountLocal)
            self.budgetOptimization = try container.decodeIfPresent(UpdateAdCampaignsRequestBudgetOptimization.self, forKey: .budgetOptimization)
            self.budgetType = try container.decodeIfPresent(UpdateAdCampaignsRequestBudgetType.self, forKey: .budgetType)
            self.campaignType = try container.decodeIfPresent(UpdateAdCampaignsRequestCampaignType.self, forKey: .campaignType)
            self.deliverySchedule = try container.decodeNullableIfPresent(UpdateAdCampaignsRequestDeliverySchedule.self, forKey: .deliverySchedule)
            self.desiredCostPerResult = try container.decodeNullableIfPresent(Double.self, forKey: .desiredCostPerResult)
            self.endsAt = try container.decodeIfPresent(String.self, forKey: .endsAt)
            self.specialAdCategories = try container.decodeIfPresent([UpdateAdCampaignsRequestSpecialAdCategoriesItem].self, forKey: .specialAdCategories)
            self.startsAt = try container.decodeIfPresent(String.self, forKey: .startsAt)
            self.status = try container.decodeIfPresent(UpdateAdCampaignsRequestStatus.self, forKey: .status)
            self.title = try container.decodeIfPresent(String.self, forKey: .title)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encodeIfPresent(self.allowsOptimizations, forKey: .allowsOptimizations)
            try container.encodeIfPresent(self.bidType, forKey: .bidType)
            try container.encodeIfPresent(self.budgetAmount, forKey: .budgetAmount)
            try container.encodeIfPresent(self.budgetAmountLocal, forKey: .budgetAmountLocal)
            try container.encodeIfPresent(self.budgetOptimization, forKey: .budgetOptimization)
            try container.encodeIfPresent(self.budgetType, forKey: .budgetType)
            try container.encodeIfPresent(self.campaignType, forKey: .campaignType)
            try container.encodeNullableIfPresent(self.deliverySchedule, forKey: .deliverySchedule)
            try container.encodeNullableIfPresent(self.desiredCostPerResult, forKey: .desiredCostPerResult)
            try container.encodeIfPresent(self.endsAt, forKey: .endsAt)
            try container.encodeIfPresent(self.specialAdCategories, forKey: .specialAdCategories)
            try container.encodeIfPresent(self.startsAt, forKey: .startsAt)
            try container.encodeIfPresent(self.status, forKey: .status)
            try container.encodeIfPresent(self.title, forKey: .title)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case allowsOptimizations = "allows_optimizations"
            case bidType = "bid_type"
            case budgetAmount = "budget_amount"
            case budgetAmountLocal = "budget_amount_local"
            case budgetOptimization = "budget_optimization"
            case budgetType = "budget_type"
            case campaignType = "campaign_type"
            case deliverySchedule = "delivery_schedule"
            case desiredCostPerResult = "desired_cost_per_result"
            case endsAt = "ends_at"
            case specialAdCategories = "special_ad_categories"
            case startsAt = "starts_at"
            case status
            case title
        }
    }
}
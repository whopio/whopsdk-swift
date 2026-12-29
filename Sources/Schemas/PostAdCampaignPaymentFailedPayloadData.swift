import Foundation

public struct PostAdCampaignPaymentFailedPayloadData: Codable, Hashable, Sendable {
    /// The business running this campaign, with the name and logo its ads show.
    public let account: Nullable<StorefrontAccount>
    public let accountAdsCertifications: [AdsCertification]
    /// Deprecated: has no effect. An ad that another user adds to this campaign waits for the business's approval.
    public let allowsOptimizations: Bool
    /// How a campaign with its own budget bids. `minimum_cost` gets the most results for the budget. `average_target` is a cost cap: it holds the average cost per result to `desired_cost_per_result`. `maximum_target` is a bid cap: it never bids more than `desired_cost_per_result`. `null` when `budget_optimization` is `ad_group`, where each ad group bids by its own `bid_type`.
    public let bidType: Nullable<PostAdCampaignPaymentFailedPayloadDataBidType>?
    /// The campaign's budget in USD, which is what it is stored and billed in. `null` when each ad group sets its own budget instead.
    public let budgetAmount: Nullable<Double>
    /// The same budget stated in `budget_currency` at today's exchange rate, for display in the account's ads reporting currency. `null` when `budget_amount` is.
    public let budgetAmountLocal: Nullable<Double>
    /// The ISO 4217 code `budget_amount_local` is in: the account's `ads_reporting_currency` preference. `usd` unless the account changed it.
    public let budgetCurrency: String
    /// Which level owns the budget: the whole campaign (`ad_campaign`) or each ad group individually (`ad_group`).
    public let budgetOptimization: Nullable<PostAdCampaignPaymentFailedPayloadDataBudgetOptimization>
    /// Whether `budget_amount` is spent per day (`daily`) or over the campaign's full run (`lifetime`).
    public let budgetType: Nullable<PostAdCampaignPaymentFailedPayloadDataBudgetType>
    /// The type of campaign. It can't change after the campaign is created.
    public let campaignType: PostAdCampaignPaymentFailedPayloadDataCampaignType
    /// When the campaign was created, as an ISO 8601 timestamp.
    public let createdAt: String
    /// Hours the campaign runs in each week, keyed by day, in the account's scheduling time zone. Whop turns the campaign off outside these hours and on again inside them. Days it doesn't run are omitted. `null` when it runs at every hour.
    public let deliverySchedule: Nullable<AdGroupDeliverySchedule>
    /// Whether the campaign's ads are delivering right now, and if not, why. Content review is in_review; a campaign waiting to start is processing. Account billing failures set payment_failed without changing the configured status. Successful payment retry clears that block and recalculates delivery. When several states apply at once, the highest-precedence one is returned.
    public let deliveryStatus: PostAdCampaignPaymentFailedPayloadDataDeliveryStatus
    /// The cost per result, in USD, the advertiser wants this campaign to achieve. A target only, unless `bid_type` makes it a cost cap or a bid cap. An ad group's own `desired_cost_per_result` overrides it. For an `awareness` campaign, it's the cost per 1,000 impressions. `null` when no target is set.
    public let desiredCostPerResult: Nullable<Double>?
    /// The campaign's daily budget in USD. It is the sum of its active ad groups' daily budgets, or the campaign's own daily budget when no ad group sets one. `null` when no daily budget is set.
    public let effectiveBudgetAmount: Nullable<Double>
    /// When the campaign stops delivering, as an ISO 8601 timestamp. `null` when it runs until paused, or when its ad groups set their own schedule.
    public let endsAt: Nullable<String>
    /// Unique identifier for the ad campaign, prefixed `adcamp_`.
    public let id: String
    public let issues: [AdPlatformIssue]
    /// When the campaign next turns on or off for its `delivery_schedule`, as an ISO 8601 timestamp. While it's off, `delivery_status` is `off_schedule` and Whop pauses the campaign. `null` when it has no schedule.
    public let nextScheduleChangeAt: Nullable<String>
    /// The goal the campaign optimizes toward. `awareness` optimizes for impressions. `engagement` appears only on campaigns created before it was retired.
    public let objective: Nullable<PostAdCampaignPaymentFailedPayloadDataObjective>
    public let specialAdCategories: [PostAdCampaignPaymentFailedPayloadDataSpecialAdCategoriesItem]
    /// When the campaign starts delivering, as an ISO 8601 timestamp. `null` when it starts as soon as it launches, or when its ad groups set their own schedule.
    public let startsAt: Nullable<String>
    /// The configured lifecycle status of the ad campaign. Billing failures preserve active or paused here and set delivery_status to payment_failed.
    public let status: PostAdCampaignPaymentFailedPayloadDataStatus
    /// The desired cost per result for `target_result_event`, in USD. For `impressions`, it's the cost per 1,000 impressions. `null` when none is set or the ad groups set different ones.
    public let targetCostPerResult: Nullable<Double>
    /// The event `target_cost_per_result` is priced per, such as `purchase` or `lead`. `null` when the campaign has no single goal.
    public let targetResultEvent: Nullable<String>
    /// Display name of the ad campaign.
    public let title: String
    /// When the campaign was last updated, as an ISO 8601 timestamp.
    public let updatedAt: String
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        account: Nullable<StorefrontAccount>,
        accountAdsCertifications: [AdsCertification],
        allowsOptimizations: Bool,
        bidType: Nullable<PostAdCampaignPaymentFailedPayloadDataBidType>? = nil,
        budgetAmount: Nullable<Double>,
        budgetAmountLocal: Nullable<Double>,
        budgetCurrency: String,
        budgetOptimization: Nullable<PostAdCampaignPaymentFailedPayloadDataBudgetOptimization>,
        budgetType: Nullable<PostAdCampaignPaymentFailedPayloadDataBudgetType>,
        campaignType: PostAdCampaignPaymentFailedPayloadDataCampaignType,
        createdAt: String,
        deliverySchedule: Nullable<AdGroupDeliverySchedule>,
        deliveryStatus: PostAdCampaignPaymentFailedPayloadDataDeliveryStatus,
        desiredCostPerResult: Nullable<Double>? = nil,
        effectiveBudgetAmount: Nullable<Double>,
        endsAt: Nullable<String>,
        id: String,
        issues: [AdPlatformIssue],
        nextScheduleChangeAt: Nullable<String>,
        objective: Nullable<PostAdCampaignPaymentFailedPayloadDataObjective>,
        specialAdCategories: [PostAdCampaignPaymentFailedPayloadDataSpecialAdCategoriesItem],
        startsAt: Nullable<String>,
        status: PostAdCampaignPaymentFailedPayloadDataStatus,
        targetCostPerResult: Nullable<Double>,
        targetResultEvent: Nullable<String>,
        title: String,
        updatedAt: String,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.account = account
        self.accountAdsCertifications = accountAdsCertifications
        self.allowsOptimizations = allowsOptimizations
        self.bidType = bidType
        self.budgetAmount = budgetAmount
        self.budgetAmountLocal = budgetAmountLocal
        self.budgetCurrency = budgetCurrency
        self.budgetOptimization = budgetOptimization
        self.budgetType = budgetType
        self.campaignType = campaignType
        self.createdAt = createdAt
        self.deliverySchedule = deliverySchedule
        self.deliveryStatus = deliveryStatus
        self.desiredCostPerResult = desiredCostPerResult
        self.effectiveBudgetAmount = effectiveBudgetAmount
        self.endsAt = endsAt
        self.id = id
        self.issues = issues
        self.nextScheduleChangeAt = nextScheduleChangeAt
        self.objective = objective
        self.specialAdCategories = specialAdCategories
        self.startsAt = startsAt
        self.status = status
        self.targetCostPerResult = targetCostPerResult
        self.targetResultEvent = targetResultEvent
        self.title = title
        self.updatedAt = updatedAt
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.account = try container.decode(Nullable<StorefrontAccount>.self, forKey: .account)
        self.accountAdsCertifications = try container.decode([AdsCertification].self, forKey: .accountAdsCertifications)
        self.allowsOptimizations = try container.decode(Bool.self, forKey: .allowsOptimizations)
        self.bidType = try container.decodeNullableIfPresent(PostAdCampaignPaymentFailedPayloadDataBidType.self, forKey: .bidType)
        self.budgetAmount = try container.decode(Nullable<Double>.self, forKey: .budgetAmount)
        self.budgetAmountLocal = try container.decode(Nullable<Double>.self, forKey: .budgetAmountLocal)
        self.budgetCurrency = try container.decode(String.self, forKey: .budgetCurrency)
        self.budgetOptimization = try container.decode(Nullable<PostAdCampaignPaymentFailedPayloadDataBudgetOptimization>.self, forKey: .budgetOptimization)
        self.budgetType = try container.decode(Nullable<PostAdCampaignPaymentFailedPayloadDataBudgetType>.self, forKey: .budgetType)
        self.campaignType = try container.decode(PostAdCampaignPaymentFailedPayloadDataCampaignType.self, forKey: .campaignType)
        self.createdAt = try container.decode(String.self, forKey: .createdAt)
        self.deliverySchedule = try container.decode(Nullable<AdGroupDeliverySchedule>.self, forKey: .deliverySchedule)
        self.deliveryStatus = try container.decode(PostAdCampaignPaymentFailedPayloadDataDeliveryStatus.self, forKey: .deliveryStatus)
        self.desiredCostPerResult = try container.decodeNullableIfPresent(Double.self, forKey: .desiredCostPerResult)
        self.effectiveBudgetAmount = try container.decode(Nullable<Double>.self, forKey: .effectiveBudgetAmount)
        self.endsAt = try container.decode(Nullable<String>.self, forKey: .endsAt)
        self.id = try container.decode(String.self, forKey: .id)
        self.issues = try container.decode([AdPlatformIssue].self, forKey: .issues)
        self.nextScheduleChangeAt = try container.decode(Nullable<String>.self, forKey: .nextScheduleChangeAt)
        self.objective = try container.decode(Nullable<PostAdCampaignPaymentFailedPayloadDataObjective>.self, forKey: .objective)
        self.specialAdCategories = try container.decode([PostAdCampaignPaymentFailedPayloadDataSpecialAdCategoriesItem].self, forKey: .specialAdCategories)
        self.startsAt = try container.decode(Nullable<String>.self, forKey: .startsAt)
        self.status = try container.decode(PostAdCampaignPaymentFailedPayloadDataStatus.self, forKey: .status)
        self.targetCostPerResult = try container.decode(Nullable<Double>.self, forKey: .targetCostPerResult)
        self.targetResultEvent = try container.decode(Nullable<String>.self, forKey: .targetResultEvent)
        self.title = try container.decode(String.self, forKey: .title)
        self.updatedAt = try container.decode(String.self, forKey: .updatedAt)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.account, forKey: .account)
        try container.encode(self.accountAdsCertifications, forKey: .accountAdsCertifications)
        try container.encode(self.allowsOptimizations, forKey: .allowsOptimizations)
        try container.encodeNullableIfPresent(self.bidType, forKey: .bidType)
        try container.encode(self.budgetAmount, forKey: .budgetAmount)
        try container.encode(self.budgetAmountLocal, forKey: .budgetAmountLocal)
        try container.encode(self.budgetCurrency, forKey: .budgetCurrency)
        try container.encode(self.budgetOptimization, forKey: .budgetOptimization)
        try container.encode(self.budgetType, forKey: .budgetType)
        try container.encode(self.campaignType, forKey: .campaignType)
        try container.encode(self.createdAt, forKey: .createdAt)
        try container.encode(self.deliverySchedule, forKey: .deliverySchedule)
        try container.encode(self.deliveryStatus, forKey: .deliveryStatus)
        try container.encodeNullableIfPresent(self.desiredCostPerResult, forKey: .desiredCostPerResult)
        try container.encode(self.effectiveBudgetAmount, forKey: .effectiveBudgetAmount)
        try container.encode(self.endsAt, forKey: .endsAt)
        try container.encode(self.id, forKey: .id)
        try container.encode(self.issues, forKey: .issues)
        try container.encode(self.nextScheduleChangeAt, forKey: .nextScheduleChangeAt)
        try container.encode(self.objective, forKey: .objective)
        try container.encode(self.specialAdCategories, forKey: .specialAdCategories)
        try container.encode(self.startsAt, forKey: .startsAt)
        try container.encode(self.status, forKey: .status)
        try container.encode(self.targetCostPerResult, forKey: .targetCostPerResult)
        try container.encode(self.targetResultEvent, forKey: .targetResultEvent)
        try container.encode(self.title, forKey: .title)
        try container.encode(self.updatedAt, forKey: .updatedAt)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case account
        case accountAdsCertifications = "account_ads_certifications"
        case allowsOptimizations = "allows_optimizations"
        case bidType = "bid_type"
        case budgetAmount = "budget_amount"
        case budgetAmountLocal = "budget_amount_local"
        case budgetCurrency = "budget_currency"
        case budgetOptimization = "budget_optimization"
        case budgetType = "budget_type"
        case campaignType = "campaign_type"
        case createdAt = "created_at"
        case deliverySchedule = "delivery_schedule"
        case deliveryStatus = "delivery_status"
        case desiredCostPerResult = "desired_cost_per_result"
        case effectiveBudgetAmount = "effective_budget_amount"
        case endsAt = "ends_at"
        case id
        case issues
        case nextScheduleChangeAt = "next_schedule_change_at"
        case objective
        case specialAdCategories = "special_ad_categories"
        case startsAt = "starts_at"
        case status
        case targetCostPerResult = "target_cost_per_result"
        case targetResultEvent = "target_result_event"
        case title
        case updatedAt = "updated_at"
    }
}
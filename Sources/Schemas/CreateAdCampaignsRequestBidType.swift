import Foundation

/// How a campaign with its own budget bids. `minimum_cost` gets the most results for the budget. `average_target` is a cost cap: it holds the average cost per result to `desired_cost_per_result`. `maximum_target` is a bid cap: it never bids more than `desired_cost_per_result`. Defaults to `minimum_cost`. Ignored when `budget_optimization` is `ad_group`, where each ad group sets its own `bid_type`. An `awareness` campaign takes only `minimum_cost`.
public enum CreateAdCampaignsRequestBidType: String, Codable, Hashable, CaseIterable, Sendable {
    case minimumCost = "minimum_cost"
    case averageTarget = "average_target"
    case maximumTarget = "maximum_target"
}
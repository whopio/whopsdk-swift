import Foundation

/// Whether `budget_amount` is spent per day (`daily`) or over the ad group's full run (`lifetime`). Defaults to `daily`. A lifetime budget needs an `ends_at` before the ad group runs. After launch, an ad group with a daily budget can't switch to `lifetime`.
public enum CreateAdGroupsRequestBudgetType: String, Codable, Hashable, CaseIterable, Sendable {
    case daily
    case lifetime
}
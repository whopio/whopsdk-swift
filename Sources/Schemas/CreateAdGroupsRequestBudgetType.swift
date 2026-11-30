import Foundation

/// Deprecated: lifetime budgets have ended. Leave this out, or send `daily`. `lifetime` returns a `400` unless the ad group already has a lifetime budget.
public enum CreateAdGroupsRequestBudgetType: String, Codable, Hashable, CaseIterable, Sendable {
    case daily
    case lifetime
}
import Foundation

/// Deprecated: lifetime budgets have ended. Every new campaign has a daily budget. `lifetime` returns a `400`.
public enum CreateAdCampaignsRequestBudgetType: String, Codable, Hashable, CaseIterable, Sendable {
    case daily
    case lifetime
}
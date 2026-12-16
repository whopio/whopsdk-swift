import Foundation

/// Whether `budget_amount` is spent per day (`daily`) or over the campaign's full run (`lifetime`). You can change it only while the campaign is a draft. Send `budget_amount` in the same request, or the switch clears the budget.
public enum UpdateAdCampaignsRequestBudgetType: String, Codable, Hashable, CaseIterable, Sendable {
    case daily
    case lifetime
}
import Foundation

/// Other balance in a move between balances. `null` for all other movements.
public enum RetrieveFinancialReportsResponseBalancesItemMovementsItemCounterpartBalance: String, Codable, Hashable, CaseIterable, Sendable {
    case main
    case treasury
    case savings
    case cardCollateral = "card_collateral"
}
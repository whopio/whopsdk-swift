import Foundation

/// Name of the balance. `treasury` holds USDT, `savings` holds whopUSD shares, and `card_collateral` funds the card.
public enum RetrieveFinancialReportsResponseBalancesItemBalance: String, Codable, Hashable, CaseIterable, Sendable {
    case main
    case treasury
    case savings
    case cardCollateral = "card_collateral"
}
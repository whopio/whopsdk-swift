import Foundation

/// Who is liable when this subaccount can't pay back a negative balance: `platform` or `whop`. Defaults to your platform's `covers_subaccount_negative_balances`.
public enum CreateAccountsRequestNegativeBalanceLiability: String, Codable, Hashable, CaseIterable, Sendable {
    case whop
    case platform
}
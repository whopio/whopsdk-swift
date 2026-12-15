import Foundation

/// Who is responsible for payment-related negative balances on this subaccount. `platform`: the platform is liable when this subaccount can't pay back negative balances resulting from payments, and holds them as a reserve. `whop`: Whop is liable when this subaccount can't pay back negative balances resulting from payments. The platform sets it when it creates the subaccount, and after that only Whop can change it. Null for an account that isn't a subaccount.
public enum AccountNegativeBalanceLiability: String, Codable, Hashable, CaseIterable, Sendable {
    case whop
    case platform
}
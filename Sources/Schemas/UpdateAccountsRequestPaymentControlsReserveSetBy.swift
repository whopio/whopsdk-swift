import Foundation

/// `platform` to set the reserve yourself. `whop` to let Whop set it again. With `whop`, Whop ignores `percentage` and `hold_period_days`.
public enum UpdateAccountsRequestPaymentControlsReserveSetBy: String, Codable, Hashable, CaseIterable, Sendable {
    case whop
    case platform
}
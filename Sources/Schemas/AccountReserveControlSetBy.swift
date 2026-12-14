import Foundation

/// Who sets this reserve. `whop` when Whop sets it. `platform` when the platform that covers this subaccount's negative balances set it with `PATCH /accounts/{id}`. Whop then leaves it alone. It goes back to Whop when the platform sends `whop`, Whop stops the cover, or Whop staff set another reserve.
public enum AccountReserveControlSetBy: String, Codable, Hashable, CaseIterable, Sendable {
    case whop
    case platform
}
import Foundation

/// Why the caller cannot change the mode, or `null` when `adjustable`. `requires_whop` means that only Whop can make the next change.
public enum AccountSubaccountFeeModeUnadjustableReason: String, Codable, Hashable, CaseIterable, Sendable {
    case notPermitted = "not_permitted"
    case requiresWhop = "requires_whop"
}
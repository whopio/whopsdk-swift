import Foundation

/// What to do before a new payout can succeed. `withdraw_again` means that the payout method needs no change. `null` when the failure has no code from the error catalog, or when the account owner canceled the payout.
public enum PostPayoutReversedPayloadDataFailureNextStep: String, Codable, Hashable, CaseIterable, Sendable {
    case updatePayoutMethod = "update_payout_method"
    case useAnotherPayoutMethod = "use_another_payout_method"
    case completeVerification = "complete_verification"
    case withdrawAgain = "withdraw_again"
    case contactBank = "contact_bank"
    case contactSupport = "contact_support"
}
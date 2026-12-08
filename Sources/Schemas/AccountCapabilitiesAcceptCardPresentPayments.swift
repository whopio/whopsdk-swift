import Foundation

/// In-person card payments with Tap to Pay. Read `card_present_readiness` on the account for the status on each platform.
public enum AccountCapabilitiesAcceptCardPresentPayments: String, Codable, Hashable, CaseIterable, Sendable {
    case active
    case inactive
    case pending
}
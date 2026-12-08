import Foundation

/// In-person card payments with Tap to Pay. Use the Tap to Pay readiness check for the status on a specific platform.
public enum AccountCapabilitiesAcceptCardPresentPayments: String, Codable, Hashable, CaseIterable, Sendable {
    case active
    case inactive
    case pending
}
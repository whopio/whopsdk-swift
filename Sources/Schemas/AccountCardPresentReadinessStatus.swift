import Foundation

/// Whether the account can collect in-person payments on this platform. `active`: the account can collect. `needs_onboarding`: the account is eligible but Tap to Pay is off. Turn it on with `card_present_enabled` in the account preferences. `pending`: Tap to Pay is on and Whop is still enabling card payments on the account. `unsupported`: the country, the account state, or the payment account does not allow it.
public enum AccountCardPresentReadinessStatus: String, Codable, Hashable, CaseIterable, Sendable {
    case unsupported
    case needsOnboarding = "needs_onboarding"
    case pending
    case active
}
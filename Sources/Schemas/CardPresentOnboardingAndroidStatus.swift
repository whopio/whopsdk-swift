import Foundation

/// Whether the account can collect in-person payments. `active`: the account can collect. `needs_onboarding`: the account is eligible but not enabled, so request onboarding. `pending`: onboarding was requested and Whop is still enabling card payments on the account. `unsupported`: the country, the account state, or the payment account does not allow it.
public enum CardPresentOnboardingAndroidStatus: String, Codable, Hashable, CaseIterable, Sendable {
    case unsupported
    case needsOnboarding = "needs_onboarding"
    case pending
    case active
}
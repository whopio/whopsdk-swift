import Foundation

/// Connection health of the external account. `reconnect_required` means the platform refused Whop's access, and the owner must connect the account again. `active` means Whop has not seen a refusal. Whop checks only Stripe connections for a refusal. `null` when Whop holds no access for the account, for example a claimed profile.
public enum ExternalAccountConnectionStatus: String, Codable, Hashable, CaseIterable, Sendable {
    case active
    case reconnectRequired = "reconnect_required"
}
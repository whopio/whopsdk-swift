import Foundation

/// Why Whop disabled this webhook. `delivery_failures` means every delivery failed for 3 days straight. `blocked_destination` means the URL resolved to a private or internal network address, which Whop never delivers to. `null` when `disabled_at` is `null`.
public enum WebhookListItemDisabledReason: String, Codable, Hashable, CaseIterable, Sendable {
    case deliveryFailures = "delivery_failures"
    case blockedDestination = "blocked_destination"
}
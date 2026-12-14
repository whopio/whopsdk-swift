import Foundation

/// `once_per_variant` skips repeat trials. `always` ignores history and requires `plan:update`.
public enum CreateCheckoutConfigurationsRequestTrialEligibility: String, Codable, Hashable, CaseIterable, Sendable {
    case oncePerVariant = "once_per_variant"
    case always
}
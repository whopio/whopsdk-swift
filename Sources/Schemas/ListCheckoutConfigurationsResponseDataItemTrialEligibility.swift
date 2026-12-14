import Foundation

/// Free trial eligibility for the checkout variant. `once_per_variant` skips the trial if the buyer previously held the variant. `always` applies the configured trial regardless of buyer history.
public enum ListCheckoutConfigurationsResponseDataItemTrialEligibility: String, Codable, Hashable, CaseIterable, Sendable {
    case oncePerVariant = "once_per_variant"
    case always
}
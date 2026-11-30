import Foundation

/// Billing model for the variant.
public enum CreateDirectRequestPlanPlanType: String, Codable, Hashable, CaseIterable, Sendable {
    case renewal
    case oneTime = "one_time"
}
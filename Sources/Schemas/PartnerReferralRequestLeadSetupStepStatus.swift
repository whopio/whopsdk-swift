import Foundation

/// `incomplete` until Whop approves the step for the business. `completed` when Whop approved it and the partner is not credited for it. `activated` when Whop approved it and the partner helped with it.
public enum PartnerReferralRequestLeadSetupStepStatus: String, Codable, Hashable, CaseIterable, Sendable {
    case incomplete
    case completed
    case activated
}
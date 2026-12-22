import Foundation

/// The setup step. `kyc` is identity or business verification. `checkout_limit` is a higher checkout price limit.
public enum PartnerReferralRequestLeadSetupStepAction: String, Codable, Hashable, CaseIterable, Sendable {
    case kyc
    case checkoutLimit = "checkout_limit"
    case financing
    case card
    case ads
}
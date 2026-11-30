import Foundation

/// The goal the campaign optimizes toward. `awareness` optimizes for impressions. `engagement` appears only on campaigns created before it was retired.
public enum PostAdCampaignPaymentFailedPayloadDataObjective: String, Codable, Hashable, CaseIterable, Sendable {
    case awareness
    case traffic
    case engagement
    case leads
    case sales
}
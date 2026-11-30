import Foundation

/// The goal the campaign optimizes toward.
public enum CreateAdCampaignsRequestObjective: String, Codable, Hashable, CaseIterable, Sendable {
    case awareness
    case traffic
    case leads
    case sales
}
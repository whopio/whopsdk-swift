import Foundation

/// The type of campaign. Defaults to `standard`. It can't change after the campaign is created.
public enum CreateAdCampaignsRequestCampaignType: String, Codable, Hashable, CaseIterable, Sendable {
    case standard
    case search
    case physical
}
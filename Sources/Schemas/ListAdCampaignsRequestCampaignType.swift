import Foundation

public enum ListAdCampaignsRequestCampaignType: String, Codable, Hashable, CaseIterable, Sendable {
    case standard
    case search
    case physical
}
import Foundation

/// The type of campaign. It can't change after the campaign is created.
public enum PostAdCampaignUpdatedPayloadDataCampaignType: String, Codable, Hashable, CaseIterable, Sendable {
    case standard
    case search
    case physical
}
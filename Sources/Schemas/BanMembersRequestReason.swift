import Foundation

/// Why the member is banned.
public enum BanMembersRequestReason: String, Codable, Hashable, CaseIterable, Sendable {
    case spamming
    case harassment
    case bottingContentRewards = "botting_content_rewards"
    case bottingNegativeReviews = "botting_negative_reviews"
    case other
}
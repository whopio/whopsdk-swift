import Foundation

/// Why the account banned this member. `null` when `banned_at` is `null`.
public enum MemberBanReason: String, Codable, Hashable, CaseIterable, Sendable {
    case spamming
    case harassment
    case bottingContentRewards = "botting_content_rewards"
    case bottingNegativeReviews = "botting_negative_reviews"
    case other
    case controlCenterBlockedCountry = "control_center_blocked_country"
}
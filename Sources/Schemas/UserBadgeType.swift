import Foundation

/// Badge category. `whop_team` identifies a Whop team member. `verified_partner` identifies a verified member of the Whop Partners program.
public enum UserBadgeType: String, Codable, Hashable, CaseIterable, Sendable {
    case whopTeam = "whop_team"
    case verifiedPartner = "verified_partner"
}
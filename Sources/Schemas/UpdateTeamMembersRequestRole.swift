import Foundation

/// The system role to grant. Send `authorized_role_id` instead to grant a custom role. The Partner role provides view-only access. An OAuth token needs the `member:role:update` scope.
public enum UpdateTeamMembersRequestRole: String, Codable, Hashable, CaseIterable, Sendable {
    case owner
    case admin
    case partner
    case salesManager = "sales_manager"
    case moderator
    case advertiser
    case workforce
}
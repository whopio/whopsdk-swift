import Foundation

/// System role whose permissions the role also has, on top of `statements`, or `null`.
public enum AuthorizedRolePermissionsSystemRole: String, Codable, Hashable, CaseIterable, Sendable {
    case owner
    case admin
    case moderator
    case salesManager = "sales_manager"
    case advertiser
}
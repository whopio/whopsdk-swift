import Foundation

/// The parts of the site or campaign the fix changes. Empty for older fixes.
public enum DomainPixelAuditFixKindsItem: String, Codable, Hashable, CaseIterable, Sendable {
    case tracking
    case goal
    case landingPage = "landing_page"
    case budget
    case settings
    case delivery
    case creative
    case other
}
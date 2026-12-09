import Foundation

/// `ready` while the Whop pixel recorded a page view on the domain in the last 7 days. `pending` until a pixel you asked for records its first one, and `action_required` once it goes 7 days without one. Its issue says what to do. `null` when the domain keeps an audit but isn't tracked with the pixel.
public enum DomainPixelState: String, Codable, Hashable, CaseIterable, Sendable {
    case pending
    case ready
    case actionRequired = "action_required"
}
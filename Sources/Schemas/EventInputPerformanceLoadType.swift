import Foundation

/// How the load started.
public enum EventInputPerformanceLoadType: String, Codable, Hashable, CaseIterable, Sendable {
    case navigate
    case reload
    case backForward = "back_forward"
    case backForwardCache = "back_forward_cache"
    case prerender
    case restore
    case softNavigation = "soft_navigation"
    case coldStart = "cold_start"
    case warmStart = "warm_start"
}
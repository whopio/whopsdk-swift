import Foundation

/// Value of `mode`.
public enum ListStatsResponseDataItemModeParamsItemMode: String, Codable, Hashable, CaseIterable, Sendable {
    case global
    case owner
    case partners
    case platforms
    case `public`
}
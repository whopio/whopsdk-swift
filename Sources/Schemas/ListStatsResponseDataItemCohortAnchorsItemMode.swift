import Foundation

/// Value of `mode` that the cohorts take.
public enum ListStatsResponseDataItemCohortAnchorsItemMode: String, Codable, Hashable, CaseIterable, Sendable {
    case global
    case owner
    case partners
    case platforms
    case `public`
}
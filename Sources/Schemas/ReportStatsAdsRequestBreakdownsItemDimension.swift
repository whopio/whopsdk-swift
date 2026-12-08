import Foundation

/// What the entry is broken down by.
public enum ReportStatsAdsRequestBreakdownsItemDimension: String, Codable, Hashable, CaseIterable, Sendable {
    case age
    case gender
    case country
    case device
    case operatingSystem = "operating_system"
    case placement
}
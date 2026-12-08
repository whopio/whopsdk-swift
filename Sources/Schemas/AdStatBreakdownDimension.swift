import Foundation

/// What the hour is broken down by.
public enum AdStatBreakdownDimension: String, Codable, Hashable, CaseIterable, Sendable {
    case age
    case gender
    case country
    case device
    case operatingSystem = "operating_system"
    case placement
}
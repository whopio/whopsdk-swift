import Foundation

/// Metrics only. A `currency` value is a Money object. Other values are numbers.
public enum StatsColumnUnit: String, Codable, Hashable, CaseIterable, Sendable {
    case count
    case currency
    case percent
}
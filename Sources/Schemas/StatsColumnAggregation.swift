import Foundation

/// Report metrics only. How the metric became one value over each period. `null` when the metric has one value for the full period.
public enum StatsColumnAggregation: String, Codable, Hashable, CaseIterable, Sendable {
    case sum
    case average
    case last
}
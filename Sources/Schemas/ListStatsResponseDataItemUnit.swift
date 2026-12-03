import Foundation

/// Unit of the values of the metric.
public enum ListStatsResponseDataItemUnit: String, Codable, Hashable, CaseIterable, Sendable {
    case count
    case currency
    case percent
}
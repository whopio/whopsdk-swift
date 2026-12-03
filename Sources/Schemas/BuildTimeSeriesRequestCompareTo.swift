import Foundation

public enum BuildTimeSeriesRequestCompareTo: String, Codable, Hashable, CaseIterable, Sendable {
    case previousPeriod = "previous_period"
    case previousYear = "previous_year"
}
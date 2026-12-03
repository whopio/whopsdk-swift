import Foundation

public enum BuildReportsRequestCompareTo: String, Codable, Hashable, CaseIterable, Sendable {
    case previousPeriod = "previous_period"
    case previousYear = "previous_year"
}
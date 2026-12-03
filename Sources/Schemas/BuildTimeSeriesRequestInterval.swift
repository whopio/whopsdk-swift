import Foundation

public enum BuildTimeSeriesRequestInterval: String, Codable, Hashable, CaseIterable, Sendable {
    case hour
    case day
    case week
    case month
    case year
}
import Foundation

public enum ListStatsResponseDataItemAggregationsItem: String, Codable, Hashable, CaseIterable, Sendable {
    case sum
    case average
    case last
}
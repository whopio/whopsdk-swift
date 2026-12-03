import Foundation

public enum BuildReportsRequestAggregation: String, Codable, Hashable, CaseIterable, Sendable {
    case sum
    case average
    case last
}
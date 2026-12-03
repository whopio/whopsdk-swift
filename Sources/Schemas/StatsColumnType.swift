import Foundation

/// `property` when the column is what the row is. `metric` when it is a value measured over the row.
public enum StatsColumnType: String, Codable, Hashable, CaseIterable, Sendable {
    case property
    case metric
}
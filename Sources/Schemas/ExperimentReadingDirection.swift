import Foundation

/// Which way the measure is expected to move.
public enum ExperimentReadingDirection: String, Codable, Hashable, CaseIterable, Sendable {
    case up
    case down
}
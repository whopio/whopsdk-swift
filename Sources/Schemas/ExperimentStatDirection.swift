import Foundation

/// Which way the measure should move.
public enum ExperimentStatDirection: String, Codable, Hashable, CaseIterable, Sendable {
    case up
    case down
}
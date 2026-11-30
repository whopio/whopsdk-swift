import Foundation

/// Which way the measure should move.
public enum RecommendedActionStatDirection: String, Codable, Hashable, CaseIterable, Sendable {
    case up
    case down
}
import Foundation

/// Current lifecycle state.
public enum ResultsExperimentsResponseStatus: String, Codable, Hashable, CaseIterable, Sendable {
    case draft
    case active
    case paused
    case ended
}
import Foundation

/// Whether the act succeeded. Leave it out when the act has no result, or when you do not know it.
public enum EventInputOutcome: String, Codable, Hashable, CaseIterable, Sendable {
    case success
    case failure
}
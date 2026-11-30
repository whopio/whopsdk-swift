import Foundation

/// Processing state. When the audience is `pending`, `partial`, or `failed`, `error_message` says why.
public enum AudienceStatus: String, Codable, Hashable, CaseIterable, Sendable {
    case pending
    case processing
    case ready
    case partial
    case failed
}
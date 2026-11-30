import Foundation

/// The different access levels for experiences.
public enum ExperienceAccessLevels: String, Codable, Hashable, CaseIterable, Sendable {
    case `public`
    case `private`
}
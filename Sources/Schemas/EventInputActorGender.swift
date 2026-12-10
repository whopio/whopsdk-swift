import Foundation

/// The gender that the person gave.
public enum EventInputActorGender: String, Codable, Hashable, CaseIterable, Sendable {
    case male
    case female
}
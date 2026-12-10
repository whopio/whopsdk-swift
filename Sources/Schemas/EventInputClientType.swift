import Foundation

/// The kind of software.
public enum EventInputClientType: String, Codable, Hashable, CaseIterable, Sendable {
    case web
    case app
    case cli
}
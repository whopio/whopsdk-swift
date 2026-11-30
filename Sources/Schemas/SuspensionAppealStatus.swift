import Foundation

/// The review outcome.
public enum SuspensionAppealStatus: String, Codable, Hashable, CaseIterable, Sendable {
    case pending
    case approved
    case denied
}
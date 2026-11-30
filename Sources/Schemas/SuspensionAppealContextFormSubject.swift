import Foundation

/// Business questions apply whenever the submission covers a business.
public enum SuspensionAppealContextFormSubject: String, Codable, Hashable, CaseIterable, Sendable {
    case user
    case business
}
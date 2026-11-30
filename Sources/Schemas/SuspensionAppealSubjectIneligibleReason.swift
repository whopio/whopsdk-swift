import Foundation

/// Why a new appeal cannot be filed, or null when eligible.
public enum SuspensionAppealSubjectIneligibleReason: String, Codable, Hashable, CaseIterable, Sendable {
    case notSuspended = "not_suspended"
    case alreadySubmitted = "already_submitted"
    case deadlinePassed = "deadline_passed"
}
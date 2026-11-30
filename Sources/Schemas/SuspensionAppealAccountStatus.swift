import Foundation

/// The appeal outcome for this account, or null before submission.
public enum SuspensionAppealAccountStatus: String, Codable, Hashable, CaseIterable, Sendable {
    case pending
    case approved
    case denied
}
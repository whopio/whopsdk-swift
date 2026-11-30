import Foundation

/// The step's status. It can't be changed.
public enum UpdateRecommendedActionsRequestWorkflowStepsItemStatus: String, Codable, Hashable, CaseIterable, Sendable {
    case pending
    case running
    case succeeded
    case failed
    case skipped
}
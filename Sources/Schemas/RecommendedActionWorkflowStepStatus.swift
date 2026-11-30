import Foundation

/// Where the step is in the run. `pending` until the run sends it. `skipped` means an earlier step failed, so this step was not sent.
public enum RecommendedActionWorkflowStepStatus: String, Codable, Hashable, CaseIterable, Sendable {
    case pending
    case running
    case succeeded
    case failed
    case skipped
}
import Foundation

/// What the step does for this member: `sent` its message, `skipped` it and moved on to the next step, or `exited` the automation. `branched` means a `logic_branch` step took one of its branches.
public enum AutomationStepPreviewOutcome: String, Codable, Hashable, CaseIterable, Sendable {
    case sent
    case skipped
    case exited
    case branched
}
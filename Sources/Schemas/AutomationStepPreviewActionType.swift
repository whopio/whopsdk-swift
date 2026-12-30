import Foundation

/// The step's action type: `email`, `message`, `handwritten_card` or `logic_branch`.
public enum AutomationStepPreviewActionType: String, Codable, Hashable, CaseIterable, Sendable {
    case email
    case message
    case handwrittenCard = "handwritten_card"
    case logicBranch = "logic_branch"
}
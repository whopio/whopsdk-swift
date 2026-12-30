import Foundation

/// The step's settings for its `action_type`: `delay_seconds` for a `wait`, `sender_id` and `attachment_ids` for an `email` or a `message`, `design_id` for a `handwritten_card`, and `name` and `branches` for a `logic_branch`. Writing it replaces the whole object, except that a step keeps its `attachment_ids` when the write leaves them out.
public enum AutomationStepConfig: Codable, Hashable, Sendable {
    case automationStepWaitConfig(AutomationStepWaitConfig)
    case automationStepEmailConfig(AutomationStepEmailConfig)
    case automationStepMessageConfig(AutomationStepMessageConfig)
    case automationStepHandwrittenCardConfig(AutomationStepHandwrittenCardConfig)
    case automationStepBranchConfig(AutomationStepBranchConfig)

    public init(from decoder: Decoder) throws {
        let container = try decoder.singleValueContainer()
        if let value = try? container.decode(AutomationStepWaitConfig.self) {
            self = .automationStepWaitConfig(value)
        } else if let value = try? container.decode(AutomationStepEmailConfig.self) {
            self = .automationStepEmailConfig(value)
        } else if let value = try? container.decode(AutomationStepMessageConfig.self) {
            self = .automationStepMessageConfig(value)
        } else if let value = try? container.decode(AutomationStepHandwrittenCardConfig.self) {
            self = .automationStepHandwrittenCardConfig(value)
        } else if let value = try? container.decode(AutomationStepBranchConfig.self) {
            self = .automationStepBranchConfig(value)
        } else {
            throw DecodingError.dataCorruptedError(
                in: container,
                debugDescription: "Unexpected value."
            )
        }
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.singleValueContainer()
        switch self {
        case .automationStepWaitConfig(let value):
            try container.encode(value)
        case .automationStepEmailConfig(let value):
            try container.encode(value)
        case .automationStepMessageConfig(let value):
            try container.encode(value)
        case .automationStepHandwrittenCardConfig(let value):
            try container.encode(value)
        case .automationStepBranchConfig(let value):
            try container.encode(value)
        }
    }
}
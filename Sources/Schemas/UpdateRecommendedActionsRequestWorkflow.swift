import Foundation

/// The action's workflow with the arguments to change.
public struct UpdateRecommendedActionsRequestWorkflow: Codable, Hashable, Sendable {
    /// One entry for each step of the action, in the same order.
    public let steps: [UpdateRecommendedActionsRequestWorkflowStepsItem]
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        steps: [UpdateRecommendedActionsRequestWorkflowStepsItem],
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.steps = steps
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.steps = try container.decode([UpdateRecommendedActionsRequestWorkflowStepsItem].self, forKey: .steps)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.steps, forKey: .steps)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case steps
    }
}
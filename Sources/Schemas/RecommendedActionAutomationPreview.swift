import Foundation

public struct RecommendedActionAutomationPreview: Codable, Hashable, Sendable {
    /// The automation the action writes a new version of, prefixed `ato_`. The action's `workflow` steps are the changes to its draft.
    public let automationId: String
    /// The event that enrolls a member in the automation. `null` when members are enrolled by hand.
    public let triggerEvent: Nullable<RecommendedActionAutomationPreviewTriggerEvent>
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        automationId: String,
        triggerEvent: Nullable<RecommendedActionAutomationPreviewTriggerEvent>,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.automationId = automationId
        self.triggerEvent = triggerEvent
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.automationId = try container.decode(String.self, forKey: .automationId)
        self.triggerEvent = try container.decode(Nullable<RecommendedActionAutomationPreviewTriggerEvent>.self, forKey: .triggerEvent)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.automationId, forKey: .automationId)
        try container.encode(self.triggerEvent, forKey: .triggerEvent)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case automationId = "automation_id"
        case triggerEvent = "trigger_event"
    }
}
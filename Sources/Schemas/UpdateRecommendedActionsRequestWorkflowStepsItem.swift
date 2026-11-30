import Foundation

public struct UpdateRecommendedActionsRequestWorkflowStepsItem: Codable, Hashable, Sendable {
    /// The input of the operation under `api_version`. It holds the path, query and body parameters in one map. A value of the form `{{steps[<index>].<field>}}` reads a field from the response of an earlier step. `<index>` is that step's position in `steps`, counting from 0. The value is replaced before the step is sent.
    public let arguments: [String: JSONValue]?
    /// The step's error. It can't be changed.
    public let error: Nullable<String>?
    /// The step's operation. It can't be changed.
    public let operation: String?
    /// The step's status. It can't be changed.
    public let status: UpdateRecommendedActionsRequestWorkflowStepsItemStatus?
    /// The step's title. It can't be changed.
    public let title: String?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        arguments: [String: JSONValue]? = nil,
        error: Nullable<String>? = nil,
        operation: String? = nil,
        status: UpdateRecommendedActionsRequestWorkflowStepsItemStatus? = nil,
        title: String? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.arguments = arguments
        self.error = error
        self.operation = operation
        self.status = status
        self.title = title
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.arguments = try container.decodeIfPresent([String: JSONValue].self, forKey: .arguments)
        self.error = try container.decodeNullableIfPresent(String.self, forKey: .error)
        self.operation = try container.decodeIfPresent(String.self, forKey: .operation)
        self.status = try container.decodeIfPresent(UpdateRecommendedActionsRequestWorkflowStepsItemStatus.self, forKey: .status)
        self.title = try container.decodeIfPresent(String.self, forKey: .title)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.arguments, forKey: .arguments)
        try container.encodeNullableIfPresent(self.error, forKey: .error)
        try container.encodeIfPresent(self.operation, forKey: .operation)
        try container.encodeIfPresent(self.status, forKey: .status)
        try container.encodeIfPresent(self.title, forKey: .title)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case arguments
        case error
        case operation
        case status
        case title
    }
}
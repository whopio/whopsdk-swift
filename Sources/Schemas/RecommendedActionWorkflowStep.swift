import Foundation

public struct RecommendedActionWorkflowStep: Codable, Hashable, Sendable {
    /// The input of the operation under `api_version`. It holds the path, query and body parameters in one map. A value of the form `{{steps[<index>].<field>}}` reads a field from the response of an earlier step. `<index>` is that step's position in `steps`, counting from 0. The value is replaced before the step is sent.
    public let arguments: [String: JSONValue]
    /// Why the call did not go through. `null` when the step succeeded or was not sent.
    public let error: Nullable<String>
    /// The `operationId` of the API operation the step calls, such as `createExperiment`.
    public let operation: String
    /// Where the step is in the run. `pending` until the run sends it. `skipped` means an earlier step failed, so this step was not sent.
    public let status: RecommendedActionWorkflowStepStatus
    /// One sentence for the account owner about what the step changes, such as `Add a one-time wash button in the hero`.
    public let title: String
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        arguments: [String: JSONValue],
        error: Nullable<String>,
        operation: String,
        status: RecommendedActionWorkflowStepStatus,
        title: String,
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
        self.arguments = try container.decode([String: JSONValue].self, forKey: .arguments)
        self.error = try container.decode(Nullable<String>.self, forKey: .error)
        self.operation = try container.decode(String.self, forKey: .operation)
        self.status = try container.decode(RecommendedActionWorkflowStepStatus.self, forKey: .status)
        self.title = try container.decode(String.self, forKey: .title)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.arguments, forKey: .arguments)
        try container.encode(self.error, forKey: .error)
        try container.encode(self.operation, forKey: .operation)
        try container.encode(self.status, forKey: .status)
        try container.encode(self.title, forKey: .title)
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
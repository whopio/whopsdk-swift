import Foundation

extension Requests {
    public struct UpdateRecommendedActionsRequest: Codable, Hashable, Sendable {
        /// The action's workflow with the arguments to change.
        public let workflow: UpdateRecommendedActionsRequestWorkflow
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            workflow: UpdateRecommendedActionsRequestWorkflow,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.workflow = workflow
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.workflow = try container.decode(UpdateRecommendedActionsRequestWorkflow.self, forKey: .workflow)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encode(self.workflow, forKey: .workflow)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case workflow
        }
    }
}
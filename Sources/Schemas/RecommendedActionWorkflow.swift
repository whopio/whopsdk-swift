import Foundation

public struct RecommendedActionWorkflow: Codable, Hashable, Sendable {
    /// The `Api-Version-Date` every step is sent with, such as `2026-11-14`. The arguments of each step have the shape of this version.
    public let apiVersion: String
    public let steps: [RecommendedActionWorkflowStep]
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        apiVersion: String,
        steps: [RecommendedActionWorkflowStep],
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.apiVersion = apiVersion
        self.steps = steps
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.apiVersion = try container.decode(String.self, forKey: .apiVersion)
        self.steps = try container.decode([RecommendedActionWorkflowStep].self, forKey: .steps)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.apiVersion, forKey: .apiVersion)
        try container.encode(self.steps, forKey: .steps)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case apiVersion = "api_version"
        case steps
    }
}
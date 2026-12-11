import Foundation

public struct AutomationStepBranchConfig: Codable, Hashable, Sendable {
    public let branches: [String]
    /// The name shown on the step, such as `Has spent over $1,000?`. Up to 255 characters.
    public let name: String
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        branches: [String],
        name: String,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.branches = branches
        self.name = name
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.branches = try container.decode([String].self, forKey: .branches)
        self.name = try container.decode(String.self, forKey: .name)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.branches, forKey: .branches)
        try container.encode(self.name, forKey: .name)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case branches
        case name
    }
}
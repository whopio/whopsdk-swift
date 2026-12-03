import Foundation

public struct ListStatsResponseDataItemPropertiesItem: Codable, Hashable, Sendable {
    /// What the property is.
    public let description: Nullable<String>
    /// Key of the property. Pass it as `breakdown_by`, or as a filter with a comma-separated list of values.
    public let key: String
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        description: Nullable<String>,
        key: String,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.description = description
        self.key = key
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.description = try container.decode(Nullable<String>.self, forKey: .description)
        self.key = try container.decode(String.self, forKey: .key)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.description, forKey: .description)
        try container.encode(self.key, forKey: .key)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case description
        case key
    }
}
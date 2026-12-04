import Foundation

public struct ListStatsResponseDataItemPropertiesItem: Codable, Hashable, Sendable {
    /// Values of `mode` in which `breakdown_by` takes the property. The property breaks the metric down only in these modes. Empty when the metric cannot be broken down.
    public let breakdownModes: [String]
    /// What the property is.
    public let description: Nullable<String>
    /// Key of the property. Pass it as `breakdown_by`, or as a filter with a comma-separated list of values.
    public let key: String
    /// Values of `mode` in which the property filters the metric. A read in another mode that filters by it returns a 400 error.
    public let modes: [String]
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        breakdownModes: [String],
        description: Nullable<String>,
        key: String,
        modes: [String],
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.breakdownModes = breakdownModes
        self.description = description
        self.key = key
        self.modes = modes
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.breakdownModes = try container.decode([String].self, forKey: .breakdownModes)
        self.description = try container.decode(Nullable<String>.self, forKey: .description)
        self.key = try container.decode(String.self, forKey: .key)
        self.modes = try container.decode([String].self, forKey: .modes)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.breakdownModes, forKey: .breakdownModes)
        try container.encode(self.description, forKey: .description)
        try container.encode(self.key, forKey: .key)
        try container.encode(self.modes, forKey: .modes)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case breakdownModes = "breakdown_modes"
        case description
        case key
        case modes
    }
}
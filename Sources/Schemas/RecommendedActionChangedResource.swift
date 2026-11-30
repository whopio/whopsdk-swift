import Foundation

public struct RecommendedActionChangedResource: Codable, Hashable, Sendable {
    /// ID of the resource. A `variant` ID is prefixed `plan_` and a `promo_code` ID `promo_`.
    public let id: String
    /// Type of the resource. New types can be added, so skip an entry whose `resource_type` you do not know.
    public let resourceType: RecommendedActionChangedResourceResourceType
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        id: String,
        resourceType: RecommendedActionChangedResourceResourceType,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.id = id
        self.resourceType = resourceType
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.id = try container.decode(String.self, forKey: .id)
        self.resourceType = try container.decode(RecommendedActionChangedResourceResourceType.self, forKey: .resourceType)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.id, forKey: .id)
        try container.encode(self.resourceType, forKey: .resourceType)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case id
        case resourceType = "resource_type"
    }
}
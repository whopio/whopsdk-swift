import Foundation

public struct IndustryTypeReference: Codable, Hashable, Sendable {
    /// The business type the industry type belongs to.
    public let businessType: BusinessTypeReference
    /// Industry type slug, such as `equity_research`. With `business_type`, it identifies one industry type.
    public let id: String
    /// Name of the industry type in the viewer's language, such as `Equity research`.
    public let name: String
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        businessType: BusinessTypeReference,
        id: String,
        name: String,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.businessType = businessType
        self.id = id
        self.name = name
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.businessType = try container.decode(BusinessTypeReference.self, forKey: .businessType)
        self.id = try container.decode(String.self, forKey: .id)
        self.name = try container.decode(String.self, forKey: .name)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.businessType, forKey: .businessType)
        try container.encode(self.id, forKey: .id)
        try container.encode(self.name, forKey: .name)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case businessType = "business_type"
        case id
        case name
    }
}
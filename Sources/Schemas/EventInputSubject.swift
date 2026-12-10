import Foundation

/// The main thing that the actor acted on, such as the product of a product page.
public struct EventInputSubject: Codable, Hashable, Sendable {
    /// The ID of the thing. A Whop thing takes its Whop ID, such as `prod_xxxxxxxxxxxxx`. A thing outside Whop takes the ID from your own system.
    public let id: String
    /// The kind of thing, in snake_case, such as `product`, `variant` or `payment`. A thing outside Whop takes your own name for its kind, such as `sku`.
    public let resourceType: String
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        id: String,
        resourceType: String,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.id = id
        self.resourceType = resourceType
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.id = try container.decode(String.self, forKey: .id)
        self.resourceType = try container.decode(String.self, forKey: .resourceType)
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
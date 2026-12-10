import Foundation

public struct EventInputItemsItem: Codable, Hashable, Sendable {
    /// How many units. Leave it out for one unit.
    public let quantity: Int?
    /// The thing in the line, such as a variant.
    public let resource: EventInputItemsItemResource
    /// The name of the thing. Send it only for a thing outside Whop.
    public let title: String?
    /// What the line is worth for all its units, in the kind and the unit of the event's `value`.
    public let value: EventInputItemsItemValue?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        quantity: Int? = nil,
        resource: EventInputItemsItemResource,
        title: String? = nil,
        value: EventInputItemsItemValue? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.quantity = quantity
        self.resource = resource
        self.title = title
        self.value = value
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.quantity = try container.decodeIfPresent(Int.self, forKey: .quantity)
        self.resource = try container.decode(EventInputItemsItemResource.self, forKey: .resource)
        self.title = try container.decodeIfPresent(String.self, forKey: .title)
        self.value = try container.decodeIfPresent(EventInputItemsItemValue.self, forKey: .value)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.quantity, forKey: .quantity)
        try container.encode(self.resource, forKey: .resource)
        try container.encodeIfPresent(self.title, forKey: .title)
        try container.encodeIfPresent(self.value, forKey: .value)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case quantity
        case resource
        case title
        case value
    }
}
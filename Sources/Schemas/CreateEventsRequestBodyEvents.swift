import Foundation

public struct CreateEventsRequestBodyEvents: Codable, Hashable, Sendable {
    /// The events, up to 100, with up to 1,000 `items` in all. Whop accepts all of them or none.
    public let events: [EventInput]
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        events: [EventInput],
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.events = events
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.events = try container.decode([EventInput].self, forKey: .events)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.events, forKey: .events)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case events
    }
}
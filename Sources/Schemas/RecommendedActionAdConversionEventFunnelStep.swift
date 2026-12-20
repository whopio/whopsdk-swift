import Foundation

public struct RecommendedActionAdConversionEventFunnelStep: Codable, Hashable, Sendable {
    /// How many of this event the ad group's campaign brought in the window the action was written from.
    public let count: Int
    /// The event, by the name the ad group optimizes for, such as `purchase`, `complete_registration` or a custom pixel event's name.
    public let event: String
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        count: Int,
        event: String,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.count = count
        self.event = event
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.count = try container.decode(Int.self, forKey: .count)
        self.event = try container.decode(String.self, forKey: .event)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.count, forKey: .count)
        try container.encode(self.event, forKey: .event)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case count
        case event
    }
}
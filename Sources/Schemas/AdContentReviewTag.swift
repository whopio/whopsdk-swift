import Foundation

public struct AdContentReviewTag: Codable, Hashable, Sendable {
    /// Whether this rule keeps the ad from running until it's fixed. `false` when the ad can still run and fixing it only lets the ad run on more networks.
    public let blocking: Bool
    public let locations: [AdContentReviewTagLocationsItem]
    /// The evidence the review recorded for this rule.
    public let message: String
    /// The rule Whop content review found the ad breaks.
    public let title: String
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        blocking: Bool,
        locations: [AdContentReviewTagLocationsItem],
        message: String,
        title: String,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.blocking = blocking
        self.locations = locations
        self.message = message
        self.title = title
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.blocking = try container.decode(Bool.self, forKey: .blocking)
        self.locations = try container.decode([AdContentReviewTagLocationsItem].self, forKey: .locations)
        self.message = try container.decode(String.self, forKey: .message)
        self.title = try container.decode(String.self, forKey: .title)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.blocking, forKey: .blocking)
        try container.encode(self.locations, forKey: .locations)
        try container.encode(self.message, forKey: .message)
        try container.encode(self.title, forKey: .title)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case blocking
        case locations
        case message
        case title
    }
}
import Foundation

public struct RecommendedActionSeoPage: Codable, Hashable, Sendable {
    /// Description of the page in search results. `null` when the page has none.
    public let description: Nullable<String>
    /// Main heading of the page. `null` when the page has none.
    public let heading: Nullable<String>
    /// Number of images on the page with no alt text.
    public let imagesMissingAlt: Int
    /// Title of the page in search results. `null` when the page has none.
    public let title: Nullable<String>
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        description: Nullable<String>,
        heading: Nullable<String>,
        imagesMissingAlt: Int,
        title: Nullable<String>,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.description = description
        self.heading = heading
        self.imagesMissingAlt = imagesMissingAlt
        self.title = title
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.description = try container.decode(Nullable<String>.self, forKey: .description)
        self.heading = try container.decode(Nullable<String>.self, forKey: .heading)
        self.imagesMissingAlt = try container.decode(Int.self, forKey: .imagesMissingAlt)
        self.title = try container.decode(Nullable<String>.self, forKey: .title)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.description, forKey: .description)
        try container.encode(self.heading, forKey: .heading)
        try container.encode(self.imagesMissingAlt, forKey: .imagesMissingAlt)
        try container.encode(self.title, forKey: .title)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case description
        case heading
        case imagesMissingAlt = "images_missing_alt"
        case title
    }
}
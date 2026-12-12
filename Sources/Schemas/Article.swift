import Foundation

public struct Article: Codable, Hashable, Sendable {
    public let attachments: [File]
    /// Content of the article, in Markdown. `null` when not set.
    public let body: Nullable<String>
    public let categories: [String]
    /// Name of the color for the article, for example `blue`. `null` when not set.
    public let color: Nullable<String>
    /// When the article was created, as an ISO 8601 timestamp.
    public let createdAt: String
    /// ID of the user who created the article, prefixed `user_`. `null` when an API key created it.
    public let createdByUserId: Nullable<String>
    /// Short summary of the article. `null` when not set.
    public let description: Nullable<String>
    /// ID of the experience that holds the article, prefixed `exp_`.
    public let experienceId: String
    /// Your own identifier for the article, such as its ID in another system. `null` when not set.
    public let externalId: Nullable<String>
    /// Name of the icon for the article, for example `book20`. `null` when not set.
    public let icon: Nullable<String>
    /// Article ID, prefixed `art_`.
    public let id: String
    public let links: [String]
    /// Image shown for the article. `null` when not set.
    public let thumbnail: Nullable<File>
    /// Title of the article.
    public let title: String
    /// When the article was last updated, as an ISO 8601 timestamp.
    public let updatedAt: String
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        attachments: [File],
        body: Nullable<String>,
        categories: [String],
        color: Nullable<String>,
        createdAt: String,
        createdByUserId: Nullable<String>,
        description: Nullable<String>,
        experienceId: String,
        externalId: Nullable<String>,
        icon: Nullable<String>,
        id: String,
        links: [String],
        thumbnail: Nullable<File>,
        title: String,
        updatedAt: String,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.attachments = attachments
        self.body = body
        self.categories = categories
        self.color = color
        self.createdAt = createdAt
        self.createdByUserId = createdByUserId
        self.description = description
        self.experienceId = experienceId
        self.externalId = externalId
        self.icon = icon
        self.id = id
        self.links = links
        self.thumbnail = thumbnail
        self.title = title
        self.updatedAt = updatedAt
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.attachments = try container.decode([File].self, forKey: .attachments)
        self.body = try container.decode(Nullable<String>.self, forKey: .body)
        self.categories = try container.decode([String].self, forKey: .categories)
        self.color = try container.decode(Nullable<String>.self, forKey: .color)
        self.createdAt = try container.decode(String.self, forKey: .createdAt)
        self.createdByUserId = try container.decode(Nullable<String>.self, forKey: .createdByUserId)
        self.description = try container.decode(Nullable<String>.self, forKey: .description)
        self.experienceId = try container.decode(String.self, forKey: .experienceId)
        self.externalId = try container.decode(Nullable<String>.self, forKey: .externalId)
        self.icon = try container.decode(Nullable<String>.self, forKey: .icon)
        self.id = try container.decode(String.self, forKey: .id)
        self.links = try container.decode([String].self, forKey: .links)
        self.thumbnail = try container.decode(Nullable<File>.self, forKey: .thumbnail)
        self.title = try container.decode(String.self, forKey: .title)
        self.updatedAt = try container.decode(String.self, forKey: .updatedAt)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.attachments, forKey: .attachments)
        try container.encode(self.body, forKey: .body)
        try container.encode(self.categories, forKey: .categories)
        try container.encode(self.color, forKey: .color)
        try container.encode(self.createdAt, forKey: .createdAt)
        try container.encode(self.createdByUserId, forKey: .createdByUserId)
        try container.encode(self.description, forKey: .description)
        try container.encode(self.experienceId, forKey: .experienceId)
        try container.encode(self.externalId, forKey: .externalId)
        try container.encode(self.icon, forKey: .icon)
        try container.encode(self.id, forKey: .id)
        try container.encode(self.links, forKey: .links)
        try container.encode(self.thumbnail, forKey: .thumbnail)
        try container.encode(self.title, forKey: .title)
        try container.encode(self.updatedAt, forKey: .updatedAt)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case attachments
        case body
        case categories
        case color
        case createdAt = "created_at"
        case createdByUserId = "created_by_user_id"
        case description
        case experienceId = "experience_id"
        case externalId = "external_id"
        case icon
        case id
        case links
        case thumbnail
        case title
        case updatedAt = "updated_at"
    }
}
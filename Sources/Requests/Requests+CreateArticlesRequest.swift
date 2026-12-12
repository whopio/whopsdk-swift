import Foundation

extension Requests {
    public struct CreateArticlesRequest: Codable, Hashable, Sendable {
        /// Files attached to the article, in display order. Each file must finish its upload first. Replaces the current list.
        public let attachments: Nullable<[CreateArticlesRequestAttachmentsItem]>?
        /// Content of the article, in Markdown. Send `null` to remove it.
        public let body: Nullable<String>?
        /// Names of the categories the article belongs to, in display order. Each name has 1 to 64 characters with no leading or trailing spaces, and is matched exactly. Replaces the current list. Send `null` or an empty list to remove all categories.
        public let categories: Nullable<[String]>?
        /// Name of the color for the article, for example `blue`. At most 32 characters.
        public let color: Nullable<String>?
        /// Short summary of the article, at most 1000 characters. Send `null` to remove it.
        public let description: Nullable<String>?
        /// ID of the experience to add the article to, prefixed `exp_`.
        public let experienceId: String
        /// Your own identifier for the article, such as its ID in another system. At most 255 characters, case-sensitive, and unique among the experience's articles. Find the article with `GET /articles?external_id=`. Setting one that another article in the experience has returns a `409`. Send `null` to remove it.
        public let externalId: Nullable<String>?
        /// Name of the icon for the article, for example `book20`. At most 64 characters.
        public let icon: Nullable<String>?
        /// HTTP or HTTPS URLs linked to the article, in display order. Each URL has at most 1024 characters. Replaces the current list. Send `null` or an empty list to remove all links.
        public let links: Nullable<[String]>?
        /// Image shown for the article. The file must be an image and must finish its upload first. Replaced as a whole. Send `null` to remove it.
        public let thumbnail: Nullable<CreateArticlesRequestThumbnail>?
        /// Title of the article, at most 255 characters.
        public let title: String
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            attachments: Nullable<[CreateArticlesRequestAttachmentsItem]>? = nil,
            body: Nullable<String>? = nil,
            categories: Nullable<[String]>? = nil,
            color: Nullable<String>? = nil,
            description: Nullable<String>? = nil,
            experienceId: String,
            externalId: Nullable<String>? = nil,
            icon: Nullable<String>? = nil,
            links: Nullable<[String]>? = nil,
            thumbnail: Nullable<CreateArticlesRequestThumbnail>? = nil,
            title: String,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.attachments = attachments
            self.body = body
            self.categories = categories
            self.color = color
            self.description = description
            self.experienceId = experienceId
            self.externalId = externalId
            self.icon = icon
            self.links = links
            self.thumbnail = thumbnail
            self.title = title
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.attachments = try container.decodeNullableIfPresent([CreateArticlesRequestAttachmentsItem].self, forKey: .attachments)
            self.body = try container.decodeNullableIfPresent(String.self, forKey: .body)
            self.categories = try container.decodeNullableIfPresent([String].self, forKey: .categories)
            self.color = try container.decodeNullableIfPresent(String.self, forKey: .color)
            self.description = try container.decodeNullableIfPresent(String.self, forKey: .description)
            self.experienceId = try container.decode(String.self, forKey: .experienceId)
            self.externalId = try container.decodeNullableIfPresent(String.self, forKey: .externalId)
            self.icon = try container.decodeNullableIfPresent(String.self, forKey: .icon)
            self.links = try container.decodeNullableIfPresent([String].self, forKey: .links)
            self.thumbnail = try container.decodeNullableIfPresent(CreateArticlesRequestThumbnail.self, forKey: .thumbnail)
            self.title = try container.decode(String.self, forKey: .title)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encodeNullableIfPresent(self.attachments, forKey: .attachments)
            try container.encodeNullableIfPresent(self.body, forKey: .body)
            try container.encodeNullableIfPresent(self.categories, forKey: .categories)
            try container.encodeNullableIfPresent(self.color, forKey: .color)
            try container.encodeNullableIfPresent(self.description, forKey: .description)
            try container.encode(self.experienceId, forKey: .experienceId)
            try container.encodeNullableIfPresent(self.externalId, forKey: .externalId)
            try container.encodeNullableIfPresent(self.icon, forKey: .icon)
            try container.encodeNullableIfPresent(self.links, forKey: .links)
            try container.encodeNullableIfPresent(self.thumbnail, forKey: .thumbnail)
            try container.encode(self.title, forKey: .title)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case attachments
            case body
            case categories
            case color
            case description
            case experienceId = "experience_id"
            case externalId = "external_id"
            case icon
            case links
            case thumbnail
            case title
        }
    }
}
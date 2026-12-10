import Foundation

/// The page on the web, or the screen in an app. Sizes are in logical pixels.
public struct EventInputPage: Codable, Hashable, Sendable {
    /// The height of all the content, including the part outside the visible window.
    public let contentHeight: Int?
    /// The width of all the content, including the part outside the visible window.
    public let contentWidth: Int?
    /// The URL of the previous page.
    public let referrerUrl: String?
    /// The title of the page.
    public let title: String?
    /// The full URL of the page, with the query string. Whop reads UTM parameters and ad click IDs from it.
    public let url: String?
    /// The route template of the page, with parameters in place of IDs, such as `/products/:id`. In an app, the name of the screen.
    public let urlTemplate: String?
    /// The height of the visible part of the window.
    public let viewportHeight: Int?
    /// The width of the visible part of the window.
    public let viewportWidth: Int?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        contentHeight: Int? = nil,
        contentWidth: Int? = nil,
        referrerUrl: String? = nil,
        title: String? = nil,
        url: String? = nil,
        urlTemplate: String? = nil,
        viewportHeight: Int? = nil,
        viewportWidth: Int? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.contentHeight = contentHeight
        self.contentWidth = contentWidth
        self.referrerUrl = referrerUrl
        self.title = title
        self.url = url
        self.urlTemplate = urlTemplate
        self.viewportHeight = viewportHeight
        self.viewportWidth = viewportWidth
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.contentHeight = try container.decodeIfPresent(Int.self, forKey: .contentHeight)
        self.contentWidth = try container.decodeIfPresent(Int.self, forKey: .contentWidth)
        self.referrerUrl = try container.decodeIfPresent(String.self, forKey: .referrerUrl)
        self.title = try container.decodeIfPresent(String.self, forKey: .title)
        self.url = try container.decodeIfPresent(String.self, forKey: .url)
        self.urlTemplate = try container.decodeIfPresent(String.self, forKey: .urlTemplate)
        self.viewportHeight = try container.decodeIfPresent(Int.self, forKey: .viewportHeight)
        self.viewportWidth = try container.decodeIfPresent(Int.self, forKey: .viewportWidth)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.contentHeight, forKey: .contentHeight)
        try container.encodeIfPresent(self.contentWidth, forKey: .contentWidth)
        try container.encodeIfPresent(self.referrerUrl, forKey: .referrerUrl)
        try container.encodeIfPresent(self.title, forKey: .title)
        try container.encodeIfPresent(self.url, forKey: .url)
        try container.encodeIfPresent(self.urlTemplate, forKey: .urlTemplate)
        try container.encodeIfPresent(self.viewportHeight, forKey: .viewportHeight)
        try container.encodeIfPresent(self.viewportWidth, forKey: .viewportWidth)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case contentHeight = "content_height"
        case contentWidth = "content_width"
        case referrerUrl = "referrer_url"
        case title
        case url
        case urlTemplate = "url_template"
        case viewportHeight = "viewport_height"
        case viewportWidth = "viewport_width"
    }
}
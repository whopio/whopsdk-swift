import Foundation

public struct RecommendedActionAdImagePreviewAd: Codable, Hashable, Sendable {
    /// Words shown under the image, such as `Meal plans that fit your week`.
    public let headline: String
    /// File ID of the ad's image, prefixed `file_`.
    public let imageId: String
    /// URL the ad's image loads from.
    public let imageUrl: String
    /// Sentence shown beside the image.
    public let primaryText: String
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        headline: String,
        imageId: String,
        imageUrl: String,
        primaryText: String,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.headline = headline
        self.imageId = imageId
        self.imageUrl = imageUrl
        self.primaryText = primaryText
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.headline = try container.decode(String.self, forKey: .headline)
        self.imageId = try container.decode(String.self, forKey: .imageId)
        self.imageUrl = try container.decode(String.self, forKey: .imageUrl)
        self.primaryText = try container.decode(String.self, forKey: .primaryText)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.headline, forKey: .headline)
        try container.encode(self.imageId, forKey: .imageId)
        try container.encode(self.imageUrl, forKey: .imageUrl)
        try container.encode(self.primaryText, forKey: .primaryText)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case headline
        case imageId = "image_id"
        case imageUrl = "image_url"
        case primaryText = "primary_text"
    }
}
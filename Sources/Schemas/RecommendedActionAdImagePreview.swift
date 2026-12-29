import Foundation

public struct RecommendedActionAdImagePreview: Codable, Hashable, Sendable {
    public let ads: [RecommendedActionAdImagePreviewAd]?
    /// Button on the ad.
    public let callToAction: RecommendedActionAdImagePreviewCallToAction
    /// Words shown under the image, such as `Meal plans that fit your week`.
    public let headline: String
    /// File ID of the ad's image, prefixed `file_`. Running the action creates an ad with this image.
    public let imageId: String
    /// URL the ad's image loads from.
    public let imageUrl: String
    /// Sentence shown beside the image.
    public let primaryText: String
    /// Page the ad links to.
    public let url: String
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        ads: [RecommendedActionAdImagePreviewAd]? = nil,
        callToAction: RecommendedActionAdImagePreviewCallToAction,
        headline: String,
        imageId: String,
        imageUrl: String,
        primaryText: String,
        url: String,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.ads = ads
        self.callToAction = callToAction
        self.headline = headline
        self.imageId = imageId
        self.imageUrl = imageUrl
        self.primaryText = primaryText
        self.url = url
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.ads = try container.decodeIfPresent([RecommendedActionAdImagePreviewAd].self, forKey: .ads)
        self.callToAction = try container.decode(RecommendedActionAdImagePreviewCallToAction.self, forKey: .callToAction)
        self.headline = try container.decode(String.self, forKey: .headline)
        self.imageId = try container.decode(String.self, forKey: .imageId)
        self.imageUrl = try container.decode(String.self, forKey: .imageUrl)
        self.primaryText = try container.decode(String.self, forKey: .primaryText)
        self.url = try container.decode(String.self, forKey: .url)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.ads, forKey: .ads)
        try container.encode(self.callToAction, forKey: .callToAction)
        try container.encode(self.headline, forKey: .headline)
        try container.encode(self.imageId, forKey: .imageId)
        try container.encode(self.imageUrl, forKey: .imageUrl)
        try container.encode(self.primaryText, forKey: .primaryText)
        try container.encode(self.url, forKey: .url)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case ads
        case callToAction = "call_to_action"
        case headline
        case imageId = "image_id"
        case imageUrl = "image_url"
        case primaryText = "primary_text"
        case url
    }
}
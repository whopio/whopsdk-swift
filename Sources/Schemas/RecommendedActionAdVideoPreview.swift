import Foundation

public struct RecommendedActionAdVideoPreview: Codable, Hashable, Sendable {
    /// Button on the ad.
    public let callToAction: RecommendedActionAdVideoPreviewCallToAction
    /// Words shown under the video, such as `Meal plans that fit your week`.
    public let headline: String
    /// Sentence shown beside the video.
    public let primaryText: String
    /// Page the ad links to.
    public let url: String
    /// File ID of the ad's video, prefixed `file_`. Running the action launches a new ad campaign with this video ad.
    public let videoId: String
    /// URL the ad's video plays from.
    public let videoUrl: String
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        callToAction: RecommendedActionAdVideoPreviewCallToAction,
        headline: String,
        primaryText: String,
        url: String,
        videoId: String,
        videoUrl: String,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.callToAction = callToAction
        self.headline = headline
        self.primaryText = primaryText
        self.url = url
        self.videoId = videoId
        self.videoUrl = videoUrl
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.callToAction = try container.decode(RecommendedActionAdVideoPreviewCallToAction.self, forKey: .callToAction)
        self.headline = try container.decode(String.self, forKey: .headline)
        self.primaryText = try container.decode(String.self, forKey: .primaryText)
        self.url = try container.decode(String.self, forKey: .url)
        self.videoId = try container.decode(String.self, forKey: .videoId)
        self.videoUrl = try container.decode(String.self, forKey: .videoUrl)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.callToAction, forKey: .callToAction)
        try container.encode(self.headline, forKey: .headline)
        try container.encode(self.primaryText, forKey: .primaryText)
        try container.encode(self.url, forKey: .url)
        try container.encode(self.videoId, forKey: .videoId)
        try container.encode(self.videoUrl, forKey: .videoUrl)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case callToAction = "call_to_action"
        case headline
        case primaryText = "primary_text"
        case url
        case videoId = "video_id"
        case videoUrl = "video_url"
    }
}
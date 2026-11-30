import Foundation

/// Makes a video ad: Whop writes the prompt, picks product photos, and adds a voiceover with captions. The video is 15 seconds at `720p` in 9:16. Video only. Can't be combined with `prompt`, `reference_media`, `duration_seconds` or `resolution`.
public struct GenerateMediaRequestAdVideo: Codable, Hashable, Sendable {
    /// An ad of the account, prefixed `ad_`. The video sells that ad's landing page and avoids what content review turned down in it. Omit it to sell the account's own products.
    public let adId: String?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        adId: String? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.adId = adId
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.adId = try container.decodeIfPresent(String.self, forKey: .adId)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.adId, forKey: .adId)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case adId = "ad_id"
    }
}
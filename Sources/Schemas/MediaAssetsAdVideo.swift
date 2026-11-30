import Foundation

public struct MediaAssetsAdVideo: Codable, Hashable, Sendable {
    /// The ad, prefixed `ad_`, whose landing page the video sells. `null` when the video sells the account's own products.
    public let adId: Nullable<String>
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        adId: Nullable<String>,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.adId = adId
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.adId = try container.decode(Nullable<String>.self, forKey: .adId)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.adId, forKey: .adId)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case adId = "ad_id"
    }
}
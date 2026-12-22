import Foundation

extension Requests {
    public struct DownloadAudiencesRequest: Codable, Hashable, Sendable {
        /// The claimed ad campaign ID, prefixed `adcamp_`.
        public let adCampaignId: String
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            adCampaignId: String,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.adCampaignId = adCampaignId
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.adCampaignId = try container.decode(String.self, forKey: .adCampaignId)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encode(self.adCampaignId, forKey: .adCampaignId)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case adCampaignId = "ad_campaign_id"
        }
    }
}
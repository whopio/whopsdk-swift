import Foundation

extension Requests {
    public struct UpdateAdsRequest: Codable, Hashable, Sendable {
        /// The call-to-action button shown on the ad.
        public let callToAction: UpdateAdsRequestCallToAction?
        /// The ad's creative assets. Each entry is an uploaded file id with an optional format. Omit format for the original asset. Replaces a live ad's creative. Entries with no format replace it with a carousel's ordered cards. Send an empty list to remove the creative.
        public let creatives: [UpdateAdsRequestCreativesItem]?
        /// The description shown on the ad.
        public let descriptions: [UpdateAdsRequestDescriptionsItem]?
        /// The headline shown on the ad.
        public let headlines: [UpdateAdsRequestHeadlinesItem]?
        /// An optional link to the live social post. Whop stores it and does not fetch the post. Send an empty string to clear it. The ad still needs its uploaded creative.
        public let postUrl: Nullable<String>?
        /// The primary text shown in the ad body. Several entries make text variations.
        public let primaryTexts: [UpdateAdsRequestPrimaryTextsItem]?
        /// Files that give context for the ad, such as product photos, brand guidelines, or example ads. Each file is at most 10 MB. Send PNG, JPEG, WebP, or GIF images, MP4 or MOV videos, PDFs, or plain text or markdown files. Replaces the ad's reference files. Send an empty list to remove them.
        public let referenceFiles: [UpdateAdsRequestReferenceFilesItem]?
        /// The display name of the ad.
        public let title: String?
        /// The URL the ad links to. Query parameters are merged into url_parameters, so the stored URL is always bare.
        public let url: String?
        /// Query parameters to append to the destination URL, keyed by parameter name. Merged with any query string on `url`. Whop adds its own click-attribution parameters; those are reserved, and setting one returns an error that names it.
        public let urlParameters: [String: JSONValue]?
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            callToAction: UpdateAdsRequestCallToAction? = nil,
            creatives: [UpdateAdsRequestCreativesItem]? = nil,
            descriptions: [UpdateAdsRequestDescriptionsItem]? = nil,
            headlines: [UpdateAdsRequestHeadlinesItem]? = nil,
            postUrl: Nullable<String>? = nil,
            primaryTexts: [UpdateAdsRequestPrimaryTextsItem]? = nil,
            referenceFiles: [UpdateAdsRequestReferenceFilesItem]? = nil,
            title: String? = nil,
            url: String? = nil,
            urlParameters: [String: JSONValue]? = nil,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.callToAction = callToAction
            self.creatives = creatives
            self.descriptions = descriptions
            self.headlines = headlines
            self.postUrl = postUrl
            self.primaryTexts = primaryTexts
            self.referenceFiles = referenceFiles
            self.title = title
            self.url = url
            self.urlParameters = urlParameters
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.callToAction = try container.decodeIfPresent(UpdateAdsRequestCallToAction.self, forKey: .callToAction)
            self.creatives = try container.decodeIfPresent([UpdateAdsRequestCreativesItem].self, forKey: .creatives)
            self.descriptions = try container.decodeIfPresent([UpdateAdsRequestDescriptionsItem].self, forKey: .descriptions)
            self.headlines = try container.decodeIfPresent([UpdateAdsRequestHeadlinesItem].self, forKey: .headlines)
            self.postUrl = try container.decodeNullableIfPresent(String.self, forKey: .postUrl)
            self.primaryTexts = try container.decodeIfPresent([UpdateAdsRequestPrimaryTextsItem].self, forKey: .primaryTexts)
            self.referenceFiles = try container.decodeIfPresent([UpdateAdsRequestReferenceFilesItem].self, forKey: .referenceFiles)
            self.title = try container.decodeIfPresent(String.self, forKey: .title)
            self.url = try container.decodeIfPresent(String.self, forKey: .url)
            self.urlParameters = try container.decodeIfPresent([String: JSONValue].self, forKey: .urlParameters)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encodeIfPresent(self.callToAction, forKey: .callToAction)
            try container.encodeIfPresent(self.creatives, forKey: .creatives)
            try container.encodeIfPresent(self.descriptions, forKey: .descriptions)
            try container.encodeIfPresent(self.headlines, forKey: .headlines)
            try container.encodeNullableIfPresent(self.postUrl, forKey: .postUrl)
            try container.encodeIfPresent(self.primaryTexts, forKey: .primaryTexts)
            try container.encodeIfPresent(self.referenceFiles, forKey: .referenceFiles)
            try container.encodeIfPresent(self.title, forKey: .title)
            try container.encodeIfPresent(self.url, forKey: .url)
            try container.encodeIfPresent(self.urlParameters, forKey: .urlParameters)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case callToAction = "call_to_action"
            case creatives
            case descriptions
            case headlines
            case postUrl = "post_url"
            case primaryTexts = "primary_texts"
            case referenceFiles = "reference_files"
            case title
            case url
            case urlParameters = "url_parameters"
        }
    }
}
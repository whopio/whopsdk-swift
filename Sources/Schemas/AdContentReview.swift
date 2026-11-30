import Foundation

public struct AdContentReview: Codable, Hashable, Sendable {
    /// Whether the ad is held back for a rule the review found on its website. Changing the website and rechecking it can clear the ad.
    public let blockedByWebsite: Bool
    /// `reviewed` once Whop content review finishes, `in_review` while it runs, `not_reviewed` when it never ran.
    public let status: AdContentReviewStatus
    public let tags: [AdContentReviewTag]
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        blockedByWebsite: Bool,
        status: AdContentReviewStatus,
        tags: [AdContentReviewTag],
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.blockedByWebsite = blockedByWebsite
        self.status = status
        self.tags = tags
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.blockedByWebsite = try container.decode(Bool.self, forKey: .blockedByWebsite)
        self.status = try container.decode(AdContentReviewStatus.self, forKey: .status)
        self.tags = try container.decode([AdContentReviewTag].self, forKey: .tags)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.blockedByWebsite, forKey: .blockedByWebsite)
        try container.encode(self.status, forKey: .status)
        try container.encode(self.tags, forKey: .tags)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case blockedByWebsite = "blocked_by_website"
        case status
        case tags
    }
}
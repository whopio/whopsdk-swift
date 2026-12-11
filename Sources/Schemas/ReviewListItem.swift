import Foundation

public struct ReviewListItem: Codable, Hashable, Sendable {
    public let attachments: [ReviewAttachment]
    /// When the review was created, as an ISO 8601 timestamp.
    public let createdAt: String
    /// The body text of the review containing the user's detailed feedback. Returns an empty string if no description was provided.
    public let description: Nullable<String>
    /// The unique identifier for the review.
    public let id: String
    /// When the reviewer first joined the product, as an ISO 8601 timestamp. Null if unknown.
    public let joinedAt: Nullable<String>
    /// Whether the reviewer paid for the product. Null if the payment status is unknown.
    public let paidForProduct: Nullable<Bool>
    /// Whether the account pinned this review to its store page.
    public let pinned: Bool
    /// When the review was published, as an ISO 8601 timestamp. Null if unknown.
    public let publishedAt: Nullable<String>
    /// The star rating given by the reviewer, from 1 to 5.
    public let stars: Int
    /// The moderation status of the review. Only published reviews are returned.
    public let status: ReviewListItemStatus
    /// A short summary title for the review. Null if the reviewer did not provide one.
    public let title: Nullable<String>
    /// When the review was last updated, as an ISO 8601 timestamp.
    public let updatedAt: String
    /// The user account of the person who wrote this review.
    public let user: ReviewUser
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        attachments: [ReviewAttachment],
        createdAt: String,
        description: Nullable<String>,
        id: String,
        joinedAt: Nullable<String>,
        paidForProduct: Nullable<Bool>,
        pinned: Bool,
        publishedAt: Nullable<String>,
        stars: Int,
        status: ReviewListItemStatus,
        title: Nullable<String>,
        updatedAt: String,
        user: ReviewUser,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.attachments = attachments
        self.createdAt = createdAt
        self.description = description
        self.id = id
        self.joinedAt = joinedAt
        self.paidForProduct = paidForProduct
        self.pinned = pinned
        self.publishedAt = publishedAt
        self.stars = stars
        self.status = status
        self.title = title
        self.updatedAt = updatedAt
        self.user = user
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.attachments = try container.decode([ReviewAttachment].self, forKey: .attachments)
        self.createdAt = try container.decode(String.self, forKey: .createdAt)
        self.description = try container.decode(Nullable<String>.self, forKey: .description)
        self.id = try container.decode(String.self, forKey: .id)
        self.joinedAt = try container.decode(Nullable<String>.self, forKey: .joinedAt)
        self.paidForProduct = try container.decode(Nullable<Bool>.self, forKey: .paidForProduct)
        self.pinned = try container.decode(Bool.self, forKey: .pinned)
        self.publishedAt = try container.decode(Nullable<String>.self, forKey: .publishedAt)
        self.stars = try container.decode(Int.self, forKey: .stars)
        self.status = try container.decode(ReviewListItemStatus.self, forKey: .status)
        self.title = try container.decode(Nullable<String>.self, forKey: .title)
        self.updatedAt = try container.decode(String.self, forKey: .updatedAt)
        self.user = try container.decode(ReviewUser.self, forKey: .user)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.attachments, forKey: .attachments)
        try container.encode(self.createdAt, forKey: .createdAt)
        try container.encode(self.description, forKey: .description)
        try container.encode(self.id, forKey: .id)
        try container.encode(self.joinedAt, forKey: .joinedAt)
        try container.encode(self.paidForProduct, forKey: .paidForProduct)
        try container.encode(self.pinned, forKey: .pinned)
        try container.encode(self.publishedAt, forKey: .publishedAt)
        try container.encode(self.stars, forKey: .stars)
        try container.encode(self.status, forKey: .status)
        try container.encode(self.title, forKey: .title)
        try container.encode(self.updatedAt, forKey: .updatedAt)
        try container.encode(self.user, forKey: .user)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case attachments
        case createdAt = "created_at"
        case description
        case id
        case joinedAt = "joined_at"
        case paidForProduct = "paid_for_product"
        case pinned
        case publishedAt = "published_at"
        case stars
        case status
        case title
        case updatedAt = "updated_at"
        case user
    }
}
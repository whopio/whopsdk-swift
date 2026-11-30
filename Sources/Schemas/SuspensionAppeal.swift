import Foundation

public struct SuspensionAppeal: Codable, Hashable, Sendable {
    public let accounts: [SuspensionAppealAccount]
    /// When the appeal was signed and submitted, as an ISO 8601 timestamp.
    public let createdAt: String
    /// When the decision was recorded, as an ISO 8601 timestamp.
    public let decidedAt: Nullable<String>
    /// The same value as `reviewer_note`.
    /// DEPRECATED: Use `reviewer_note` instead.
    public let externalReason: Nullable<String>
    /// The appeal ID, prefixed inrq_.
    public let id: String
    /// When Trust & Safety commits to a decision by, as an ISO 8601 timestamp.
    public let reviewDueAt: String
    /// The note the reviewer wrote to the appellant about the decision. `null` until the appeal is decided, when the reviewer wrote none, or when the appeal covers accounts the viewer can't see.
    public let reviewerNote: Nullable<String>
    /// The review outcome.
    public let status: SuspensionAppealStatus
    /// The suspended personal account (user_) or business (biz_) this appeal covers.
    public let subjectId: String
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        accounts: [SuspensionAppealAccount],
        createdAt: String,
        decidedAt: Nullable<String>,
        externalReason: Nullable<String>,
        id: String,
        reviewDueAt: String,
        reviewerNote: Nullable<String>,
        status: SuspensionAppealStatus,
        subjectId: String,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.accounts = accounts
        self.createdAt = createdAt
        self.decidedAt = decidedAt
        self.externalReason = externalReason
        self.id = id
        self.reviewDueAt = reviewDueAt
        self.reviewerNote = reviewerNote
        self.status = status
        self.subjectId = subjectId
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.accounts = try container.decode([SuspensionAppealAccount].self, forKey: .accounts)
        self.createdAt = try container.decode(String.self, forKey: .createdAt)
        self.decidedAt = try container.decode(Nullable<String>.self, forKey: .decidedAt)
        self.externalReason = try container.decode(Nullable<String>.self, forKey: .externalReason)
        self.id = try container.decode(String.self, forKey: .id)
        self.reviewDueAt = try container.decode(String.self, forKey: .reviewDueAt)
        self.reviewerNote = try container.decode(Nullable<String>.self, forKey: .reviewerNote)
        self.status = try container.decode(SuspensionAppealStatus.self, forKey: .status)
        self.subjectId = try container.decode(String.self, forKey: .subjectId)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.accounts, forKey: .accounts)
        try container.encode(self.createdAt, forKey: .createdAt)
        try container.encode(self.decidedAt, forKey: .decidedAt)
        try container.encode(self.externalReason, forKey: .externalReason)
        try container.encode(self.id, forKey: .id)
        try container.encode(self.reviewDueAt, forKey: .reviewDueAt)
        try container.encode(self.reviewerNote, forKey: .reviewerNote)
        try container.encode(self.status, forKey: .status)
        try container.encode(self.subjectId, forKey: .subjectId)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case accounts
        case createdAt = "created_at"
        case decidedAt = "decided_at"
        case externalReason = "external_reason"
        case id
        case reviewDueAt = "review_due_at"
        case reviewerNote = "reviewer_note"
        case status
        case subjectId = "subject_id"
    }
}
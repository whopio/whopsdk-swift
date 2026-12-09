import Foundation

public struct DomainPixelAudit: Codable, Hashable, Sendable {
    /// When the latest audit finished, as an ISO 8601 timestamp.
    public let checkedAt: String
    /// Step-by-step instructions for the AI assistant or developer that edits the site, with the code to add. `null` when there is nothing to fix.
    public let fixPrompt: Nullable<String>
    public let fixes: [DomainPixelAuditFix]
    /// What the latest audit found, in one plain sentence for the account's owner, with the account's own numbers.
    public let headline: Nullable<String>
    /// When checking the domain with `pixel_audit` can start a new audit, as an ISO 8601 timestamp. A site is audited at most once an hour. `null` when the next check can start one now.
    public let nextCheckAt: Nullable<String>
    public let pagesChecked: [String]
    public let recordings: [DomainPixelAuditRecording]
    /// Whether an audit is running now. `running`: a new audit is checking the site, and its result replaces this one when it finishes. `idle`: no audit is running.
    public let status: DomainPixelAuditStatus
    /// The result of the latest audit. `healthy`: tracking works on the pages checked. `issues_found`: the audit proved problems the account has to fix. `needs_review`: the audit found likely problems it could not prove.
    public let verdict: DomainPixelAuditVerdict
    /// The ID of the account's Whop website, prefixed `app_`, when the audit checked a page it serves. `null` when the checked pages are hosted elsewhere.
    public let whopWebsiteId: Nullable<String>
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        checkedAt: String,
        fixPrompt: Nullable<String>,
        fixes: [DomainPixelAuditFix],
        headline: Nullable<String>,
        nextCheckAt: Nullable<String>,
        pagesChecked: [String],
        recordings: [DomainPixelAuditRecording],
        status: DomainPixelAuditStatus,
        verdict: DomainPixelAuditVerdict,
        whopWebsiteId: Nullable<String>,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.checkedAt = checkedAt
        self.fixPrompt = fixPrompt
        self.fixes = fixes
        self.headline = headline
        self.nextCheckAt = nextCheckAt
        self.pagesChecked = pagesChecked
        self.recordings = recordings
        self.status = status
        self.verdict = verdict
        self.whopWebsiteId = whopWebsiteId
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.checkedAt = try container.decode(String.self, forKey: .checkedAt)
        self.fixPrompt = try container.decode(Nullable<String>.self, forKey: .fixPrompt)
        self.fixes = try container.decode([DomainPixelAuditFix].self, forKey: .fixes)
        self.headline = try container.decode(Nullable<String>.self, forKey: .headline)
        self.nextCheckAt = try container.decode(Nullable<String>.self, forKey: .nextCheckAt)
        self.pagesChecked = try container.decode([String].self, forKey: .pagesChecked)
        self.recordings = try container.decode([DomainPixelAuditRecording].self, forKey: .recordings)
        self.status = try container.decode(DomainPixelAuditStatus.self, forKey: .status)
        self.verdict = try container.decode(DomainPixelAuditVerdict.self, forKey: .verdict)
        self.whopWebsiteId = try container.decode(Nullable<String>.self, forKey: .whopWebsiteId)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.checkedAt, forKey: .checkedAt)
        try container.encode(self.fixPrompt, forKey: .fixPrompt)
        try container.encode(self.fixes, forKey: .fixes)
        try container.encode(self.headline, forKey: .headline)
        try container.encode(self.nextCheckAt, forKey: .nextCheckAt)
        try container.encode(self.pagesChecked, forKey: .pagesChecked)
        try container.encode(self.recordings, forKey: .recordings)
        try container.encode(self.status, forKey: .status)
        try container.encode(self.verdict, forKey: .verdict)
        try container.encode(self.whopWebsiteId, forKey: .whopWebsiteId)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case checkedAt = "checked_at"
        case fixPrompt = "fix_prompt"
        case fixes
        case headline
        case nextCheckAt = "next_check_at"
        case pagesChecked = "pages_checked"
        case recordings
        case status
        case verdict
        case whopWebsiteId = "whop_website_id"
    }
}
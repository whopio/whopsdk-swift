import Foundation

public struct DomainPixelAuditFix: Codable, Hashable, Sendable {
    /// The change in the ads dashboard that makes the whole fix in one click, while it still applies to the account's campaigns. `null` when the fix is on the site, needs more than one change, or you can't read the account's ad campaigns.
    public let action: Nullable<DomainPixelAuditFixAction>
    public let campaignIds: [String]
    /// Whether the account's campaigns already have the change `action` makes: the daily budget is the recommended amount, or the ad group is paused. A done fix has no `action`. `false` when you can't read the account's ad campaigns.
    public let done: Bool
    public let kinds: [DomainPixelAuditFixKindsItem]
    /// The last day those campaigns spent, as an ISO 8601 date. `null` when they spent nothing in the last 30 days.
    public let lastSpendDate: Nullable<String>
    /// The recording that shows the problem, from `recordings`. `null` when no recording shows it.
    public let recordingId: Nullable<String>
    /// How many seconds into that recording the problem shows.
    public let recordingSeconds: Nullable<Double>
    /// A CSS selector for the element at fault on the recorded page, when there is one.
    public let selector: Nullable<String>
    /// What goes wrong and how big it is, in one plain sentence with the account's own numbers.
    public let sentence: String
    /// What the campaigns this problem costs spent in the last 30 days. `null` when it costs no campaign.
    public let spend: Nullable<Money>
    /// The problem in a few plain words.
    public let title: String
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        action: Nullable<DomainPixelAuditFixAction>,
        campaignIds: [String],
        done: Bool,
        kinds: [DomainPixelAuditFixKindsItem],
        lastSpendDate: Nullable<String>,
        recordingId: Nullable<String>,
        recordingSeconds: Nullable<Double>,
        selector: Nullable<String>,
        sentence: String,
        spend: Nullable<Money>,
        title: String,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.action = action
        self.campaignIds = campaignIds
        self.done = done
        self.kinds = kinds
        self.lastSpendDate = lastSpendDate
        self.recordingId = recordingId
        self.recordingSeconds = recordingSeconds
        self.selector = selector
        self.sentence = sentence
        self.spend = spend
        self.title = title
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.action = try container.decode(Nullable<DomainPixelAuditFixAction>.self, forKey: .action)
        self.campaignIds = try container.decode([String].self, forKey: .campaignIds)
        self.done = try container.decode(Bool.self, forKey: .done)
        self.kinds = try container.decode([DomainPixelAuditFixKindsItem].self, forKey: .kinds)
        self.lastSpendDate = try container.decode(Nullable<String>.self, forKey: .lastSpendDate)
        self.recordingId = try container.decode(Nullable<String>.self, forKey: .recordingId)
        self.recordingSeconds = try container.decode(Nullable<Double>.self, forKey: .recordingSeconds)
        self.selector = try container.decode(Nullable<String>.self, forKey: .selector)
        self.sentence = try container.decode(String.self, forKey: .sentence)
        self.spend = try container.decode(Nullable<Money>.self, forKey: .spend)
        self.title = try container.decode(String.self, forKey: .title)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.action, forKey: .action)
        try container.encode(self.campaignIds, forKey: .campaignIds)
        try container.encode(self.done, forKey: .done)
        try container.encode(self.kinds, forKey: .kinds)
        try container.encode(self.lastSpendDate, forKey: .lastSpendDate)
        try container.encode(self.recordingId, forKey: .recordingId)
        try container.encode(self.recordingSeconds, forKey: .recordingSeconds)
        try container.encode(self.selector, forKey: .selector)
        try container.encode(self.sentence, forKey: .sentence)
        try container.encode(self.spend, forKey: .spend)
        try container.encode(self.title, forKey: .title)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case action
        case campaignIds = "campaign_ids"
        case done
        case kinds
        case lastSpendDate = "last_spend_date"
        case recordingId = "recording_id"
        case recordingSeconds = "recording_seconds"
        case selector
        case sentence
        case spend
        case title
    }
}
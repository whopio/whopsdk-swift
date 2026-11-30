import Foundation

public struct SuspensionAppealSubject: Codable, Hashable, Sendable {
    /// The appeal already filed for this suspension, if any.
    public let appeal: Nullable<SuspensionAppeal>
    /// The last moment an appeal for this suspension is accepted, as an ISO 8601 timestamp.
    public let appealDeadline: Nullable<String>
    /// The personal account email or business name shown to the appellant.
    public let displayName: Nullable<String>
    /// Whether a new appeal can be filed for this suspension.
    public let eligible: Bool
    /// What happens to the account's balance during this suspension, written for the account holder in the request's locale. `null` when the account is not suspended, has no balance record, or its balance is not blocked.
    public let fundsExplanation: Nullable<String>
    /// When this suspended account can pay out its balance to its own payout method, as an ISO 8601 timestamp. A dispute can move it later, and a past value means it already can. `null` when the account is not suspended, has no balance record, or its suspension holds the balance.
    public let fundsReleaseAt: Nullable<String>
    /// The suspended personal account (user_) or business (biz_).
    public let id: String
    /// Why a new appeal cannot be filed, or null when eligible.
    public let ineligibleReason: Nullable<SuspensionAppealSubjectIneligibleReason>
    /// The platform that operates the business and asked for the suspension. `null` unless the code is `platform_request` and the platform is still active.
    public let platformName: Nullable<String>
    /// When the current suspension began, as an ISO 8601 timestamp.
    public let suspendedAt: Nullable<String>
    /// Why the account was suspended. `null` when the suspension has no current code.
    public let suspensionCode: Nullable<SuspensionAppealSubjectSuspensionCode>
    /// Where the account holder's sanctioned location is, as an ISO 3166-1 alpha-2 code. `UA` means one of the sanctioned regions of Ukraine, not the whole country. Null unless the code is `sanctions` and that location is sanctioned.
    public let suspensionCountry: Nullable<String>
    /// Why the account was suspended, as one sentence written for the account holder in the request's locale. `null` when the account is not suspended. Also `null` for a personal account that has no current `suspension_code` but has a reason on file.
    public let suspensionExplanation: Nullable<String>
    /// The same sentence as `suspension_explanation`, with each link kept as Markdown, such as `[community guidelines](https://whop.com/guidelines)`. `null` when `suspension_explanation` is `null`.
    public let suspensionExplanationMarkdown: Nullable<String>
    /// Sentence shown to the account holder for this suspension, such as `We cannot support your business due to fraudulent activity.` It is in the request's locale. A personal account suspended without a current `suspension_code` can show the reason it was given at the time. `null` when the account is not suspended.
    public let suspensionReason: Nullable<String>
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        appeal: Nullable<SuspensionAppeal>,
        appealDeadline: Nullable<String>,
        displayName: Nullable<String>,
        eligible: Bool,
        fundsExplanation: Nullable<String>,
        fundsReleaseAt: Nullable<String>,
        id: String,
        ineligibleReason: Nullable<SuspensionAppealSubjectIneligibleReason>,
        platformName: Nullable<String>,
        suspendedAt: Nullable<String>,
        suspensionCode: Nullable<SuspensionAppealSubjectSuspensionCode>,
        suspensionCountry: Nullable<String>,
        suspensionExplanation: Nullable<String>,
        suspensionExplanationMarkdown: Nullable<String>,
        suspensionReason: Nullable<String>,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.appeal = appeal
        self.appealDeadline = appealDeadline
        self.displayName = displayName
        self.eligible = eligible
        self.fundsExplanation = fundsExplanation
        self.fundsReleaseAt = fundsReleaseAt
        self.id = id
        self.ineligibleReason = ineligibleReason
        self.platformName = platformName
        self.suspendedAt = suspendedAt
        self.suspensionCode = suspensionCode
        self.suspensionCountry = suspensionCountry
        self.suspensionExplanation = suspensionExplanation
        self.suspensionExplanationMarkdown = suspensionExplanationMarkdown
        self.suspensionReason = suspensionReason
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.appeal = try container.decode(Nullable<SuspensionAppeal>.self, forKey: .appeal)
        self.appealDeadline = try container.decode(Nullable<String>.self, forKey: .appealDeadline)
        self.displayName = try container.decode(Nullable<String>.self, forKey: .displayName)
        self.eligible = try container.decode(Bool.self, forKey: .eligible)
        self.fundsExplanation = try container.decode(Nullable<String>.self, forKey: .fundsExplanation)
        self.fundsReleaseAt = try container.decode(Nullable<String>.self, forKey: .fundsReleaseAt)
        self.id = try container.decode(String.self, forKey: .id)
        self.ineligibleReason = try container.decode(Nullable<SuspensionAppealSubjectIneligibleReason>.self, forKey: .ineligibleReason)
        self.platformName = try container.decode(Nullable<String>.self, forKey: .platformName)
        self.suspendedAt = try container.decode(Nullable<String>.self, forKey: .suspendedAt)
        self.suspensionCode = try container.decode(Nullable<SuspensionAppealSubjectSuspensionCode>.self, forKey: .suspensionCode)
        self.suspensionCountry = try container.decode(Nullable<String>.self, forKey: .suspensionCountry)
        self.suspensionExplanation = try container.decode(Nullable<String>.self, forKey: .suspensionExplanation)
        self.suspensionExplanationMarkdown = try container.decode(Nullable<String>.self, forKey: .suspensionExplanationMarkdown)
        self.suspensionReason = try container.decode(Nullable<String>.self, forKey: .suspensionReason)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.appeal, forKey: .appeal)
        try container.encode(self.appealDeadline, forKey: .appealDeadline)
        try container.encode(self.displayName, forKey: .displayName)
        try container.encode(self.eligible, forKey: .eligible)
        try container.encode(self.fundsExplanation, forKey: .fundsExplanation)
        try container.encode(self.fundsReleaseAt, forKey: .fundsReleaseAt)
        try container.encode(self.id, forKey: .id)
        try container.encode(self.ineligibleReason, forKey: .ineligibleReason)
        try container.encode(self.platformName, forKey: .platformName)
        try container.encode(self.suspendedAt, forKey: .suspendedAt)
        try container.encode(self.suspensionCode, forKey: .suspensionCode)
        try container.encode(self.suspensionCountry, forKey: .suspensionCountry)
        try container.encode(self.suspensionExplanation, forKey: .suspensionExplanation)
        try container.encode(self.suspensionExplanationMarkdown, forKey: .suspensionExplanationMarkdown)
        try container.encode(self.suspensionReason, forKey: .suspensionReason)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case appeal
        case appealDeadline = "appeal_deadline"
        case displayName = "display_name"
        case eligible
        case fundsExplanation = "funds_explanation"
        case fundsReleaseAt = "funds_release_at"
        case id
        case ineligibleReason = "ineligible_reason"
        case platformName = "platform_name"
        case suspendedAt = "suspended_at"
        case suspensionCode = "suspension_code"
        case suspensionCountry = "suspension_country"
        case suspensionExplanation = "suspension_explanation"
        case suspensionExplanationMarkdown = "suspension_explanation_markdown"
        case suspensionReason = "suspension_reason"
    }
}
import Foundation

public struct EconomicIntelligence: Codable, Hashable, Sendable {
    /// ID of the account this recommendation is for, prefixed `biz_`.
    public let accountId: String
    /// Type of action recommended, or `null` when no type is assigned. New values may be added; handle unknown types gracefully.
    public let actionType: Nullable<String>
    /// When the recommendation was created, as an ISO 8601 timestamp.
    public let createdAt: String
    /// When the recommendation was carried out, as an ISO 8601 timestamp, or `null` if it has not been.
    public let executedAt: Nullable<String>
    /// Recommendation ID, prefixed `reca_`.
    public let id: String
    /// Evidence and metrics supporting the recommendation, or `null` when no reasoning was provided.
    public let reasoning: Nullable<String>
    /// Where to view what the run produced, such as the published website or created product, or `null` when there is nothing to view.
    public let resultUrl: Nullable<String>
    /// The user who started the run, prefixed `user_`, or `null` if it has not run or was started without a user, such as with an API key.
    public let runByUserId: Nullable<String>
    /// When the run ended, whether executed or incomplete, as an ISO 8601 timestamp, or `null` if it has not ended.
    public let runEndedAt: Nullable<String>
    /// When the run started, as an ISO 8601 timestamp, or `null` if it has not run.
    public let runStartedAt: Nullable<String>
    /// `queued` waits for generation. `pending` is being generated or prepared. `ready` can run. `running` is sending its API calls. `executed` was carried out. `incomplete` ended before it was carried out. `superseded` was rejected or replaced.
    public let status: EconomicIntelligenceStatus
    /// When the recommendation was rejected or replaced, as an ISO 8601 timestamp, or `null` if neither has occurred.
    public let supersededAt: Nullable<String>
    /// Recommended action and its expected benefit, or `null` until generated.
    public let title: Nullable<String>
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        accountId: String,
        actionType: Nullable<String>,
        createdAt: String,
        executedAt: Nullable<String>,
        id: String,
        reasoning: Nullable<String>,
        resultUrl: Nullable<String>,
        runByUserId: Nullable<String>,
        runEndedAt: Nullable<String>,
        runStartedAt: Nullable<String>,
        status: EconomicIntelligenceStatus,
        supersededAt: Nullable<String>,
        title: Nullable<String>,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.accountId = accountId
        self.actionType = actionType
        self.createdAt = createdAt
        self.executedAt = executedAt
        self.id = id
        self.reasoning = reasoning
        self.resultUrl = resultUrl
        self.runByUserId = runByUserId
        self.runEndedAt = runEndedAt
        self.runStartedAt = runStartedAt
        self.status = status
        self.supersededAt = supersededAt
        self.title = title
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.accountId = try container.decode(String.self, forKey: .accountId)
        self.actionType = try container.decode(Nullable<String>.self, forKey: .actionType)
        self.createdAt = try container.decode(String.self, forKey: .createdAt)
        self.executedAt = try container.decode(Nullable<String>.self, forKey: .executedAt)
        self.id = try container.decode(String.self, forKey: .id)
        self.reasoning = try container.decode(Nullable<String>.self, forKey: .reasoning)
        self.resultUrl = try container.decode(Nullable<String>.self, forKey: .resultUrl)
        self.runByUserId = try container.decode(Nullable<String>.self, forKey: .runByUserId)
        self.runEndedAt = try container.decode(Nullable<String>.self, forKey: .runEndedAt)
        self.runStartedAt = try container.decode(Nullable<String>.self, forKey: .runStartedAt)
        self.status = try container.decode(EconomicIntelligenceStatus.self, forKey: .status)
        self.supersededAt = try container.decode(Nullable<String>.self, forKey: .supersededAt)
        self.title = try container.decode(Nullable<String>.self, forKey: .title)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.accountId, forKey: .accountId)
        try container.encode(self.actionType, forKey: .actionType)
        try container.encode(self.createdAt, forKey: .createdAt)
        try container.encode(self.executedAt, forKey: .executedAt)
        try container.encode(self.id, forKey: .id)
        try container.encode(self.reasoning, forKey: .reasoning)
        try container.encode(self.resultUrl, forKey: .resultUrl)
        try container.encode(self.runByUserId, forKey: .runByUserId)
        try container.encode(self.runEndedAt, forKey: .runEndedAt)
        try container.encode(self.runStartedAt, forKey: .runStartedAt)
        try container.encode(self.status, forKey: .status)
        try container.encode(self.supersededAt, forKey: .supersededAt)
        try container.encode(self.title, forKey: .title)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case accountId = "account_id"
        case actionType = "action_type"
        case createdAt = "created_at"
        case executedAt = "executed_at"
        case id
        case reasoning
        case resultUrl = "result_url"
        case runByUserId = "run_by_user_id"
        case runEndedAt = "run_ended_at"
        case runStartedAt = "run_started_at"
        case status
        case supersededAt = "superseded_at"
        case title
    }
}
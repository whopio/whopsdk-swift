import Foundation

public struct RecommendedAction: Codable, Hashable, Sendable {
    /// The account the action is for, prefixed `biz_`.
    public let accountId: String
    /// When the action was created, as an ISO 8601 timestamp.
    public let createdAt: String
    /// The experiment measuring the action's outcome, prefixed `expt_`. `null` when there is none.
    public let experimentId: Nullable<String>
    /// Recommended action ID, prefixed `reca_`.
    public let id: String
    /// The change the action makes when it runs, to show before running it. A website change has `app_id`, a checkout change `plan_id`, an email `html`, a video ad `video_url`, an image ad `image_url` and an ad group switching what it optimizes for `previous_conversion_event`. New shapes can be added, so skip a preview you do not recognize. `null` while the action is `preparing`, or when the action has nothing to show.
    public let preview: Nullable<RecommendedActionPreview>
    /// Why Whop recommends the action, written for the account owner.
    public let reasoning: String
    /// The user who ran the action, prefixed `user_`. `null` until the action runs.
    public let runByUserId: Nullable<String>
    /// When the run ended, as an ISO 8601 timestamp. `null` until the run ends.
    public let runEndedAt: Nullable<String>
    /// When the run started, as an ISO 8601 timestamp. `null` until the action runs.
    public let runStartedAt: Nullable<String>
    /// Where the action is. `preparing` while its work is built, and it cannot run yet. `ready` when it can run. `running` while its steps are sent. `executed` when every step succeeded. `failed` when the run ended before every step succeeded. `dismissed` when the owner chose not to run it. `superseded` when Whop retired it, such as for a newer action.
    public let status: RecommendedActionStatus
    public let targetStats: [RecommendedActionStat]
    /// What the action does, written for the account owner.
    public let title: String
    /// What kind of change the action makes. New values can be added, so skip an action whose type you do not know.
    public let type: RecommendedActionType
    /// When the action was last updated, as an ISO 8601 timestamp.
    public let updatedAt: String
    /// The API calls the action makes when it runs. `null` while the action is `preparing`, when it was retired before that finished, or when it has no steps.
    public let workflow: Nullable<RecommendedActionWorkflow>
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        accountId: String,
        createdAt: String,
        experimentId: Nullable<String>,
        id: String,
        preview: Nullable<RecommendedActionPreview>,
        reasoning: String,
        runByUserId: Nullable<String>,
        runEndedAt: Nullable<String>,
        runStartedAt: Nullable<String>,
        status: RecommendedActionStatus,
        targetStats: [RecommendedActionStat],
        title: String,
        type: RecommendedActionType,
        updatedAt: String,
        workflow: Nullable<RecommendedActionWorkflow>,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.accountId = accountId
        self.createdAt = createdAt
        self.experimentId = experimentId
        self.id = id
        self.preview = preview
        self.reasoning = reasoning
        self.runByUserId = runByUserId
        self.runEndedAt = runEndedAt
        self.runStartedAt = runStartedAt
        self.status = status
        self.targetStats = targetStats
        self.title = title
        self.type = type
        self.updatedAt = updatedAt
        self.workflow = workflow
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.accountId = try container.decode(String.self, forKey: .accountId)
        self.createdAt = try container.decode(String.self, forKey: .createdAt)
        self.experimentId = try container.decode(Nullable<String>.self, forKey: .experimentId)
        self.id = try container.decode(String.self, forKey: .id)
        self.preview = try container.decode(Nullable<RecommendedActionPreview>.self, forKey: .preview)
        self.reasoning = try container.decode(String.self, forKey: .reasoning)
        self.runByUserId = try container.decode(Nullable<String>.self, forKey: .runByUserId)
        self.runEndedAt = try container.decode(Nullable<String>.self, forKey: .runEndedAt)
        self.runStartedAt = try container.decode(Nullable<String>.self, forKey: .runStartedAt)
        self.status = try container.decode(RecommendedActionStatus.self, forKey: .status)
        self.targetStats = try container.decode([RecommendedActionStat].self, forKey: .targetStats)
        self.title = try container.decode(String.self, forKey: .title)
        self.type = try container.decode(RecommendedActionType.self, forKey: .type)
        self.updatedAt = try container.decode(String.self, forKey: .updatedAt)
        self.workflow = try container.decode(Nullable<RecommendedActionWorkflow>.self, forKey: .workflow)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.accountId, forKey: .accountId)
        try container.encode(self.createdAt, forKey: .createdAt)
        try container.encode(self.experimentId, forKey: .experimentId)
        try container.encode(self.id, forKey: .id)
        try container.encode(self.preview, forKey: .preview)
        try container.encode(self.reasoning, forKey: .reasoning)
        try container.encode(self.runByUserId, forKey: .runByUserId)
        try container.encode(self.runEndedAt, forKey: .runEndedAt)
        try container.encode(self.runStartedAt, forKey: .runStartedAt)
        try container.encode(self.status, forKey: .status)
        try container.encode(self.targetStats, forKey: .targetStats)
        try container.encode(self.title, forKey: .title)
        try container.encode(self.type, forKey: .type)
        try container.encode(self.updatedAt, forKey: .updatedAt)
        try container.encode(self.workflow, forKey: .workflow)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case accountId = "account_id"
        case createdAt = "created_at"
        case experimentId = "experiment_id"
        case id
        case preview
        case reasoning
        case runByUserId = "run_by_user_id"
        case runEndedAt = "run_ended_at"
        case runStartedAt = "run_started_at"
        case status
        case targetStats = "target_stats"
        case title
        case type
        case updatedAt = "updated_at"
        case workflow
    }
}
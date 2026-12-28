import Foundation

public struct Livestream: Codable, Hashable, Sendable {
    /// ID of the bounty submission this livestream records proof for. `null` for a regular livestream.
    public let bountySubmissionId: Nullable<String>
    /// When the livestream was created, as an ISO 8601 timestamp.
    public let createdAt: String
    /// When the livestream ended, as an ISO 8601 timestamp. `null` while it is live or before it starts.
    public let endedAt: Nullable<String>
    /// ID of the livestreams experience the livestream is in, prefixed `exp_`. `null` when the experience no longer exists.
    public let experienceId: Nullable<String>
    /// User who hosts the livestream. `null` when the host account no longer exists.
    public let host: Nullable<UserSummary>
    /// Livestream ID, prefixed `lfeed_`.
    public let id: String
    /// Whether viewers can send live reactions, the emoji that float over the video.
    public let liveReactionsEnabled: Bool
    /// When members can start waiting for a scheduled livestream and the host can start it, as an ISO 8601 timestamp. `null` when the livestream was not scheduled.
    public let opensAt: Nullable<String>
    /// When the recording was pinned or last moved, as an ISO 8601 timestamp. Pinned livestreams are ordered by it, newest first. `null` when not pinned.
    public let pinnedAt: Nullable<String>
    /// Top moments AI picked from chat, and chat activity. Only `retrieve` returns it.
    public let recap: LivestreamRecap?
    /// When the recording's first frame was captured, as an ISO 8601 timestamp. Offsets into the recording count from here, not from `started_at`. `null` until recording starts.
    public let recordingStartedAt: Nullable<String>
    /// State of the recording. `null` when the livestream was not recorded.
    public let recordingStatus: Nullable<LivestreamRecordingStatus>
    /// A temporary link to the recording's video file. Retrieve the livestream again for a fresh link. `null` until the recording is ready, when it was deleted, or when it is still processing three hours after the livestream ended.
    public let recordingUrl: Nullable<String>
    /// When the host plans to go live, as an ISO 8601 timestamp. `null` when the livestream was not scheduled.
    public let scheduledAt: Nullable<String>
    /// When the livestream went live, as an ISO 8601 timestamp. `null` before it starts.
    public let startedAt: Nullable<String>
    /// Where the livestream is in its lifecycle. `scheduled` until the host goes live, `live` while it streams, and `ended` after. A scheduled livestream that does not start within an hour of `scheduled_at` is deleted.
    public let status: LivestreamStatus
    /// A temporary link to a still frame from the livestream. `null` when none was captured.
    public let thumbnailUrl: Nullable<String>
    /// Display title of the livestream. `Untitled Livestream` when the host did not set one.
    public let title: String
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        bountySubmissionId: Nullable<String>,
        createdAt: String,
        endedAt: Nullable<String>,
        experienceId: Nullable<String>,
        host: Nullable<UserSummary>,
        id: String,
        liveReactionsEnabled: Bool,
        opensAt: Nullable<String>,
        pinnedAt: Nullable<String>,
        recap: LivestreamRecap? = nil,
        recordingStartedAt: Nullable<String>,
        recordingStatus: Nullable<LivestreamRecordingStatus>,
        recordingUrl: Nullable<String>,
        scheduledAt: Nullable<String>,
        startedAt: Nullable<String>,
        status: LivestreamStatus,
        thumbnailUrl: Nullable<String>,
        title: String,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.bountySubmissionId = bountySubmissionId
        self.createdAt = createdAt
        self.endedAt = endedAt
        self.experienceId = experienceId
        self.host = host
        self.id = id
        self.liveReactionsEnabled = liveReactionsEnabled
        self.opensAt = opensAt
        self.pinnedAt = pinnedAt
        self.recap = recap
        self.recordingStartedAt = recordingStartedAt
        self.recordingStatus = recordingStatus
        self.recordingUrl = recordingUrl
        self.scheduledAt = scheduledAt
        self.startedAt = startedAt
        self.status = status
        self.thumbnailUrl = thumbnailUrl
        self.title = title
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.bountySubmissionId = try container.decode(Nullable<String>.self, forKey: .bountySubmissionId)
        self.createdAt = try container.decode(String.self, forKey: .createdAt)
        self.endedAt = try container.decode(Nullable<String>.self, forKey: .endedAt)
        self.experienceId = try container.decode(Nullable<String>.self, forKey: .experienceId)
        self.host = try container.decode(Nullable<UserSummary>.self, forKey: .host)
        self.id = try container.decode(String.self, forKey: .id)
        self.liveReactionsEnabled = try container.decode(Bool.self, forKey: .liveReactionsEnabled)
        self.opensAt = try container.decode(Nullable<String>.self, forKey: .opensAt)
        self.pinnedAt = try container.decode(Nullable<String>.self, forKey: .pinnedAt)
        self.recap = try container.decodeIfPresent(LivestreamRecap.self, forKey: .recap)
        self.recordingStartedAt = try container.decode(Nullable<String>.self, forKey: .recordingStartedAt)
        self.recordingStatus = try container.decode(Nullable<LivestreamRecordingStatus>.self, forKey: .recordingStatus)
        self.recordingUrl = try container.decode(Nullable<String>.self, forKey: .recordingUrl)
        self.scheduledAt = try container.decode(Nullable<String>.self, forKey: .scheduledAt)
        self.startedAt = try container.decode(Nullable<String>.self, forKey: .startedAt)
        self.status = try container.decode(LivestreamStatus.self, forKey: .status)
        self.thumbnailUrl = try container.decode(Nullable<String>.self, forKey: .thumbnailUrl)
        self.title = try container.decode(String.self, forKey: .title)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.bountySubmissionId, forKey: .bountySubmissionId)
        try container.encode(self.createdAt, forKey: .createdAt)
        try container.encode(self.endedAt, forKey: .endedAt)
        try container.encode(self.experienceId, forKey: .experienceId)
        try container.encode(self.host, forKey: .host)
        try container.encode(self.id, forKey: .id)
        try container.encode(self.liveReactionsEnabled, forKey: .liveReactionsEnabled)
        try container.encode(self.opensAt, forKey: .opensAt)
        try container.encode(self.pinnedAt, forKey: .pinnedAt)
        try container.encodeIfPresent(self.recap, forKey: .recap)
        try container.encode(self.recordingStartedAt, forKey: .recordingStartedAt)
        try container.encode(self.recordingStatus, forKey: .recordingStatus)
        try container.encode(self.recordingUrl, forKey: .recordingUrl)
        try container.encode(self.scheduledAt, forKey: .scheduledAt)
        try container.encode(self.startedAt, forKey: .startedAt)
        try container.encode(self.status, forKey: .status)
        try container.encode(self.thumbnailUrl, forKey: .thumbnailUrl)
        try container.encode(self.title, forKey: .title)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case bountySubmissionId = "bounty_submission_id"
        case createdAt = "created_at"
        case endedAt = "ended_at"
        case experienceId = "experience_id"
        case host
        case id
        case liveReactionsEnabled = "live_reactions_enabled"
        case opensAt = "opens_at"
        case pinnedAt = "pinned_at"
        case recap
        case recordingStartedAt = "recording_started_at"
        case recordingStatus = "recording_status"
        case recordingUrl = "recording_url"
        case scheduledAt = "scheduled_at"
        case startedAt = "started_at"
        case status
        case thumbnailUrl = "thumbnail_url"
        case title
    }
}
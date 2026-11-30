import Foundation

public struct ResultsExperimentsResponse: Codable, Hashable, Sendable {
    /// One sentence that states what the readings show. `null` until a reading exists.
    public let conclusion: Nullable<String>?
    /// When the experiment concluded, as an ISO 8601 timestamp. `null` while still active.
    public let endedAt: Nullable<String>?
    /// The experiment's flag_key.
    public let flagKey: String
    /// Start of the reporting window, as an ISO 8601 date.
    public let from: Nullable<String>?
    /// Display name.
    public let name: String
    /// The metric of the reading the experiment is judged on, one of the `metric` values in `stats`.
    public let primaryStat: Nullable<String>?
    /// When the experiment began, as an ISO 8601 timestamp.
    public let startedAt: Nullable<String>?
    /// One reading per target stat, with the arms it was read on. `null` when there are none.
    public let stats: Nullable<[ExperimentReading]>?
    /// Current lifecycle state.
    public let status: ResultsExperimentsResponseStatus
    /// End of the reporting window, as an ISO 8601 date.
    public let to: Nullable<String>?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        conclusion: Nullable<String>? = nil,
        endedAt: Nullable<String>? = nil,
        flagKey: String,
        from: Nullable<String>? = nil,
        name: String,
        primaryStat: Nullable<String>? = nil,
        startedAt: Nullable<String>? = nil,
        stats: Nullable<[ExperimentReading]>? = nil,
        status: ResultsExperimentsResponseStatus,
        to: Nullable<String>? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.conclusion = conclusion
        self.endedAt = endedAt
        self.flagKey = flagKey
        self.from = from
        self.name = name
        self.primaryStat = primaryStat
        self.startedAt = startedAt
        self.stats = stats
        self.status = status
        self.to = to
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.conclusion = try container.decodeNullableIfPresent(String.self, forKey: .conclusion)
        self.endedAt = try container.decodeNullableIfPresent(String.self, forKey: .endedAt)
        self.flagKey = try container.decode(String.self, forKey: .flagKey)
        self.from = try container.decodeNullableIfPresent(String.self, forKey: .from)
        self.name = try container.decode(String.self, forKey: .name)
        self.primaryStat = try container.decodeNullableIfPresent(String.self, forKey: .primaryStat)
        self.startedAt = try container.decodeNullableIfPresent(String.self, forKey: .startedAt)
        self.stats = try container.decodeNullableIfPresent([ExperimentReading].self, forKey: .stats)
        self.status = try container.decode(ResultsExperimentsResponseStatus.self, forKey: .status)
        self.to = try container.decodeNullableIfPresent(String.self, forKey: .to)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeNullableIfPresent(self.conclusion, forKey: .conclusion)
        try container.encodeNullableIfPresent(self.endedAt, forKey: .endedAt)
        try container.encode(self.flagKey, forKey: .flagKey)
        try container.encodeNullableIfPresent(self.from, forKey: .from)
        try container.encode(self.name, forKey: .name)
        try container.encodeNullableIfPresent(self.primaryStat, forKey: .primaryStat)
        try container.encodeNullableIfPresent(self.startedAt, forKey: .startedAt)
        try container.encodeNullableIfPresent(self.stats, forKey: .stats)
        try container.encode(self.status, forKey: .status)
        try container.encodeNullableIfPresent(self.to, forKey: .to)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case conclusion
        case endedAt = "ended_at"
        case flagKey = "flag_key"
        case from
        case name
        case primaryStat = "primary_stat"
        case startedAt = "started_at"
        case stats
        case status
        case to
    }
}
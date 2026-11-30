import Foundation

public struct RecommendedActionWebsiteAbTestPreview: Codable, Hashable, Sendable {
    /// App ID of the website, prefixed `app_`.
    public let appId: String
    /// App build ID of the live build the draft is tested against, prefixed `apbu_`.
    public let baseBuildId: String
    public let changedResources: [RecommendedActionChangedResource]
    /// App build ID of the drafted build, prefixed `apbu_`.
    public let draftBuildId: String
    public let pagePaths: [String]
    /// Percentage of visitors who see the drafted build during the test, such as `50`.
    public let trafficPercent: Int
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        appId: String,
        baseBuildId: String,
        changedResources: [RecommendedActionChangedResource],
        draftBuildId: String,
        pagePaths: [String],
        trafficPercent: Int,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.appId = appId
        self.baseBuildId = baseBuildId
        self.changedResources = changedResources
        self.draftBuildId = draftBuildId
        self.pagePaths = pagePaths
        self.trafficPercent = trafficPercent
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.appId = try container.decode(String.self, forKey: .appId)
        self.baseBuildId = try container.decode(String.self, forKey: .baseBuildId)
        self.changedResources = try container.decode([RecommendedActionChangedResource].self, forKey: .changedResources)
        self.draftBuildId = try container.decode(String.self, forKey: .draftBuildId)
        self.pagePaths = try container.decode([String].self, forKey: .pagePaths)
        self.trafficPercent = try container.decode(Int.self, forKey: .trafficPercent)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.appId, forKey: .appId)
        try container.encode(self.baseBuildId, forKey: .baseBuildId)
        try container.encode(self.changedResources, forKey: .changedResources)
        try container.encode(self.draftBuildId, forKey: .draftBuildId)
        try container.encode(self.pagePaths, forKey: .pagePaths)
        try container.encode(self.trafficPercent, forKey: .trafficPercent)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case appId = "app_id"
        case baseBuildId = "base_build_id"
        case changedResources = "changed_resources"
        case draftBuildId = "draft_build_id"
        case pagePaths = "page_paths"
        case trafficPercent = "traffic_percent"
    }
}
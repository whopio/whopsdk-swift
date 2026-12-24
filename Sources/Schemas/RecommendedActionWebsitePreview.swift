import Foundation

public struct RecommendedActionWebsitePreview: Codable, Hashable, Sendable {
    /// App ID of the website, prefixed `app_`.
    public let appId: String
    /// Name of the arm the drafted build shows its change under. `null` when the change shows to every visitor.
    public let arm: Nullable<String>
    /// App build ID of the live build the draft was made from, prefixed `apbu_`. `null` when the website has no live build.
    public let baseBuildId: Nullable<String>
    public let changedResources: [RecommendedActionChangedResource]
    /// App build ID of the drafted build, prefixed `apbu_`.
    public let draftBuildId: String
    /// Flag key of the experiment the drafted build gates its change on. `null` when the change shows to every visitor.
    public let flagKey: Nullable<String>
    public let pagePaths: [String]
    public let seoChanges: [RecommendedActionSeoChange]
    /// Percentage of visitors who see the drafted build during the test, such as `50`. `null` when running the action publishes the drafted build to every visitor.
    public let trafficPercent: Nullable<Int>
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        appId: String,
        arm: Nullable<String>,
        baseBuildId: Nullable<String>,
        changedResources: [RecommendedActionChangedResource],
        draftBuildId: String,
        flagKey: Nullable<String>,
        pagePaths: [String],
        seoChanges: [RecommendedActionSeoChange],
        trafficPercent: Nullable<Int>,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.appId = appId
        self.arm = arm
        self.baseBuildId = baseBuildId
        self.changedResources = changedResources
        self.draftBuildId = draftBuildId
        self.flagKey = flagKey
        self.pagePaths = pagePaths
        self.seoChanges = seoChanges
        self.trafficPercent = trafficPercent
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.appId = try container.decode(String.self, forKey: .appId)
        self.arm = try container.decode(Nullable<String>.self, forKey: .arm)
        self.baseBuildId = try container.decode(Nullable<String>.self, forKey: .baseBuildId)
        self.changedResources = try container.decode([RecommendedActionChangedResource].self, forKey: .changedResources)
        self.draftBuildId = try container.decode(String.self, forKey: .draftBuildId)
        self.flagKey = try container.decode(Nullable<String>.self, forKey: .flagKey)
        self.pagePaths = try container.decode([String].self, forKey: .pagePaths)
        self.seoChanges = try container.decode([RecommendedActionSeoChange].self, forKey: .seoChanges)
        self.trafficPercent = try container.decode(Nullable<Int>.self, forKey: .trafficPercent)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.appId, forKey: .appId)
        try container.encode(self.arm, forKey: .arm)
        try container.encode(self.baseBuildId, forKey: .baseBuildId)
        try container.encode(self.changedResources, forKey: .changedResources)
        try container.encode(self.draftBuildId, forKey: .draftBuildId)
        try container.encode(self.flagKey, forKey: .flagKey)
        try container.encode(self.pagePaths, forKey: .pagePaths)
        try container.encode(self.seoChanges, forKey: .seoChanges)
        try container.encode(self.trafficPercent, forKey: .trafficPercent)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case appId = "app_id"
        case arm
        case baseBuildId = "base_build_id"
        case changedResources = "changed_resources"
        case draftBuildId = "draft_build_id"
        case flagKey = "flag_key"
        case pagePaths = "page_paths"
        case seoChanges = "seo_changes"
        case trafficPercent = "traffic_percent"
    }
}
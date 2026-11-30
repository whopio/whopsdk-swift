import Foundation

public struct RecommendedActionWebsiteChangePreview: Codable, Hashable, Sendable {
    /// App ID of the website, prefixed `app_`.
    public let appId: String
    /// App build ID of the live build the draft was made from, prefixed `apbu_`. `null` when the website has no live build.
    public let baseBuildId: Nullable<String>
    public let changedResources: [RecommendedActionChangedResource]
    /// App build ID of the drafted build, prefixed `apbu_`.
    public let draftBuildId: String
    public let pagePaths: [String]
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        appId: String,
        baseBuildId: Nullable<String>,
        changedResources: [RecommendedActionChangedResource],
        draftBuildId: String,
        pagePaths: [String],
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.appId = appId
        self.baseBuildId = baseBuildId
        self.changedResources = changedResources
        self.draftBuildId = draftBuildId
        self.pagePaths = pagePaths
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.appId = try container.decode(String.self, forKey: .appId)
        self.baseBuildId = try container.decode(Nullable<String>.self, forKey: .baseBuildId)
        self.changedResources = try container.decode([RecommendedActionChangedResource].self, forKey: .changedResources)
        self.draftBuildId = try container.decode(String.self, forKey: .draftBuildId)
        self.pagePaths = try container.decode([String].self, forKey: .pagePaths)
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
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case appId = "app_id"
        case baseBuildId = "base_build_id"
        case changedResources = "changed_resources"
        case draftBuildId = "draft_build_id"
        case pagePaths = "page_paths"
    }
}
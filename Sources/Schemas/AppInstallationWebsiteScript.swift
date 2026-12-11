import Foundation

public struct AppInstallationWebsiteScript: Codable, Hashable, Sendable {
    /// Whether the app adds its script to every website of the account, including ones made later.
    public let allWebsites: Bool
    public let websiteIds: [String]
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        allWebsites: Bool,
        websiteIds: [String],
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.allWebsites = allWebsites
        self.websiteIds = websiteIds
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.allWebsites = try container.decode(Bool.self, forKey: .allWebsites)
        self.websiteIds = try container.decode([String].self, forKey: .websiteIds)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.allWebsites, forKey: .allWebsites)
        try container.encode(self.websiteIds, forKey: .websiteIds)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case allWebsites = "all_websites"
        case websiteIds = "website_ids"
    }
}
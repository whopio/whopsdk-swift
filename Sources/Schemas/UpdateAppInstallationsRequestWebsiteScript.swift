import Foundation

/// The account's choice of websites the app adds its script to. Only a signed-in team member of the account can change it, not the app.
public struct UpdateAppInstallationsRequestWebsiteScript: Codable, Hashable, Sendable {
    /// Add the app's script to every website of the account, including ones made later.
    public let allWebsites: Bool
    /// When `all_websites` is `false`, the websites to add the script to, prefixed `app_`. An empty list removes it from all of them.
    public let websiteIds: [String]?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        allWebsites: Bool,
        websiteIds: [String]? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.allWebsites = allWebsites
        self.websiteIds = websiteIds
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.allWebsites = try container.decode(Bool.self, forKey: .allWebsites)
        self.websiteIds = try container.decodeIfPresent([String].self, forKey: .websiteIds)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.allWebsites, forKey: .allWebsites)
        try container.encodeIfPresent(self.websiteIds, forKey: .websiteIds)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case allWebsites = "all_websites"
        case websiteIds = "website_ids"
    }
}
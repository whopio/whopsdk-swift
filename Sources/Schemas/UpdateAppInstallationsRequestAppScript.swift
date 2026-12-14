import Foundation

/// The account's choice of website apps the app's script is allowed to load on. Only a signed-in team member of the account can change it, not the app.
public struct UpdateAppInstallationsRequestAppScript: Codable, Hashable, Sendable {
    /// The account's website apps the app's script is allowed to load on, prefixed `app_`. These are website apps, not the installed app. Empty when none.
    public let allowedAppIds: [String]
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        allowedAppIds: [String],
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.allowedAppIds = allowedAppIds
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.allowedAppIds = try container.decode([String].self, forKey: .allowedAppIds)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.allowedAppIds, forKey: .allowedAppIds)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case allowedAppIds = "allowed_app_ids"
    }
}
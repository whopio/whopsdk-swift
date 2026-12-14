import Foundation

public struct AppInstallationAppScript: Codable, Hashable, Sendable {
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
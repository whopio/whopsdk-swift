import Foundation

public struct UpdateMembersRequestExternalResourcesItem: Codable, Hashable, Sendable {
    /// Your own external account to link the resource through, prefixed `sacc_`.
    public let externalAccountId: String
    /// The platform's ID for the resource, such as Slack's channel ID `C0123ABCD`.
    public let externalId: String
    /// `chat` is a Slack channel.
    public let type: UpdateMembersRequestExternalResourcesItemType
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        externalAccountId: String,
        externalId: String,
        type: UpdateMembersRequestExternalResourcesItemType,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.externalAccountId = externalAccountId
        self.externalId = externalId
        self.type = type
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.externalAccountId = try container.decode(String.self, forKey: .externalAccountId)
        self.externalId = try container.decode(String.self, forKey: .externalId)
        self.type = try container.decode(UpdateMembersRequestExternalResourcesItemType.self, forKey: .type)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.externalAccountId, forKey: .externalAccountId)
        try container.encode(self.externalId, forKey: .externalId)
        try container.encode(self.type, forKey: .type)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case externalAccountId = "external_account_id"
        case externalId = "external_id"
        case type
    }
}
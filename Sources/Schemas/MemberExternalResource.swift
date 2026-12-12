import Foundation

public struct MemberExternalResource: Codable, Hashable, Sendable {
    /// The external account the resource is linked through, prefixed `sacc_`.
    public let externalAccountId: String
    /// The platform's ID for the resource, such as Slack's channel ID `C0123ABCD`.
    public let externalId: String
    /// The teammate whose external account the resource is linked through. Replies to the customer post in Slack as them.
    public let linkedByUserId: Nullable<String>
    /// The resource's name when it was linked, such as the Slack channel's name without the `#`.
    public let name: Nullable<String>
    /// What the resource is. `chat` is a channel or group chat, such as a Slack channel. The customer's messages there land in their support chat, and replies go back to it.
    public let type: MemberExternalResourceType
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        externalAccountId: String,
        externalId: String,
        linkedByUserId: Nullable<String>,
        name: Nullable<String>,
        type: MemberExternalResourceType,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.externalAccountId = externalAccountId
        self.externalId = externalId
        self.linkedByUserId = linkedByUserId
        self.name = name
        self.type = type
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.externalAccountId = try container.decode(String.self, forKey: .externalAccountId)
        self.externalId = try container.decode(String.self, forKey: .externalId)
        self.linkedByUserId = try container.decode(Nullable<String>.self, forKey: .linkedByUserId)
        self.name = try container.decode(Nullable<String>.self, forKey: .name)
        self.type = try container.decode(MemberExternalResourceType.self, forKey: .type)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.externalAccountId, forKey: .externalAccountId)
        try container.encode(self.externalId, forKey: .externalId)
        try container.encode(self.linkedByUserId, forKey: .linkedByUserId)
        try container.encode(self.name, forKey: .name)
        try container.encode(self.type, forKey: .type)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case externalAccountId = "external_account_id"
        case externalId = "external_id"
        case linkedByUserId = "linked_by_user_id"
        case name
        case type
    }
}
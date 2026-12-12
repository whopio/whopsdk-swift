import Foundation

public struct ExternalAccountResource: Codable, Hashable, Sendable {
    /// The platform's ID for the resource, such as Slack's channel ID `C0123ABCD`. Pass it with `type` and the account's ID in `external_resources` on `PATCH /members/{id}` to link a customer to it.
    public let externalId: String
    /// The resource's name, such as the Slack channel's name without the `#`.
    public let name: Nullable<String>
    /// For a `chat`, whether the Slack channel is shared with another Slack workspace (Slack Connect). Only a shared channel can be linked to a customer. `null` for other types.
    public let shared: Nullable<Bool>
    /// What the resource is. `chat` is a channel or group chat, such as a Slack channel.
    public let type: ExternalAccountResourceType
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        externalId: String,
        name: Nullable<String>,
        shared: Nullable<Bool>,
        type: ExternalAccountResourceType,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.externalId = externalId
        self.name = name
        self.shared = shared
        self.type = type
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.externalId = try container.decode(String.self, forKey: .externalId)
        self.name = try container.decode(Nullable<String>.self, forKey: .name)
        self.shared = try container.decode(Nullable<Bool>.self, forKey: .shared)
        self.type = try container.decode(ExternalAccountResourceType.self, forKey: .type)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.externalId, forKey: .externalId)
        try container.encode(self.name, forKey: .name)
        try container.encode(self.shared, forKey: .shared)
        try container.encode(self.type, forKey: .type)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case externalId = "external_id"
        case name
        case shared
        case type
    }
}
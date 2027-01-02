import Foundation

public struct OidcTrustAssumableRole: Codable, Hashable, Sendable {
    /// `true` when you can grant the role's permissions, so you can link it to a trust. `false` for a role listed only because a trust already links it.
    public let grantable: Bool
    /// Role ID, prefixed `aurl_`. Pass it in a trust's `assumable_role_ids`, and as `role_id` when exchanging a token.
    public let id: String
    /// The role's name.
    public let name: String
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        grantable: Bool,
        id: String,
        name: String,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.grantable = grantable
        self.id = id
        self.name = name
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.grantable = try container.decode(Bool.self, forKey: .grantable)
        self.id = try container.decode(String.self, forKey: .id)
        self.name = try container.decode(String.self, forKey: .name)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.grantable, forKey: .grantable)
        try container.encode(self.id, forKey: .id)
        try container.encode(self.name, forKey: .name)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case grantable
        case id
        case name
    }
}
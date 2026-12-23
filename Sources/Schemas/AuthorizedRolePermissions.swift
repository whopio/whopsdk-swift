import Foundation

public struct AuthorizedRolePermissions: Codable, Hashable, Sendable {
    public let statements: [PermissionStatement]
    /// System role whose permissions the role also has, on top of `statements`, or `null`.
    public let systemRole: Nullable<AuthorizedRolePermissionsSystemRole>
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        statements: [PermissionStatement],
        systemRole: Nullable<AuthorizedRolePermissionsSystemRole>,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.statements = statements
        self.systemRole = systemRole
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.statements = try container.decode([PermissionStatement].self, forKey: .statements)
        self.systemRole = try container.decode(Nullable<AuthorizedRolePermissionsSystemRole>.self, forKey: .systemRole)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.statements, forKey: .statements)
        try container.encode(self.systemRole, forKey: .systemRole)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case statements
        case systemRole = "system_role"
    }
}
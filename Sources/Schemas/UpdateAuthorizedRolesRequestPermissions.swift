import Foundation

/// The role's permissions, replacing its current ones.
public struct UpdateAuthorizedRolesRequestPermissions: Codable, Hashable, Sendable {
    /// The role's permission statements, at most 100. Required unless `system_role` is set.
    public let statements: [UpdateAuthorizedRolesRequestPermissionsStatementsItem]?
    /// System role whose permissions the role also has, on top of `statements`.
    public let systemRole: UpdateAuthorizedRolesRequestPermissionsSystemRole?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        statements: [UpdateAuthorizedRolesRequestPermissionsStatementsItem]? = nil,
        systemRole: UpdateAuthorizedRolesRequestPermissionsSystemRole? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.statements = statements
        self.systemRole = systemRole
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.statements = try container.decodeIfPresent([UpdateAuthorizedRolesRequestPermissionsStatementsItem].self, forKey: .statements)
        self.systemRole = try container.decodeIfPresent(UpdateAuthorizedRolesRequestPermissionsSystemRole.self, forKey: .systemRole)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.statements, forKey: .statements)
        try container.encodeIfPresent(self.systemRole, forKey: .systemRole)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case statements
        case systemRole = "system_role"
    }
}
import Foundation

extension Requests {
    public struct CreateAuthorizedRolesRequest: Codable, Hashable, Sendable {
        /// The account that owns the role, prefixed `biz_`.
        public let accountId: String
        /// Custom role name. Lowercase letters, numbers, underscores, and hyphens, at most 100 characters, unique within the account. Uppercase letters are saved in lowercase, and a deleted role's name stays taken.
        public let name: String
        /// The role's permissions.
        public let permissions: CreateAuthorizedRolesRequestPermissions
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            accountId: String,
            name: String,
            permissions: CreateAuthorizedRolesRequestPermissions,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.accountId = accountId
            self.name = name
            self.permissions = permissions
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.accountId = try container.decode(String.self, forKey: .accountId)
            self.name = try container.decode(String.self, forKey: .name)
            self.permissions = try container.decode(CreateAuthorizedRolesRequestPermissions.self, forKey: .permissions)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encode(self.accountId, forKey: .accountId)
            try container.encode(self.name, forKey: .name)
            try container.encode(self.permissions, forKey: .permissions)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case accountId = "account_id"
            case name
            case permissions
        }
    }
}
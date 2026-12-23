import Foundation

extension Requests {
    public struct UpdateAuthorizedRolesRequest: Codable, Hashable, Sendable {
        /// Custom role name. Lowercase letters, numbers, underscores, and hyphens, at most 100 characters, unique within the account. Uppercase letters are saved in lowercase, and a deleted role's name stays taken.
        public let name: String?
        /// The role's permissions, replacing its current ones.
        public let permissions: UpdateAuthorizedRolesRequestPermissions?
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            name: String? = nil,
            permissions: UpdateAuthorizedRolesRequestPermissions? = nil,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.name = name
            self.permissions = permissions
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.name = try container.decodeIfPresent(String.self, forKey: .name)
            self.permissions = try container.decodeIfPresent(UpdateAuthorizedRolesRequestPermissions.self, forKey: .permissions)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encodeIfPresent(self.name, forKey: .name)
            try container.encodeIfPresent(self.permissions, forKey: .permissions)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case name
            case permissions
        }
    }
}
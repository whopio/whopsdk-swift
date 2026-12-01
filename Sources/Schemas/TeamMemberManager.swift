import Foundation

public struct TeamMemberManager: Codable, Hashable, Sendable {
    /// The manager's team member ID, starting with `ausr_` or `mber_`; treat it as opaque.
    public let id: String
    /// The first and last name on the manager's approved identity verification, set only when the manager has no profile name. Returned to the account's own API key when listing a partner account's team. `null` when the manager has a profile name or no approved verification, and for other callers.
    public let legalName: Nullable<String>
    /// The name of the team this manager leads, up to 64 characters. `null` when the team has no name.
    public let teamName: Nullable<String>
    /// The user behind the manager's team membership.
    public let user: UserSummary
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        id: String,
        legalName: Nullable<String>,
        teamName: Nullable<String>,
        user: UserSummary,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.id = id
        self.legalName = legalName
        self.teamName = teamName
        self.user = user
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.id = try container.decode(String.self, forKey: .id)
        self.legalName = try container.decode(Nullable<String>.self, forKey: .legalName)
        self.teamName = try container.decode(Nullable<String>.self, forKey: .teamName)
        self.user = try container.decode(UserSummary.self, forKey: .user)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.id, forKey: .id)
        try container.encode(self.legalName, forKey: .legalName)
        try container.encode(self.teamName, forKey: .teamName)
        try container.encode(self.user, forKey: .user)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case id
        case legalName = "legal_name"
        case teamName = "team_name"
        case user
    }
}
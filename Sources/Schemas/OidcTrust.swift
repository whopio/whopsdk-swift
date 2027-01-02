import Foundation

public struct OidcTrust: Codable, Hashable, Sendable {
    /// The account that owns the trust, prefixed `biz_`.
    public let accountId: String
    public let assumableRoleIds: [String]
    /// The `aud` an exchanged token must carry, matched exactly.
    public let audience: String
    public let claimConditions: [OidcTrustClaimCondition]
    /// When the trust was created, as an ISO 8601 timestamp.
    public let createdAt: String
    /// OIDC trust ID, prefixed `oidct_`.
    public let id: String
    public let ipAllowlist: Nullable<[String]>
    /// The identity provider's OIDC issuer URL, for example `https://token.actions.githubusercontent.com`. Exchanged tokens must carry exactly this `iss`.
    public let issuer: String
    /// Human-readable name identifying the trust. `null` when none was set.
    public let name: Nullable<String>
    public let subjectPatterns: [OidcTrustSubjectPattern]
    /// When the trust was last updated, as an ISO 8601 timestamp.
    public let updatedAt: String
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        accountId: String,
        assumableRoleIds: [String],
        audience: String,
        claimConditions: [OidcTrustClaimCondition],
        createdAt: String,
        id: String,
        ipAllowlist: Nullable<[String]>,
        issuer: String,
        name: Nullable<String>,
        subjectPatterns: [OidcTrustSubjectPattern],
        updatedAt: String,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.accountId = accountId
        self.assumableRoleIds = assumableRoleIds
        self.audience = audience
        self.claimConditions = claimConditions
        self.createdAt = createdAt
        self.id = id
        self.ipAllowlist = ipAllowlist
        self.issuer = issuer
        self.name = name
        self.subjectPatterns = subjectPatterns
        self.updatedAt = updatedAt
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.accountId = try container.decode(String.self, forKey: .accountId)
        self.assumableRoleIds = try container.decode([String].self, forKey: .assumableRoleIds)
        self.audience = try container.decode(String.self, forKey: .audience)
        self.claimConditions = try container.decode([OidcTrustClaimCondition].self, forKey: .claimConditions)
        self.createdAt = try container.decode(String.self, forKey: .createdAt)
        self.id = try container.decode(String.self, forKey: .id)
        self.ipAllowlist = try container.decode(Nullable<[String]>.self, forKey: .ipAllowlist)
        self.issuer = try container.decode(String.self, forKey: .issuer)
        self.name = try container.decode(Nullable<String>.self, forKey: .name)
        self.subjectPatterns = try container.decode([OidcTrustSubjectPattern].self, forKey: .subjectPatterns)
        self.updatedAt = try container.decode(String.self, forKey: .updatedAt)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.accountId, forKey: .accountId)
        try container.encode(self.assumableRoleIds, forKey: .assumableRoleIds)
        try container.encode(self.audience, forKey: .audience)
        try container.encode(self.claimConditions, forKey: .claimConditions)
        try container.encode(self.createdAt, forKey: .createdAt)
        try container.encode(self.id, forKey: .id)
        try container.encode(self.ipAllowlist, forKey: .ipAllowlist)
        try container.encode(self.issuer, forKey: .issuer)
        try container.encode(self.name, forKey: .name)
        try container.encode(self.subjectPatterns, forKey: .subjectPatterns)
        try container.encode(self.updatedAt, forKey: .updatedAt)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case accountId = "account_id"
        case assumableRoleIds = "assumable_role_ids"
        case audience
        case claimConditions = "claim_conditions"
        case createdAt = "created_at"
        case id
        case ipAllowlist = "ip_allowlist"
        case issuer
        case name
        case subjectPatterns = "subject_patterns"
        case updatedAt = "updated_at"
    }
}
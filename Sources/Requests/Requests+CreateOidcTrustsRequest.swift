import Foundation

extension Requests {
    public struct CreateOidcTrustsRequest: Codable, Hashable, Sendable {
        /// The account that owns the trust, prefixed `biz_`.
        public let accountId: String
        /// Roles an exchanged token may assume, prefixed `aurl_`. You need permission to grant every role you link.
        public let assumableRoleIds: [String]
        /// The `aud` an exchanged token must carry, matched exactly.
        public let audience: String
        /// Other claims the token must carry. Every condition must match. Each claim can appear once.
        public let claimConditions: [CreateOidcTrustsRequestClaimConditionsItem]?
        /// IPv4/IPv6 CIDR ranges a token exchange must come from, for example `["203.0.113.0/24"]`. Empty or `null` accepts any IP.
        public let ipAllowlist: Nullable<[String]>?
        /// The identity provider's OIDC issuer URL, for example `https://token.actions.githubusercontent.com`. Exchanged tokens must carry exactly this `iss`.
        public let issuer: String
        /// Human-readable name identifying the trust.
        public let name: String?
        /// Subjects a token may carry. The token's `sub` must match at least one. A wildcard pattern must hold at least one literal character, so `*` alone is refused. Scope it to the workload you mean to trust.
        public let subjectPatterns: [CreateOidcTrustsRequestSubjectPatternsItem]
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            accountId: String,
            assumableRoleIds: [String],
            audience: String,
            claimConditions: [CreateOidcTrustsRequestClaimConditionsItem]? = nil,
            ipAllowlist: Nullable<[String]>? = nil,
            issuer: String,
            name: String? = nil,
            subjectPatterns: [CreateOidcTrustsRequestSubjectPatternsItem],
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.accountId = accountId
            self.assumableRoleIds = assumableRoleIds
            self.audience = audience
            self.claimConditions = claimConditions
            self.ipAllowlist = ipAllowlist
            self.issuer = issuer
            self.name = name
            self.subjectPatterns = subjectPatterns
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.accountId = try container.decode(String.self, forKey: .accountId)
            self.assumableRoleIds = try container.decode([String].self, forKey: .assumableRoleIds)
            self.audience = try container.decode(String.self, forKey: .audience)
            self.claimConditions = try container.decodeIfPresent([CreateOidcTrustsRequestClaimConditionsItem].self, forKey: .claimConditions)
            self.ipAllowlist = try container.decodeNullableIfPresent([String].self, forKey: .ipAllowlist)
            self.issuer = try container.decode(String.self, forKey: .issuer)
            self.name = try container.decodeIfPresent(String.self, forKey: .name)
            self.subjectPatterns = try container.decode([CreateOidcTrustsRequestSubjectPatternsItem].self, forKey: .subjectPatterns)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encode(self.accountId, forKey: .accountId)
            try container.encode(self.assumableRoleIds, forKey: .assumableRoleIds)
            try container.encode(self.audience, forKey: .audience)
            try container.encodeIfPresent(self.claimConditions, forKey: .claimConditions)
            try container.encodeNullableIfPresent(self.ipAllowlist, forKey: .ipAllowlist)
            try container.encode(self.issuer, forKey: .issuer)
            try container.encodeIfPresent(self.name, forKey: .name)
            try container.encode(self.subjectPatterns, forKey: .subjectPatterns)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case accountId = "account_id"
            case assumableRoleIds = "assumable_role_ids"
            case audience
            case claimConditions = "claim_conditions"
            case ipAllowlist = "ip_allowlist"
            case issuer
            case name
            case subjectPatterns = "subject_patterns"
        }
    }
}
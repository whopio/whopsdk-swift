import Foundation

extension Requests {
    public struct UpdateTeamMembersRequest: Codable, Hashable, Sendable {
        /// The custom role to grant, prefixed `aurl_`. Mutually exclusive with `role`. The caller must be allowed to assign custom roles on the account. An OAuth token needs the `member:role:update` scope. Account API keys cannot send it.
        public let authorizedRoleId: String?
        /// The member's share of the business's partner payouts, as a percent from 0 to 100. Cannot exceed the share of the member they report to or fall below any of their direct reports. A member with no manager can hold up to 100. May be sent without `role`. An OAuth token needs the `member:payout_share:update` scope. Account API keys cannot send it.
        public let partnerOrgPayoutPercentage: Double?
        /// The ID of the team member this member reports to, starting with `ausr_` or `mber_`. Treat it as opaque. The caller must be allowed to edit every reporting line on the account, or be above the member. An OAuth token needs the `member:reports_to:update` scope. Account API keys cannot send it. May be sent without `role`.
        public let reportsToId: String?
        /// The system role to grant. Send `authorized_role_id` instead to grant a custom role. The Partner role provides view-only access. An OAuth token needs the `member:role:update` scope.
        public let role: UpdateTeamMembersRequestRole?
        /// The name of the team this member leads, up to 64 characters. Blank or `null` removes it. The caller must be the account owner, the member, or above the member. May be sent without `role`. An OAuth token needs the `member:team_name:update` scope. Account API keys cannot send it.
        public let teamName: Nullable<String>?
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            authorizedRoleId: String? = nil,
            partnerOrgPayoutPercentage: Double? = nil,
            reportsToId: String? = nil,
            role: UpdateTeamMembersRequestRole? = nil,
            teamName: Nullable<String>? = nil,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.authorizedRoleId = authorizedRoleId
            self.partnerOrgPayoutPercentage = partnerOrgPayoutPercentage
            self.reportsToId = reportsToId
            self.role = role
            self.teamName = teamName
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.authorizedRoleId = try container.decodeIfPresent(String.self, forKey: .authorizedRoleId)
            self.partnerOrgPayoutPercentage = try container.decodeIfPresent(Double.self, forKey: .partnerOrgPayoutPercentage)
            self.reportsToId = try container.decodeIfPresent(String.self, forKey: .reportsToId)
            self.role = try container.decodeIfPresent(UpdateTeamMembersRequestRole.self, forKey: .role)
            self.teamName = try container.decodeNullableIfPresent(String.self, forKey: .teamName)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encodeIfPresent(self.authorizedRoleId, forKey: .authorizedRoleId)
            try container.encodeIfPresent(self.partnerOrgPayoutPercentage, forKey: .partnerOrgPayoutPercentage)
            try container.encodeIfPresent(self.reportsToId, forKey: .reportsToId)
            try container.encodeIfPresent(self.role, forKey: .role)
            try container.encodeNullableIfPresent(self.teamName, forKey: .teamName)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case authorizedRoleId = "authorized_role_id"
            case partnerOrgPayoutPercentage = "partner_org_payout_percentage"
            case reportsToId = "reports_to_id"
            case role
            case teamName = "team_name"
        }
    }
}
import Foundation

public struct TeamMember: Codable, Hashable, Sendable {
    /// The account this membership belongs to.
    public let account: AccountParent
    /// Custom role assigned to this member, or `null` when the member has a system role.
    public let authorizedRole: Nullable<TeamMemberAuthorizedRole>
    /// When the member joined the team or the invite was sent, as an ISO 8601 timestamp. A member who was a customer first keeps the date they were given their role.
    public let createdAt: String
    /// The member's email address. For an invite to an email with no Whop account yet, this is the invited address. Otherwise it is `null` unless the caller holds the `company:authorized_user:email:read` scope.
    public let email: Nullable<String>
    /// Team member ID. Accepted members have an ID starting with `ausr_` or `mber_`, and pending invites one starting with `ausri_`. Treat it as opaque: both member prefixes are accepted wherever a team member ID is.
    public let id: String
    /// Whether this member is an agent (app-controlled account) rather than a human team member. Always `false` for invites.
    public let isAgent: Bool
    /// Whether this member or invite has the view-only Partner role, directly or through a custom role based on it. A Partner can read only the account's basic details.
    public let isPartner: Bool
    /// The first and last name on the member's approved identity verification, set only when the member has no profile name. Returned to the account's own API key when listing or retrieving a partner account's team members. `null` when the member has a profile name or no approved verification, for invites, on write responses, and for other callers.
    public let legalName: Nullable<String>
    /// The member's share of the business's partner payouts, as a percent from 0 to 100. `null` until it is set, for invites, and for callers who cannot read shares. An OAuth token needs the `member:payout_share:update` scope.
    public let partnerOrgPayoutPercentage: Nullable<Double>
    /// How many team members report to this member, directly and at every level. `null` for invites.
    public let reports: Nullable<TeamReports>
    public let reportsToChain: Nullable<[TeamMemberManager]>
    /// The ID of the team member this member reports to, starting with `ausr_` or `mber_`; treat it as opaque. `null` when the member reports to the business directly, and for invites.
    public let reportsToId: Nullable<String>
    /// The member's role on the account. `custom` means a bespoke dashboard-managed role; the API can read but not grant it.
    public let role: TeamMemberRole
    /// `joined` for accepted members, `pending` while the invite is pending.
    public let status: TeamMemberStatus
    /// The name of the team this member leads, up to 64 characters. `null` when the team has no name, and for invites.
    public let teamName: Nullable<String>
    /// When the membership was last updated, as an ISO 8601 timestamp.
    public let updatedAt: String
    /// The user behind this team membership. `null` for an invite sent to an email with no Whop account yet.
    public let user: Nullable<UserSummary>
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        account: AccountParent,
        authorizedRole: Nullable<TeamMemberAuthorizedRole>,
        createdAt: String,
        email: Nullable<String>,
        id: String,
        isAgent: Bool,
        isPartner: Bool,
        legalName: Nullable<String>,
        partnerOrgPayoutPercentage: Nullable<Double>,
        reports: Nullable<TeamReports>,
        reportsToChain: Nullable<[TeamMemberManager]>,
        reportsToId: Nullable<String>,
        role: TeamMemberRole,
        status: TeamMemberStatus,
        teamName: Nullable<String>,
        updatedAt: String,
        user: Nullable<UserSummary>,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.account = account
        self.authorizedRole = authorizedRole
        self.createdAt = createdAt
        self.email = email
        self.id = id
        self.isAgent = isAgent
        self.isPartner = isPartner
        self.legalName = legalName
        self.partnerOrgPayoutPercentage = partnerOrgPayoutPercentage
        self.reports = reports
        self.reportsToChain = reportsToChain
        self.reportsToId = reportsToId
        self.role = role
        self.status = status
        self.teamName = teamName
        self.updatedAt = updatedAt
        self.user = user
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.account = try container.decode(AccountParent.self, forKey: .account)
        self.authorizedRole = try container.decode(Nullable<TeamMemberAuthorizedRole>.self, forKey: .authorizedRole)
        self.createdAt = try container.decode(String.self, forKey: .createdAt)
        self.email = try container.decode(Nullable<String>.self, forKey: .email)
        self.id = try container.decode(String.self, forKey: .id)
        self.isAgent = try container.decode(Bool.self, forKey: .isAgent)
        self.isPartner = try container.decode(Bool.self, forKey: .isPartner)
        self.legalName = try container.decode(Nullable<String>.self, forKey: .legalName)
        self.partnerOrgPayoutPercentage = try container.decode(Nullable<Double>.self, forKey: .partnerOrgPayoutPercentage)
        self.reports = try container.decode(Nullable<TeamReports>.self, forKey: .reports)
        self.reportsToChain = try container.decode(Nullable<[TeamMemberManager]>.self, forKey: .reportsToChain)
        self.reportsToId = try container.decode(Nullable<String>.self, forKey: .reportsToId)
        self.role = try container.decode(TeamMemberRole.self, forKey: .role)
        self.status = try container.decode(TeamMemberStatus.self, forKey: .status)
        self.teamName = try container.decode(Nullable<String>.self, forKey: .teamName)
        self.updatedAt = try container.decode(String.self, forKey: .updatedAt)
        self.user = try container.decode(Nullable<UserSummary>.self, forKey: .user)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.account, forKey: .account)
        try container.encode(self.authorizedRole, forKey: .authorizedRole)
        try container.encode(self.createdAt, forKey: .createdAt)
        try container.encode(self.email, forKey: .email)
        try container.encode(self.id, forKey: .id)
        try container.encode(self.isAgent, forKey: .isAgent)
        try container.encode(self.isPartner, forKey: .isPartner)
        try container.encode(self.legalName, forKey: .legalName)
        try container.encode(self.partnerOrgPayoutPercentage, forKey: .partnerOrgPayoutPercentage)
        try container.encode(self.reports, forKey: .reports)
        try container.encode(self.reportsToChain, forKey: .reportsToChain)
        try container.encode(self.reportsToId, forKey: .reportsToId)
        try container.encode(self.role, forKey: .role)
        try container.encode(self.status, forKey: .status)
        try container.encode(self.teamName, forKey: .teamName)
        try container.encode(self.updatedAt, forKey: .updatedAt)
        try container.encode(self.user, forKey: .user)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case account
        case authorizedRole = "authorized_role"
        case createdAt = "created_at"
        case email
        case id
        case isAgent = "is_agent"
        case isPartner = "is_partner"
        case legalName = "legal_name"
        case partnerOrgPayoutPercentage = "partner_org_payout_percentage"
        case reports
        case reportsToChain = "reports_to_chain"
        case reportsToId = "reports_to_id"
        case role
        case status
        case teamName = "team_name"
        case updatedAt = "updated_at"
        case user
    }
}
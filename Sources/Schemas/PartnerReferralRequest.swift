import Foundation

public struct PartnerReferralRequest: Codable, Hashable, Sendable {
    /// Business receiving the request, when one is assigned.
    public let account: Nullable<StorefrontAccount>
    /// The partner's team membership this referral was created for, prefixed `ausr_`. `null` when the referral is personal.
    public let authorizedUserId: Nullable<String>
    /// Unique referral code, when assigned.
    public let code: Nullable<String>
    /// When the request was created, as an ISO 8601 timestamp.
    public let createdAt: String
    /// When a lead offer stops taking a response, as an ISO 8601 timestamp. `null` for other request types.
    public let expiresAt: Nullable<String>
    /// Partner referral request ID, prefixed `prfr_`.
    public let id: String
    /// The business's signup answers and setup steps on a lead offer. Only the partner it was offered to sees them. `null` for anyone else and for other request types.
    public let lead: Nullable<PartnerReferralRequestLead>
    /// Maximum permitted redemptions, when limited.
    public let maxRedemptions: Nullable<Int>
    /// The partner's member record this referral was created for, prefixed `mber_`, when their role on that business is held on their member record. `null` otherwise.
    public let memberId: Nullable<String>
    /// Message from the partner to the business owner, sent with an attribution request. `null` when the partner sent no message.
    public let message: Nullable<String>
    /// Name of the referral link, up to 255 characters. `null` when the link has no name or the request is not a link.
    public let name: Nullable<String>
    /// Public profile of the partner associated with this referral request.
    public let partner: UserSummary
    /// The partner's team account that this referral counts toward. `null` for a personal referral. A lead offer counts toward the partner-mode team where the partner earned the most in the last 30 days, or the newest on a tie. It is set when the offer is made.
    public let referringAccount: Nullable<AccountSummary>
    /// How the referral request was initiated.
    public let requestType: PartnerReferralRequestRequestType
    public let rewards: [PartnerReferralReward]
    /// The approval state, or `null` for requests without an approval process. A lead offer that gets no answer before `expires_at` becomes `cancelled`. A lead a partner holds is `not_started` until its business submits a setup step, then `pending`. It becomes `accepted` once a setup step is approved and the business has made sales.
    public let status: Nullable<PartnerReferralRequestStatus>
    /// Why the request reached its status. `expired` means a lead offer got no answer before `expires_at`. `passed` means the partner turned down a lead offer. `withdrawn` means the partner cancelled their own request. `null` for any other status.
    public let statusReason: Nullable<PartnerReferralRequestStatusReason>
    /// When the request last changed, as an ISO 8601 timestamp.
    public let updatedAt: String
    /// The user an attribution request was sent to. Deprecated: requests to a user have ended. Always `null`.
    /// DEPRECATED: No longer populated. Always null.
    public let user: Nullable<UserSummary>
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        account: Nullable<StorefrontAccount>,
        authorizedUserId: Nullable<String>,
        code: Nullable<String>,
        createdAt: String,
        expiresAt: Nullable<String>,
        id: String,
        lead: Nullable<PartnerReferralRequestLead>,
        maxRedemptions: Nullable<Int>,
        memberId: Nullable<String>,
        message: Nullable<String>,
        name: Nullable<String>,
        partner: UserSummary,
        referringAccount: Nullable<AccountSummary>,
        requestType: PartnerReferralRequestRequestType,
        rewards: [PartnerReferralReward],
        status: Nullable<PartnerReferralRequestStatus>,
        statusReason: Nullable<PartnerReferralRequestStatusReason>,
        updatedAt: String,
        user: Nullable<UserSummary>,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.account = account
        self.authorizedUserId = authorizedUserId
        self.code = code
        self.createdAt = createdAt
        self.expiresAt = expiresAt
        self.id = id
        self.lead = lead
        self.maxRedemptions = maxRedemptions
        self.memberId = memberId
        self.message = message
        self.name = name
        self.partner = partner
        self.referringAccount = referringAccount
        self.requestType = requestType
        self.rewards = rewards
        self.status = status
        self.statusReason = statusReason
        self.updatedAt = updatedAt
        self.user = user
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.account = try container.decode(Nullable<StorefrontAccount>.self, forKey: .account)
        self.authorizedUserId = try container.decode(Nullable<String>.self, forKey: .authorizedUserId)
        self.code = try container.decode(Nullable<String>.self, forKey: .code)
        self.createdAt = try container.decode(String.self, forKey: .createdAt)
        self.expiresAt = try container.decode(Nullable<String>.self, forKey: .expiresAt)
        self.id = try container.decode(String.self, forKey: .id)
        self.lead = try container.decode(Nullable<PartnerReferralRequestLead>.self, forKey: .lead)
        self.maxRedemptions = try container.decode(Nullable<Int>.self, forKey: .maxRedemptions)
        self.memberId = try container.decode(Nullable<String>.self, forKey: .memberId)
        self.message = try container.decode(Nullable<String>.self, forKey: .message)
        self.name = try container.decode(Nullable<String>.self, forKey: .name)
        self.partner = try container.decode(UserSummary.self, forKey: .partner)
        self.referringAccount = try container.decode(Nullable<AccountSummary>.self, forKey: .referringAccount)
        self.requestType = try container.decode(PartnerReferralRequestRequestType.self, forKey: .requestType)
        self.rewards = try container.decode([PartnerReferralReward].self, forKey: .rewards)
        self.status = try container.decode(Nullable<PartnerReferralRequestStatus>.self, forKey: .status)
        self.statusReason = try container.decode(Nullable<PartnerReferralRequestStatusReason>.self, forKey: .statusReason)
        self.updatedAt = try container.decode(String.self, forKey: .updatedAt)
        self.user = try container.decode(Nullable<UserSummary>.self, forKey: .user)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.account, forKey: .account)
        try container.encode(self.authorizedUserId, forKey: .authorizedUserId)
        try container.encode(self.code, forKey: .code)
        try container.encode(self.createdAt, forKey: .createdAt)
        try container.encode(self.expiresAt, forKey: .expiresAt)
        try container.encode(self.id, forKey: .id)
        try container.encode(self.lead, forKey: .lead)
        try container.encode(self.maxRedemptions, forKey: .maxRedemptions)
        try container.encode(self.memberId, forKey: .memberId)
        try container.encode(self.message, forKey: .message)
        try container.encode(self.name, forKey: .name)
        try container.encode(self.partner, forKey: .partner)
        try container.encode(self.referringAccount, forKey: .referringAccount)
        try container.encode(self.requestType, forKey: .requestType)
        try container.encode(self.rewards, forKey: .rewards)
        try container.encode(self.status, forKey: .status)
        try container.encode(self.statusReason, forKey: .statusReason)
        try container.encode(self.updatedAt, forKey: .updatedAt)
        try container.encode(self.user, forKey: .user)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case account
        case authorizedUserId = "authorized_user_id"
        case code
        case createdAt = "created_at"
        case expiresAt = "expires_at"
        case id
        case lead
        case maxRedemptions = "max_redemptions"
        case memberId = "member_id"
        case message
        case name
        case partner
        case referringAccount = "referring_account"
        case requestType = "request_type"
        case rewards
        case status
        case statusReason = "status_reason"
        case updatedAt = "updated_at"
        case user
    }
}
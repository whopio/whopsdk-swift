import Foundation

public struct UserPreferences: Codable, Hashable, Sendable {
    /// Whether the user has dismissed the first-time bounty worker onboarding. Set to `false` to show it again.
    public let bountyWorkerOnboardingDismissed: Bool
    /// Whether incoming funds, including pending balance, are automatically moved to the user's personal cards balance. `false` when the user has no cards balance.
    public let cardsAutoTopUp: Bool
    /// First message that each new lead receives from the user as a Whop partner. `null` when Whop sends its standard message.
    public let partnerLeadMessage: Nullable<String>
    /// Whether to show the whops the user joined on their profile.
    public let showJoinedWhops: Bool
    /// Whether other people can see the user's Whop Level. Set to `false` to hide it.
    public let showLevel: Bool
    /// Whether to show the user's location on their profile.
    public let showLocation: Bool
    /// Whether to show the whops the user owns on their profile.
    public let showOwnedWhops: Bool
    /// Whether to show the user's ranking on their profile.
    public let showUserRanking: Bool
    /// Whether the user has accepted Whop's terms and policies. `false` until recorded via `PATCH` with `terms_accepted: true`.
    public let termsAccepted: Bool
    /// When the user most recently accepted Whop's terms and policies, as an ISO 8601 timestamp. `null` until accepted.
    public let termsAcceptedAt: Nullable<String>
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        bountyWorkerOnboardingDismissed: Bool,
        cardsAutoTopUp: Bool,
        partnerLeadMessage: Nullable<String>,
        showJoinedWhops: Bool,
        showLevel: Bool,
        showLocation: Bool,
        showOwnedWhops: Bool,
        showUserRanking: Bool,
        termsAccepted: Bool,
        termsAcceptedAt: Nullable<String>,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.bountyWorkerOnboardingDismissed = bountyWorkerOnboardingDismissed
        self.cardsAutoTopUp = cardsAutoTopUp
        self.partnerLeadMessage = partnerLeadMessage
        self.showJoinedWhops = showJoinedWhops
        self.showLevel = showLevel
        self.showLocation = showLocation
        self.showOwnedWhops = showOwnedWhops
        self.showUserRanking = showUserRanking
        self.termsAccepted = termsAccepted
        self.termsAcceptedAt = termsAcceptedAt
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.bountyWorkerOnboardingDismissed = try container.decode(Bool.self, forKey: .bountyWorkerOnboardingDismissed)
        self.cardsAutoTopUp = try container.decode(Bool.self, forKey: .cardsAutoTopUp)
        self.partnerLeadMessage = try container.decode(Nullable<String>.self, forKey: .partnerLeadMessage)
        self.showJoinedWhops = try container.decode(Bool.self, forKey: .showJoinedWhops)
        self.showLevel = try container.decode(Bool.self, forKey: .showLevel)
        self.showLocation = try container.decode(Bool.self, forKey: .showLocation)
        self.showOwnedWhops = try container.decode(Bool.self, forKey: .showOwnedWhops)
        self.showUserRanking = try container.decode(Bool.self, forKey: .showUserRanking)
        self.termsAccepted = try container.decode(Bool.self, forKey: .termsAccepted)
        self.termsAcceptedAt = try container.decode(Nullable<String>.self, forKey: .termsAcceptedAt)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.bountyWorkerOnboardingDismissed, forKey: .bountyWorkerOnboardingDismissed)
        try container.encode(self.cardsAutoTopUp, forKey: .cardsAutoTopUp)
        try container.encode(self.partnerLeadMessage, forKey: .partnerLeadMessage)
        try container.encode(self.showJoinedWhops, forKey: .showJoinedWhops)
        try container.encode(self.showLevel, forKey: .showLevel)
        try container.encode(self.showLocation, forKey: .showLocation)
        try container.encode(self.showOwnedWhops, forKey: .showOwnedWhops)
        try container.encode(self.showUserRanking, forKey: .showUserRanking)
        try container.encode(self.termsAccepted, forKey: .termsAccepted)
        try container.encode(self.termsAcceptedAt, forKey: .termsAcceptedAt)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case bountyWorkerOnboardingDismissed = "bounty_worker_onboarding_dismissed"
        case cardsAutoTopUp = "cards_auto_top_up"
        case partnerLeadMessage = "partner_lead_message"
        case showJoinedWhops = "show_joined_whops"
        case showLevel = "show_level"
        case showLocation = "show_location"
        case showOwnedWhops = "show_owned_whops"
        case showUserRanking = "show_user_ranking"
        case termsAccepted = "terms_accepted"
        case termsAcceptedAt = "terms_accepted_at"
    }
}
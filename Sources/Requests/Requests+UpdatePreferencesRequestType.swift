import Foundation

extension Requests {
    public struct UpdatePreferencesRequestType: Codable, Hashable, Sendable {
        /// Whether the user has dismissed the first-time bounty worker onboarding. Set to `false` to show it again.
        public let bountyWorkerOnboardingDismissed: Bool?
        /// Whether incoming funds, including pending balance, are automatically moved to the user's personal cards balance. Requires a cards balance and the `payout:account:update` permission.
        public let cardsAutoTopUp: Bool?
        /// First message that each new lead receives from the user as a Whop partner. Use `null` to send Whop's standard message.
        public let partnerLeadMessage: Nullable<String>?
        /// Whether to show the whops the user joined on their profile.
        public let showJoinedWhops: Bool?
        /// Whether other people can see the user's Whop Level. Set to `false` to hide it.
        public let showLevel: Bool?
        /// Whether to show the user's location on their profile.
        public let showLocation: Bool?
        /// Whether to show the whops the user owns on their profile.
        public let showOwnedWhops: Bool?
        /// Whether to show the user's ranking on their profile.
        public let showUserRanking: Bool?
        /// Records the user's acceptance of Whop's terms and policies. Only `true` is accepted — the server stamps `terms_accepted_at` and acceptance cannot be withdrawn here.
        public let termsAccepted: Bool?
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            bountyWorkerOnboardingDismissed: Bool? = nil,
            cardsAutoTopUp: Bool? = nil,
            partnerLeadMessage: Nullable<String>? = nil,
            showJoinedWhops: Bool? = nil,
            showLevel: Bool? = nil,
            showLocation: Bool? = nil,
            showOwnedWhops: Bool? = nil,
            showUserRanking: Bool? = nil,
            termsAccepted: Bool? = nil,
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
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.bountyWorkerOnboardingDismissed = try container.decodeIfPresent(Bool.self, forKey: .bountyWorkerOnboardingDismissed)
            self.cardsAutoTopUp = try container.decodeIfPresent(Bool.self, forKey: .cardsAutoTopUp)
            self.partnerLeadMessage = try container.decodeNullableIfPresent(String.self, forKey: .partnerLeadMessage)
            self.showJoinedWhops = try container.decodeIfPresent(Bool.self, forKey: .showJoinedWhops)
            self.showLevel = try container.decodeIfPresent(Bool.self, forKey: .showLevel)
            self.showLocation = try container.decodeIfPresent(Bool.self, forKey: .showLocation)
            self.showOwnedWhops = try container.decodeIfPresent(Bool.self, forKey: .showOwnedWhops)
            self.showUserRanking = try container.decodeIfPresent(Bool.self, forKey: .showUserRanking)
            self.termsAccepted = try container.decodeIfPresent(Bool.self, forKey: .termsAccepted)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encodeIfPresent(self.bountyWorkerOnboardingDismissed, forKey: .bountyWorkerOnboardingDismissed)
            try container.encodeIfPresent(self.cardsAutoTopUp, forKey: .cardsAutoTopUp)
            try container.encodeNullableIfPresent(self.partnerLeadMessage, forKey: .partnerLeadMessage)
            try container.encodeIfPresent(self.showJoinedWhops, forKey: .showJoinedWhops)
            try container.encodeIfPresent(self.showLevel, forKey: .showLevel)
            try container.encodeIfPresent(self.showLocation, forKey: .showLocation)
            try container.encodeIfPresent(self.showOwnedWhops, forKey: .showOwnedWhops)
            try container.encodeIfPresent(self.showUserRanking, forKey: .showUserRanking)
            try container.encodeIfPresent(self.termsAccepted, forKey: .termsAccepted)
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
        }
    }
}
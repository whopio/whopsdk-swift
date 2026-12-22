import Foundation

extension Requests {
    public struct CreateChannelsRequest: Codable, Hashable, Sendable {
        /// Owning account ID, prefixed `biz_`. Accepted for all channel kinds. Required for community and support channels unless supplied by the credential's account context.
        public let accountId: String?
        /// Create a Chat experience for the community channel. Defaults to false, or true when product_id is supplied.
        public let createExperience: Bool?
        /// Customer ID, prefixed `user_`. Support channels only; requires support management permission. Omit to open your own support conversation.
        public let customerUserId: String?
        /// Your own identifier for the channel, for any channel kind. It must be unique among the account's live channels, and it requires an owning account. If a live channel on the account already has it, that channel is returned with status `200`. Another kind of channel with it returns `409`.
        public let externalId: String?
        /// Image file for a new community channel or a private channel with at least two participant IDs. Group icons: up to 5 MB. Also sets its experience logo, if any.
        public let icon: CreateChannelsRequestIcon?
        /// Channel kind. `private`: one-to-one or group chat. `community`: account-owned chat. `support`: account/customer conversation.
        public let kind: CreateChannelsRequestKind
        /// Display name for a new channel and its Chat experience, if any.
        public let name: String?
        /// Whether app notifications are on for any channel kind. Webhooks fire either way. Defaults to `true`. Used only when a channel is created; change an existing channel with `PATCH /channels/:id`.
        public let notificationsEnabled: Bool?
        /// Other participant IDs, prefixed `user_`, excluding the sender. Required for private channels and accepted only for them. One ID creates a one-to-one conversation; more create a group.
        public let participantUserIds: [String]?
        /// Product ID, prefixed `prod_`, for a community channel. Must belong to the owning account. Requires `experience:attach`. Omit for no product attachment.
        public let productId: String?
        /// Sender ID, prefixed `user_`. Private channels only. Required for account API keys; omit when authenticating as a user. Requires channel management permission on the account.
        public let senderUserId: String?
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            accountId: String? = nil,
            createExperience: Bool? = nil,
            customerUserId: String? = nil,
            externalId: String? = nil,
            icon: CreateChannelsRequestIcon? = nil,
            kind: CreateChannelsRequestKind,
            name: String? = nil,
            notificationsEnabled: Bool? = nil,
            participantUserIds: [String]? = nil,
            productId: String? = nil,
            senderUserId: String? = nil,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.accountId = accountId
            self.createExperience = createExperience
            self.customerUserId = customerUserId
            self.externalId = externalId
            self.icon = icon
            self.kind = kind
            self.name = name
            self.notificationsEnabled = notificationsEnabled
            self.participantUserIds = participantUserIds
            self.productId = productId
            self.senderUserId = senderUserId
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.accountId = try container.decodeIfPresent(String.self, forKey: .accountId)
            self.createExperience = try container.decodeIfPresent(Bool.self, forKey: .createExperience)
            self.customerUserId = try container.decodeIfPresent(String.self, forKey: .customerUserId)
            self.externalId = try container.decodeIfPresent(String.self, forKey: .externalId)
            self.icon = try container.decodeIfPresent(CreateChannelsRequestIcon.self, forKey: .icon)
            self.kind = try container.decode(CreateChannelsRequestKind.self, forKey: .kind)
            self.name = try container.decodeIfPresent(String.self, forKey: .name)
            self.notificationsEnabled = try container.decodeIfPresent(Bool.self, forKey: .notificationsEnabled)
            self.participantUserIds = try container.decodeIfPresent([String].self, forKey: .participantUserIds)
            self.productId = try container.decodeIfPresent(String.self, forKey: .productId)
            self.senderUserId = try container.decodeIfPresent(String.self, forKey: .senderUserId)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encodeIfPresent(self.accountId, forKey: .accountId)
            try container.encodeIfPresent(self.createExperience, forKey: .createExperience)
            try container.encodeIfPresent(self.customerUserId, forKey: .customerUserId)
            try container.encodeIfPresent(self.externalId, forKey: .externalId)
            try container.encodeIfPresent(self.icon, forKey: .icon)
            try container.encode(self.kind, forKey: .kind)
            try container.encodeIfPresent(self.name, forKey: .name)
            try container.encodeIfPresent(self.notificationsEnabled, forKey: .notificationsEnabled)
            try container.encodeIfPresent(self.participantUserIds, forKey: .participantUserIds)
            try container.encodeIfPresent(self.productId, forKey: .productId)
            try container.encodeIfPresent(self.senderUserId, forKey: .senderUserId)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case accountId = "account_id"
            case createExperience = "create_experience"
            case customerUserId = "customer_user_id"
            case externalId = "external_id"
            case icon
            case kind
            case name
            case notificationsEnabled = "notifications_enabled"
            case participantUserIds = "participant_user_ids"
            case productId = "product_id"
            case senderUserId = "sender_user_id"
        }
    }
}
import Foundation

public struct ChannelListItem: Codable, Hashable, Sendable {
    /// Account that owns the channel. `null` when the channel has no account or was removed from your channel list.
    public let account: Nullable<ChannelAccount>
    public let accountId: Nullable<String>
    /// Creation time as an ISO 8601 timestamp.
    public let createdAt: String
    /// When the channel was deleted or removed from your channel list, as an ISO 8601 timestamp. Null for a live channel.
    public let deletedAt: Nullable<String>
    /// Experience ID, prefixed `exp_`. Experience-backed community channels have one. `null` for standalone community, private, and support channels, and for a livestream without an experience.
    public let experienceId: Nullable<String>
    /// Your own identifier for the channel, set when it was created or updated. Null when no identifier is set.
    public let externalId: Nullable<String>
    /// The channel icon. Experience-backed community and livestream channels show the experience logo, falling back to the app icon. Support channels show the account logo. Standalone community and group private channels show their own icon. `null` for one-to-one private channels or when the channel has no image.
    public let icon: Nullable<File>
    /// Existing public channel ID, preserved across REST and chat clients.
    public let id: String
    public let kind: ChannelListItemKind
    /// Latest visible message, or null. Present when include_last_message=true.
    public let lastMessage: Nullable<ChatMessage>?
    /// When the channel last recorded message activity, as an ISO 8601 timestamp. For livestream channels, it matches the creation time of the message in `last_message_id`. `null` when the channel has no recorded message activity.
    public let lastMessageAt: Nullable<String>
    public let lastMessageId: Nullable<String>
    public let members: [ChannelMember]?
    public let membership: Nullable<ChannelMember>
    /// Moderation settings of a community or livestream channel. `null` for private and support channels.
    public let moderation: Nullable<ChannelModeration>
    /// Channel display name. Experience-backed community channels use the experience name. For livestream channels, it matches the livestream title. `null` when the channel has no name.
    public let name: Nullable<String>
    /// Whether app notifications are on. In private, support, and community channels, webhooks fire either way. Always `false` for livestream channels, which send no message notifications or webhooks.
    public let notificationsEnabled: Bool
    public let support: Nullable<ChannelSupportState>
    /// Latest change to the channel or your membership, as an ISO 8601 timestamp. Use this value as updated_after for synchronization.
    public let synchronizedAt: String?
    /// Last channel change as an ISO 8601 timestamp.
    public let updatedAt: String
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        account: Nullable<ChannelAccount>,
        accountId: Nullable<String>,
        createdAt: String,
        deletedAt: Nullable<String>,
        experienceId: Nullable<String>,
        externalId: Nullable<String>,
        icon: Nullable<File>,
        id: String,
        kind: ChannelListItemKind,
        lastMessage: Nullable<ChatMessage>? = nil,
        lastMessageAt: Nullable<String>,
        lastMessageId: Nullable<String>,
        members: [ChannelMember]? = nil,
        membership: Nullable<ChannelMember>,
        moderation: Nullable<ChannelModeration>,
        name: Nullable<String>,
        notificationsEnabled: Bool,
        support: Nullable<ChannelSupportState>,
        synchronizedAt: String? = nil,
        updatedAt: String,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.account = account
        self.accountId = accountId
        self.createdAt = createdAt
        self.deletedAt = deletedAt
        self.experienceId = experienceId
        self.externalId = externalId
        self.icon = icon
        self.id = id
        self.kind = kind
        self.lastMessage = lastMessage
        self.lastMessageAt = lastMessageAt
        self.lastMessageId = lastMessageId
        self.members = members
        self.membership = membership
        self.moderation = moderation
        self.name = name
        self.notificationsEnabled = notificationsEnabled
        self.support = support
        self.synchronizedAt = synchronizedAt
        self.updatedAt = updatedAt
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.account = try container.decode(Nullable<ChannelAccount>.self, forKey: .account)
        self.accountId = try container.decode(Nullable<String>.self, forKey: .accountId)
        self.createdAt = try container.decode(String.self, forKey: .createdAt)
        self.deletedAt = try container.decode(Nullable<String>.self, forKey: .deletedAt)
        self.experienceId = try container.decode(Nullable<String>.self, forKey: .experienceId)
        self.externalId = try container.decode(Nullable<String>.self, forKey: .externalId)
        self.icon = try container.decode(Nullable<File>.self, forKey: .icon)
        self.id = try container.decode(String.self, forKey: .id)
        self.kind = try container.decode(ChannelListItemKind.self, forKey: .kind)
        self.lastMessage = try container.decodeNullableIfPresent(ChatMessage.self, forKey: .lastMessage)
        self.lastMessageAt = try container.decode(Nullable<String>.self, forKey: .lastMessageAt)
        self.lastMessageId = try container.decode(Nullable<String>.self, forKey: .lastMessageId)
        self.members = try container.decodeIfPresent([ChannelMember].self, forKey: .members)
        self.membership = try container.decode(Nullable<ChannelMember>.self, forKey: .membership)
        self.moderation = try container.decode(Nullable<ChannelModeration>.self, forKey: .moderation)
        self.name = try container.decode(Nullable<String>.self, forKey: .name)
        self.notificationsEnabled = try container.decode(Bool.self, forKey: .notificationsEnabled)
        self.support = try container.decode(Nullable<ChannelSupportState>.self, forKey: .support)
        self.synchronizedAt = try container.decodeIfPresent(String.self, forKey: .synchronizedAt)
        self.updatedAt = try container.decode(String.self, forKey: .updatedAt)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.account, forKey: .account)
        try container.encode(self.accountId, forKey: .accountId)
        try container.encode(self.createdAt, forKey: .createdAt)
        try container.encode(self.deletedAt, forKey: .deletedAt)
        try container.encode(self.experienceId, forKey: .experienceId)
        try container.encode(self.externalId, forKey: .externalId)
        try container.encode(self.icon, forKey: .icon)
        try container.encode(self.id, forKey: .id)
        try container.encode(self.kind, forKey: .kind)
        try container.encodeNullableIfPresent(self.lastMessage, forKey: .lastMessage)
        try container.encode(self.lastMessageAt, forKey: .lastMessageAt)
        try container.encode(self.lastMessageId, forKey: .lastMessageId)
        try container.encodeIfPresent(self.members, forKey: .members)
        try container.encode(self.membership, forKey: .membership)
        try container.encode(self.moderation, forKey: .moderation)
        try container.encode(self.name, forKey: .name)
        try container.encode(self.notificationsEnabled, forKey: .notificationsEnabled)
        try container.encode(self.support, forKey: .support)
        try container.encodeIfPresent(self.synchronizedAt, forKey: .synchronizedAt)
        try container.encode(self.updatedAt, forKey: .updatedAt)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case account
        case accountId = "account_id"
        case createdAt = "created_at"
        case deletedAt = "deleted_at"
        case experienceId = "experience_id"
        case externalId = "external_id"
        case icon
        case id
        case kind
        case lastMessage = "last_message"
        case lastMessageAt = "last_message_at"
        case lastMessageId = "last_message_id"
        case members
        case membership
        case moderation
        case name
        case notificationsEnabled = "notifications_enabled"
        case support
        case synchronizedAt = "synchronized_at"
        case updatedAt = "updated_at"
    }
}
import Foundation

public struct NotificationTopic: Codable, Hashable, Sendable {
    /// Whether notifications for this topic are enabled by default when the user has not set a preference.
    public let defaultPreferenceValue: Bool
    /// Human-readable explanation of what notifications in this topic are about. `null` when no description has been set.
    public let description: Nullable<String>
    /// Whether this topic's email is on by default when the user has not set an `email` preference. Usually equals `default_preference_value`; topics that would send an email per payment default off.
    public let emailDefaultValue: Bool
    /// How the topic sends email. `optional` means a preference with channel `email` turns its emails on or off. `always` means its emails are sent whatever the preferences say. `unavailable` means the topic sends no email.
    public let emailDelivery: NotificationTopicEmailDelivery
    /// Whether a preference with no channel also turns this topic's email on or off. When `false`, only a preference with channel `email` changes its email.
    public let everyChannelCoversEmail: Bool
    /// Notification topic ID, prefixed `topic_`. This is the value the notification preference endpoints take as `topic_id`.
    public let id: String
    /// Stable, human-readable name for the category, such as `new-follower`. Unlike `id`, it is the same in every environment, which makes it the value to match on in code and to read in logs. Treat it as an opaque string: the set is open and the casing is historical rather than normalized.
    public let identifier: String
    /// Whether this topic exclusively handles mention-based notifications.
    public let isMention: Bool
    /// Display name shown in notification preference settings.
    public let name: String
    /// How the topic sends push and in-app notifications. `optional` means a preference with channel `mobile` or `in_app` turns them on or off. A `mobile` preference wins over an `in_app` one. `unavailable` means the topic sends no push or in-app notification.
    public let pushDelivery: NotificationTopicPushDelivery
    /// Scope of the topic: whether it applies to an account, a user, or an account's team.
    public let topicType: NotificationTopicTopicType
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        defaultPreferenceValue: Bool,
        description: Nullable<String>,
        emailDefaultValue: Bool,
        emailDelivery: NotificationTopicEmailDelivery,
        everyChannelCoversEmail: Bool,
        id: String,
        identifier: String,
        isMention: Bool,
        name: String,
        pushDelivery: NotificationTopicPushDelivery,
        topicType: NotificationTopicTopicType,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.defaultPreferenceValue = defaultPreferenceValue
        self.description = description
        self.emailDefaultValue = emailDefaultValue
        self.emailDelivery = emailDelivery
        self.everyChannelCoversEmail = everyChannelCoversEmail
        self.id = id
        self.identifier = identifier
        self.isMention = isMention
        self.name = name
        self.pushDelivery = pushDelivery
        self.topicType = topicType
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.defaultPreferenceValue = try container.decode(Bool.self, forKey: .defaultPreferenceValue)
        self.description = try container.decode(Nullable<String>.self, forKey: .description)
        self.emailDefaultValue = try container.decode(Bool.self, forKey: .emailDefaultValue)
        self.emailDelivery = try container.decode(NotificationTopicEmailDelivery.self, forKey: .emailDelivery)
        self.everyChannelCoversEmail = try container.decode(Bool.self, forKey: .everyChannelCoversEmail)
        self.id = try container.decode(String.self, forKey: .id)
        self.identifier = try container.decode(String.self, forKey: .identifier)
        self.isMention = try container.decode(Bool.self, forKey: .isMention)
        self.name = try container.decode(String.self, forKey: .name)
        self.pushDelivery = try container.decode(NotificationTopicPushDelivery.self, forKey: .pushDelivery)
        self.topicType = try container.decode(NotificationTopicTopicType.self, forKey: .topicType)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.defaultPreferenceValue, forKey: .defaultPreferenceValue)
        try container.encode(self.description, forKey: .description)
        try container.encode(self.emailDefaultValue, forKey: .emailDefaultValue)
        try container.encode(self.emailDelivery, forKey: .emailDelivery)
        try container.encode(self.everyChannelCoversEmail, forKey: .everyChannelCoversEmail)
        try container.encode(self.id, forKey: .id)
        try container.encode(self.identifier, forKey: .identifier)
        try container.encode(self.isMention, forKey: .isMention)
        try container.encode(self.name, forKey: .name)
        try container.encode(self.pushDelivery, forKey: .pushDelivery)
        try container.encode(self.topicType, forKey: .topicType)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case defaultPreferenceValue = "default_preference_value"
        case description
        case emailDefaultValue = "email_default_value"
        case emailDelivery = "email_delivery"
        case everyChannelCoversEmail = "every_channel_covers_email"
        case id
        case identifier
        case isMention = "is_mention"
        case name
        case pushDelivery = "push_delivery"
        case topicType = "topic_type"
    }
}
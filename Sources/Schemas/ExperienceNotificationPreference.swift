import Foundation

public struct ExperienceNotificationPreference: Codable, Hashable, Sendable {
    /// What the user is notified about in the experience: `all` notifications, only `mentions`, or `nothing`.
    public let level: ExperienceNotificationPreferenceLevel
    /// What the preference applies to. Echo it back to `PATCH /users/me/preferences/notifications` to change this preference.
    public let scope: NotificationPreferenceScope
    /// Always `experience_notification_preference`.
    public let type: ExperienceNotificationPreferenceType
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        level: ExperienceNotificationPreferenceLevel,
        scope: NotificationPreferenceScope,
        type: ExperienceNotificationPreferenceType,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.level = level
        self.scope = scope
        self.type = type
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.level = try container.decode(ExperienceNotificationPreferenceLevel.self, forKey: .level)
        self.scope = try container.decode(NotificationPreferenceScope.self, forKey: .scope)
        self.type = try container.decode(ExperienceNotificationPreferenceType.self, forKey: .type)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.level, forKey: .level)
        try container.encode(self.scope, forKey: .scope)
        try container.encode(self.type, forKey: .type)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case level
        case scope
        case type
    }
}
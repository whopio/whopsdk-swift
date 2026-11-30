import Foundation

public struct NotificationPreferenceState: Codable, Hashable, Sendable {
    /// What the user is now notified about in this scope, or `null` if the preference was cleared and the scope inherits its default again.
    public let level: Nullable<NotificationPreferenceStateLevel>
    /// The scope that was written, resolved. `null` on a dimension means the preference is not narrowed there.
    public let scope: NotificationPreferenceScope
    /// Which kind of preference was written: `experience_notification_preference` for an experience level, `notification_preference` for a topic override.
    public let type: NotificationPreferenceStateType
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        level: Nullable<NotificationPreferenceStateLevel>,
        scope: NotificationPreferenceScope,
        type: NotificationPreferenceStateType,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.level = level
        self.scope = scope
        self.type = type
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.level = try container.decode(Nullable<NotificationPreferenceStateLevel>.self, forKey: .level)
        self.scope = try container.decode(NotificationPreferenceScope.self, forKey: .scope)
        self.type = try container.decode(NotificationPreferenceStateType.self, forKey: .type)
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
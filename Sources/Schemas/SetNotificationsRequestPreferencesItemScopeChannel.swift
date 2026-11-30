import Foundation

/// Delivery channel the preference applies to. Omit it (or pass `null`) to apply the preference to every channel. Email is the exception when the topic's `every_channel_covers_email` is `false`.
public enum SetNotificationsRequestPreferencesItemScopeChannel: String, Codable, Hashable, CaseIterable, Sendable {
    case inApp = "in_app"
    case mobile
    case email
}
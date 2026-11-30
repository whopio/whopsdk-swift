import Foundation

/// Delivery channel the preference applies to. `null` applies to every channel. Email is the exception when the topic's `every_channel_covers_email` is `false`.
public enum NotificationPreferenceScopeChannel: String, Codable, Hashable, CaseIterable, Sendable {
    case inApp = "in_app"
    case mobile
    case email
}
import Foundation

/// How the topic sends email. `optional` means a preference with channel `email` turns its emails on or off. `always` means its emails are sent whatever the preferences say. `unavailable` means the topic sends no email.
public enum NotificationTopicEmailDelivery: String, Codable, Hashable, CaseIterable, Sendable {
    case optional
    case always
    case unavailable
}
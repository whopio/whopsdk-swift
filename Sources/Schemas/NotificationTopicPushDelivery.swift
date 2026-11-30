import Foundation

/// How the topic sends push and in-app notifications. `optional` means a preference with channel `mobile` or `in_app` turns them on or off. A `mobile` preference wins over an `in_app` one. `unavailable` means the topic sends no push or in-app notification.
public enum NotificationTopicPushDelivery: String, Codable, Hashable, CaseIterable, Sendable {
    case optional
    case unavailable
}
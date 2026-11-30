import Foundation

/// Always `notification_preference`.
public enum UserNotificationPreferenceType: String, Codable, Hashable, CaseIterable, Sendable {
    case notificationPreference = "notification_preference"
}
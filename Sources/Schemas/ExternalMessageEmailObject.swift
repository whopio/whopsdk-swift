import Foundation

/// Always `email_message`.
public enum ExternalMessageEmailObject: String, Codable, Hashable, CaseIterable, Sendable {
    case emailMessage = "email_message"
}
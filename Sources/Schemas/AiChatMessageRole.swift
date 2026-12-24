import Foundation

/// Who sent the message.
public enum AiChatMessageRole: String, Codable, Hashable, CaseIterable, Sendable {
    case user
    case assistant
}
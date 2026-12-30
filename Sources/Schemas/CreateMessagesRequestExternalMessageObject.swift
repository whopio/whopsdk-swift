import Foundation

/// Always `handwritten_card`.
public enum CreateMessagesRequestExternalMessageObject: String, Codable, Hashable, CaseIterable, Sendable {
    case handwrittenCard = "handwritten_card"
}
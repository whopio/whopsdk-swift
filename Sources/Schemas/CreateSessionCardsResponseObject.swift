import Foundation

/// The type of this object. Always `card_session`.
public enum CreateSessionCardsResponseObject: String, Codable, Hashable, CaseIterable, Sendable {
    case cardSession = "card_session"
}
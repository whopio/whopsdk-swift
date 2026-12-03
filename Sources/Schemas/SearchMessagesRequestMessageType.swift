import Foundation

public enum SearchMessagesRequestMessageType: String, Codable, Hashable, CaseIterable, Sendable {
    case regular
    case system
    case automated
}
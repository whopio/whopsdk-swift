import Foundation

public enum SearchMessagesRequestDirection: String, Codable, Hashable, CaseIterable, Sendable {
    case asc
    case desc
}
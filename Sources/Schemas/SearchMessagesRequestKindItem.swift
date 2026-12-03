import Foundation

public enum SearchMessagesRequestKindItem: String, Codable, Hashable, CaseIterable, Sendable {
    case `private`
    case community
}
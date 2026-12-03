import Foundation

public enum SearchMessagesRequestContentTypesItem: String, Codable, Hashable, CaseIterable, Sendable {
    case image
    case video
    case audio
    case file
    case poll
    case link
    case embed
}
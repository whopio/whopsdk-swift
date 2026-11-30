import Foundation

public enum ListChannelsRequestIncludeMembers: String, Codable, Hashable, CaseIterable, Sendable {
    case current
    case currentAndDeleted = "current_and_deleted"
}
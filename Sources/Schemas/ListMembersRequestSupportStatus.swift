import Foundation

public enum ListMembersRequestSupportStatus: String, Codable, Hashable, CaseIterable, Sendable {
    case needsReply = "needs_reply"
    case responded
    case resolved
}
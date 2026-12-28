import Foundation

public enum ListLivestreamsRequestOrder: String, Codable, Hashable, CaseIterable, Sendable {
    case createdAt = "created_at"
    case startedAt = "started_at"
    case scheduledAt = "scheduled_at"
}
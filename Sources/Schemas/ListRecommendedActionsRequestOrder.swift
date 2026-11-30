import Foundation

public enum ListRecommendedActionsRequestOrder: String, Codable, Hashable, CaseIterable, Sendable {
    case createdAt = "created_at"
    case runStartedAt = "run_started_at"
    case lift
}
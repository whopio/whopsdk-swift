import Foundation

public enum ListRecommendedActionsRequestStatusesItem: String, Codable, Hashable, CaseIterable, Sendable {
    case preparing
    case ready
    case running
    case executed
    case failed
    case dismissed
    case superseded
}
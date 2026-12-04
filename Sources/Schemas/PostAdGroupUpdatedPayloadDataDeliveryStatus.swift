import Foundation

/// Whether ads in this ad group are delivering right now, and if not, why. When several states apply at once, the highest-precedence one is returned.
public enum PostAdGroupUpdatedPayloadDataDeliveryStatus: String, Codable, Hashable, CaseIterable, Sendable {
    case rejected
    case draft
    case paused
    case inReview = "in_review"
    case processing
    case reviseContent = "revise_content"
    case issues
    case scheduled
    case completed
    case offSchedule = "off_schedule"
    case learning
    case active
}
import Foundation

/// Whether the ad is delivering right now, and if not, why. When several states apply at once, the highest-precedence one is returned.
public enum PostAdUpdatedPayloadDataDeliveryStatus: String, Codable, Hashable, CaseIterable, Sendable {
    case rejected
    case inReview = "in_review"
    case draft
    case paused
    case processing
    case reviseContent = "revise_content"
    case issues
    case scheduled
    case completed
    case offSchedule = "off_schedule"
    case learning
    case active
    case pendingApproval = "pending_approval"
    case declined
}
import Foundation

/// Whether the campaign's ads are delivering right now, and if not, why. Content review is in_review; a campaign waiting to start is processing. Account billing failures set payment_failed without changing the configured status. Successful payment retry clears that block and recalculates delivery. When several states apply at once, the highest-precedence one is returned.
public enum PostAdCampaignPaymentFailedPayloadDataDeliveryStatus: String, Codable, Hashable, CaseIterable, Sendable {
    case paymentFailed = "payment_failed"
    case rejected
    case draft
    case paused
    case inReview = "in_review"
    case learning
    case processing
    case reviseContent = "revise_content"
    case issues
    case scheduled
    case completed
    case offSchedule = "off_schedule"
    case active
}
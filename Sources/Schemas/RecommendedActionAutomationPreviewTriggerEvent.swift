import Foundation

/// The event that enrolls a member in the automation. `null` when members are enrolled by hand.
public enum RecommendedActionAutomationPreviewTriggerEvent: String, Codable, Hashable, CaseIterable, Sendable {
    case paymentSucceeded = "payment.succeeded"
    case paymentFailed = "payment.failed"
    case membershipActivated = "membership.activated"
    case membershipTrialEndingSoon = "membership.trial_ending_soon"
    case membershipCancelAtPeriodEndChanged = "membership.cancel_at_period_end_changed"
    case memberCreated = "member.created"
    case invoiceCreated = "invoice.created"
    case invoicePaid = "invoice.paid"
    case invoicePastDue = "invoice.past_due"
    case refundCreated = "refund.created"
    case disputeCreated = "dispute.created"
    case resolutionCenterCaseCreated = "resolution_center_case.created"
    case resolutionCenterCaseDecided = "resolution_center_case.decided"
    case courseLessonInteractionCompleted = "course_lesson_interaction.completed"
    case eventsCreated = "events.created"
    case shipmentCreated = "shipment.created"
    case shipmentUpdated = "shipment.updated"
}
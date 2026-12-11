import Foundation

/// `pending` while payment or application is unresolved, `applied` once the variant changes, or `failed` if the charge failed or was canceled. Whop keeps reconciling unresolved payments after 24 hours and refunds any capture after that window. `refund_processing`, `refunded`, and `refund_failed` mean the charge succeeded but the change could not apply.
public enum LatestMembershipVariantChangeStatus: String, Codable, Hashable, CaseIterable, Sendable {
    case pending
    case applied
    case failed
    case refundProcessing = "refund_processing"
    case refundFailed = "refund_failed"
    case refunded
}
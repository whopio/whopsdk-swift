import Foundation

/// Whether the ad is enabled. `active` and `paused` are set by you. `in_review` and `rejected` come from ad review. An ad that another user adds to the campaign starts as `pending_approval`. It becomes `active` when the business approves it. It becomes `declined` when the business declines it.
public enum PostAdUpdatedPayloadDataStatus: String, Codable, Hashable, CaseIterable, Sendable {
    case active
    case paused
    case inReview = "in_review"
    case rejected
    case pendingApproval = "pending_approval"
    case declined
}
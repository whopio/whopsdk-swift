import Foundation

/// Your claim of this link. `succeeded` means the money is in your balance. `pending` means an on-chain send is still finishing. `in_review` means Whop is checking the payment. After the check, the money reaches your balance, or the claim fails and the money goes back to the sender.
public enum ClaimClaimLinksResponseClaimStatus: String, Codable, Hashable, CaseIterable, Sendable {
    case succeeded
    case pending
    case inReview = "in_review"
}
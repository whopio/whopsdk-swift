import Foundation

/// The card status. `frozen` cards decline every purchase until unfrozen. `invited`, `pending` and `manual_review` mean the card is waiting for the cardholder to finish onboarding or review. `denied` means the issuer declined the cardholder, so the card will never be issued.
public enum PostCardCanceledPayloadDataStatus: String, Codable, Hashable, CaseIterable, Sendable {
    case active
    case frozen
    case canceled
    case invited
    case pending
    case manualReview = "manual_review"
    case denied
}
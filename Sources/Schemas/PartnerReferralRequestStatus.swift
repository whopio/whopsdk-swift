import Foundation

/// The approval state, or `null` for requests without an approval process. A lead offer that gets no answer before `expires_at` becomes `cancelled`. A lead a partner holds is `not_started` until its business submits a setup step, then `pending`. It becomes `accepted` once a setup step is approved and the business has made sales.
public enum PartnerReferralRequestStatus: String, Codable, Hashable, CaseIterable, Sendable {
    case notStarted = "not_started"
    case pending
    case accepted
    case denied
    case cancelled
}
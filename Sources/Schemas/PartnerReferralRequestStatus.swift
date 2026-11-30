import Foundation

/// The approval state, or `null` for requests without an approval process. A lead offer that gets no answer before `expires_at` becomes `cancelled`.
public enum PartnerReferralRequestStatus: String, Codable, Hashable, CaseIterable, Sendable {
    case pending
    case accepted
    case denied
    case cancelled
}
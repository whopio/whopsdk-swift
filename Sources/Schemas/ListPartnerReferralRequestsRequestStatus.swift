import Foundation

public enum ListPartnerReferralRequestsRequestStatus: String, Codable, Hashable, CaseIterable, Sendable {
    case notStarted = "not_started"
    case pending
    case accepted
    case denied
    case cancelled
}
import Foundation

/// The delivery status for this email.
public enum ExternalMessageEmailStatus: String, Codable, Hashable, CaseIterable, Sendable {
    case received
    case spam
    case virus
    case queued
    case sent
    case delivered
    case bounced
    case complained
    case failed
    case refusedUnsubscribed = "refused_unsubscribed"
    case refusedRateLimited = "refused_rate_limited"
    case refusedSpam = "refused_spam"
    case delayed
}
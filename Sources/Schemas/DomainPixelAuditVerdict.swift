import Foundation

/// The result of the latest audit. `healthy`: tracking works on the pages checked. `issues_found`: the audit proved problems the account has to fix. `needs_review`: the audit found likely problems it could not prove.
public enum DomainPixelAuditVerdict: String, Codable, Hashable, CaseIterable, Sendable {
    case healthy
    case issuesFound = "issues_found"
    case needsReview = "needs_review"
}
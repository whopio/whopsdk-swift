import Foundation

/// Whether an audit is running now. `running`: a new audit is checking the site, and its result replaces this one when it finishes. `idle`: no audit is running.
public enum DomainPixelAuditStatus: String, Codable, Hashable, CaseIterable, Sendable {
    case running
    case idle
}
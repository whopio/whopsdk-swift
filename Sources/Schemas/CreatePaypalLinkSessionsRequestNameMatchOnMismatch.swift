import Foundation

/// Use `reject` to require a name match or `accept` to skip matching for this session.
public enum CreatePaypalLinkSessionsRequestNameMatchOnMismatch: String, Codable, Hashable, CaseIterable, Sendable {
    case reject
    case accept
}
import Foundation

/// `pending` while the recap is being generated and `ready` once it is. `unavailable` when the livestream has not ended, had no chat, or the recap could not be started. Retrieve the livestream again later while it is `pending`, or to retry a recap that could not be started.
public enum LivestreamRecapStatus: String, Codable, Hashable, CaseIterable, Sendable {
    case pending
    case ready
    case unavailable
}
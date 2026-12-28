import Foundation

/// Where the livestream is in its lifecycle. `scheduled` until the host goes live, `live` while it streams, and `ended` after. A scheduled livestream that does not start within an hour of `scheduled_at` is deleted.
public enum LivestreamStatus: String, Codable, Hashable, CaseIterable, Sendable {
    case scheduled
    case live
    case ended
}
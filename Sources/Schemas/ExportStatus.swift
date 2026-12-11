import Foundation

/// `pending` or `processing` while generating, `completed` when finished, `failed` on error, or `expired` after Whop deletes the file.
public enum ExportStatus: String, Codable, Hashable, CaseIterable, Sendable {
    case pending
    case processing
    case completed
    case failed
    case expired
}
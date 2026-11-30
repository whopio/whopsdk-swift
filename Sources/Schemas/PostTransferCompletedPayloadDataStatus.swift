import Foundation

/// Current transfer status. A transfer can be created `processing`. Most settle a few seconds later. A transfer held for review settles when the review decides. Most reviews decide within a minute. A few take several hours. Poll Retrieve Transfer or listen for the `transfer.completed` and `transfer.failed` webhooks instead of treating the create response as final. `succeeded` and `failed` are final.
public enum PostTransferCompletedPayloadDataStatus: String, Codable, Hashable, CaseIterable, Sendable {
    case processing
    case succeeded
    case failed
}
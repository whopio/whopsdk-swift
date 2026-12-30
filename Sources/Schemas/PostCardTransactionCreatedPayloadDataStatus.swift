import Foundation

/// Current status of the transaction.
public enum PostCardTransactionCreatedPayloadDataStatus: String, Codable, Hashable, CaseIterable, Sendable {
    case pending
    case completed
    case reversed
    case declined
}
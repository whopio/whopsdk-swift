import Foundation

/// The kind of card transaction. Always `spend` today.
public enum PostCardTransactionCompletedPayloadDataTransactionType: String, Codable, Hashable, CaseIterable, Sendable {
    case spend
}
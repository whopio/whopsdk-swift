import Foundation

/// The kind of card transaction. Always `spend` today.
public enum PostCardTransactionDeclinedPayloadDataTransactionType: String, Codable, Hashable, CaseIterable, Sendable {
    case spend
}
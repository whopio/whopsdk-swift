import Foundation

/// The kind of card transaction. Always `spend` today.
public enum PostCardTransactionReversedPayloadDataTransactionType: String, Codable, Hashable, CaseIterable, Sendable {
    case spend
}
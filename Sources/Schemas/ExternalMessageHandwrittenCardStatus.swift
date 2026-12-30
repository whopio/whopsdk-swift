import Foundation

/// Status of the card. A `canceled` card is refunded and never mailed.
public enum ExternalMessageHandwrittenCardStatus: String, Codable, Hashable, CaseIterable, Sendable {
    case processing
    case mailed
    case canceled
}
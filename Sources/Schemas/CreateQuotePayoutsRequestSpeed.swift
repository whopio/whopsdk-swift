import Foundation

/// How fast the funds should arrive. A US bank account saved once can be paid at either speed: `standard` goes over ACH and `instant` over RTP, which the bank must support.
public enum CreateQuotePayoutsRequestSpeed: String, Codable, Hashable, CaseIterable, Sendable {
    case standard
    case instant
}
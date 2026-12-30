import Foundation

/// How the card was used. `presentment` is a normal purchase at a staffed terminal. `ecommerce` is online and `moto` is by mail or phone. Null for other methods.
public enum CardTransactionAuthorizationMethod: String, Codable, Hashable, CaseIterable, Sendable {
    case ecommerce
    case presentment
    case moto
    case unattendedTerminal = "unattended_terminal"
    case verification
}
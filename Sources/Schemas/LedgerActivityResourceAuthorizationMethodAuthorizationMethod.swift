import Foundation

/// How the card was used. `presentment` is a normal purchase at a staffed terminal. `ecommerce` is online and `moto` is by mail or phone. Null for other methods. Null when the caller cannot read this card. Reading it needs the payout:account:read scope, and a caller limited to their own cards cannot read other cards.
public enum LedgerActivityResourceAuthorizationMethodAuthorizationMethod: String, Codable, Hashable, CaseIterable, Sendable {
    case ecommerce
    case presentment
    case moto
    case unattendedTerminal = "unattended_terminal"
    case verification
}
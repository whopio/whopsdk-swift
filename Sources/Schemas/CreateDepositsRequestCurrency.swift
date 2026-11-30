import Foundation

/// Bank account currency to set up for the destination. A USD account is always set up. Pass `cad` once to also set up a CAD account. After that, every request returns the details of all set-up currencies.
public enum CreateDepositsRequestCurrency: String, Codable, Hashable, CaseIterable, Sendable {
    case usd
    case cad
}
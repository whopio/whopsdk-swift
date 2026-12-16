import Foundation

/// Bank account currency to set up for the destination. A USD account is always set up. Pass `cad` or `mxn` once to also set up an account in that currency. After that, every request returns the details of all set-up currencies.
public enum CreateDepositsRequestCurrency: String, Codable, Hashable, CaseIterable, Sendable {
    case usd
    case cad
    case mxn
}
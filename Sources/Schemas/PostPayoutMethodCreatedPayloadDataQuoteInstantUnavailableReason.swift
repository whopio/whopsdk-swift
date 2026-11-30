import Foundation

/// Why instant delivery is unavailable. `new_payout_method_hold` means the payout method is within its initial instant delivery hold. `minimum_crypto_sales_not_met` means the account has not reached the sales requirement for instant cryptocurrency payouts. `null` means neither restriction applies.
public enum PostPayoutMethodCreatedPayloadDataQuoteInstantUnavailableReason: String, Codable, Hashable, CaseIterable, Sendable {
    case minimumCryptoSalesNotMet = "minimum_crypto_sales_not_met"
    case newPayoutMethodHold = "new_payout_method_hold"
}
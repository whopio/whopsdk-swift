import Foundation

/// The merchant of record for the account's payments. `whop` means Whop is the merchant of record and the account can switch. `null` means Whop is the merchant of record and the account cannot switch. `pending` means the account switched and waits for approval. Checkout takes no payments until then. `rejected` means the payment provider declined the account. Checkout takes no payments. Contact support. `account` means the account is the merchant of record.
public enum RetrievePreferencesResponseMerchantOfRecord: String, Codable, Hashable, CaseIterable, Sendable {
    case whop
    case pending
    case rejected
    case account
}
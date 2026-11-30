import Foundation

/// Category of the payout route that this method belongs to. Set only when `generic_only` is true and this country lists methods by payout route. `null` for every other method.
public enum ListSupportedMethodsResponseDataItemCategory: String, Codable, Hashable, CaseIterable, Sendable {
    case bankDeposit = "bank_deposit"
    case crypto
    case paymentApp = "payment_app"
}
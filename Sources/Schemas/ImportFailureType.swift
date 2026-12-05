import Foundation

/// The data type of the record that failed.
public enum ImportFailureType: String, Codable, Hashable, CaseIterable, Sendable {
    case customers
    case products
    case quotes
    case invoices
    case subscriptions
    case paymentMethods = "payment_methods"
}
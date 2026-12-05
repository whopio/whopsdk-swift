import Foundation

/// The data types this import covers.
public enum ImportTypesItem: String, Codable, Hashable, CaseIterable, Sendable {
    case customers
    case products
    case quotes
    case invoices
    case subscriptions
    case paymentMethods = "payment_methods"
}
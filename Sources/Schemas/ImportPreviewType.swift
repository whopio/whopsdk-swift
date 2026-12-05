import Foundation

/// The data type these counts are for.
public enum ImportPreviewType: String, Codable, Hashable, CaseIterable, Sendable {
    case customers
    case products
    case quotes
    case invoices
    case subscriptions
    case paymentMethods = "payment_methods"
}
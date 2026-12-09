import Foundation

public enum CreateImportsRequestTypesItem: String, Codable, Hashable, CaseIterable, Sendable {
    case customers
    case products
    case quotes
    case invoices
    case subscriptions
}
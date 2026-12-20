import Foundation

/// Kind of product the tax code applies to.
public enum AccountDefaultProductTaxCodeProductType: String, Codable, Hashable, CaseIterable, Sendable {
    case physical
    case digital
    case services
}
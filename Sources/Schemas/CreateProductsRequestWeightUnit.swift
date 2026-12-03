import Foundation

/// Unit of weight.
public enum CreateProductsRequestWeightUnit: String, Codable, Hashable, CaseIterable, Sendable {
    case g
    case kg
    case oz
    case lb
}
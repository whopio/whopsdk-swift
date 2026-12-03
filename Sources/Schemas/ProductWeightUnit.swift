import Foundation

/// Unit of weight.
public enum ProductWeightUnit: String, Codable, Hashable, CaseIterable, Sendable {
    case g
    case kg
    case oz
    case lb
}
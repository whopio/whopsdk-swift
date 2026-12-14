import Foundation

/// The unit of `weight`.
public enum ShipmentLabelParcelWeightUnit: String, Codable, Hashable, CaseIterable, Sendable {
    case oz
    case lb
    case g
    case kg
}
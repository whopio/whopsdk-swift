import Foundation

/// The unit of `length`, `width` and `height`.
public enum ShipmentLabelParcelDimensionUnit: String, Codable, Hashable, CaseIterable, Sendable {
    case `in`
    case cm
}
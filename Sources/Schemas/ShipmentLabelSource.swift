import Foundation

/// `whop` for a label bought through Whop, `external` for a tracking number added directly.
public enum ShipmentLabelSource: String, Codable, Hashable, CaseIterable, Sendable {
    case whop
    case external
}
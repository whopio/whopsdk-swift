import Foundation

/// The file format of the label at `label_url`. `null` for an external label and until purchased.
public enum ShipmentLabelLabelFormat: String, Codable, Hashable, CaseIterable, Sendable {
    case pdf
    case png
}
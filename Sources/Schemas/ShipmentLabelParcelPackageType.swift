import Foundation

/// How the parcel is packed. A `poly_mailer` sent without a `height` is rated at the carriers' minimum height.
public enum ShipmentLabelParcelPackageType: String, Codable, Hashable, CaseIterable, Sendable {
    case box
    case polyMailer = "poly_mailer"
}
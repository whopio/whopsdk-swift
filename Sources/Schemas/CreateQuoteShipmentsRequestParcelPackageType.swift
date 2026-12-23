import Foundation

/// Defaults to `box`. A `poly_mailer` needs no `height`.
public enum CreateQuoteShipmentsRequestParcelPackageType: String, Codable, Hashable, CaseIterable, Sendable {
    case box
    case polyMailer = "poly_mailer"
}
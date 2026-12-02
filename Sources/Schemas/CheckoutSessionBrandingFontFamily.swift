import Foundation

/// The font the seller chose.
public enum CheckoutSessionBrandingFontFamily: String, Codable, Hashable, CaseIterable, Sendable {
    case system
    case roboto
    case openSans = "open_sans"
}
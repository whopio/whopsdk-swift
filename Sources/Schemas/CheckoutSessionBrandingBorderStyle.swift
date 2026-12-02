import Foundation

/// The corner style the seller chose.
public enum CheckoutSessionBrandingBorderStyle: String, Codable, Hashable, CaseIterable, Sendable {
    case rounded
    case pill
    case rectangular
}
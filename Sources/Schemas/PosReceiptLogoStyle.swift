import Foundation

/// Black and white conversion of the logo. `shaded` keeps gray tones as dots. `sharp` prints each pixel black or white.
public enum PosReceiptLogoStyle: String, Codable, Hashable, CaseIterable, Sendable {
    case shaded
    case sharp
}
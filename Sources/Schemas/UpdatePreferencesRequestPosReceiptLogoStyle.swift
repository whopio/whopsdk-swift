import Foundation

/// Black and white conversion of the logo.
public enum UpdatePreferencesRequestPosReceiptLogoStyle: String, Codable, Hashable, CaseIterable, Sendable {
    case shaded
    case sharp
}
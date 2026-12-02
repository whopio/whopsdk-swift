import Foundation

/// Destination of the QR code.
public enum UpdatePreferencesRequestPosReceiptQrCodesItemType: String, Codable, Hashable, CaseIterable, Sendable {
    case reviews
    case website
    case instagram
    case tiktok
    case x
    case custom
}
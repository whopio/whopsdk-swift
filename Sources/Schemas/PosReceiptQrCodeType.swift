import Foundation

/// Destination of the QR code. `reviews` and `website` open the account's store page. `instagram`, `tiktok` and `x` open the profile in `value`. `custom` opens the HTTPS link in `value`.
public enum PosReceiptQrCodeType: String, Codable, Hashable, CaseIterable, Sendable {
    case reviews
    case website
    case instagram
    case tiktok
    case x
    case custom
}
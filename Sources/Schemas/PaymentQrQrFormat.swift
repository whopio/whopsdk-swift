import Foundation

/// How to show `qr_code`. `text` means draw a QR code from it. `png_base64` means it is a base64-encoded PNG image. Show it as it is. Present whenever `qr_code` is.
public enum PaymentQrQrFormat: String, Codable, Hashable, CaseIterable, Sendable {
    case text
    case pngBase64 = "png_base64"
}
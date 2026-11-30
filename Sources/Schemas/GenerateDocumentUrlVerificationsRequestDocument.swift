import Foundation

/// Image to download: the `front` or `back` of the identity document, or the `selfie`. A passport has no `back`.
public enum GenerateDocumentUrlVerificationsRequestDocument: String, Codable, Hashable, CaseIterable, Sendable {
    case front
    case back
    case selfie
}
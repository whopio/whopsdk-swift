import Foundation

/// Image that the link downloads.
public enum GenerateDocumentUrlVerificationsResponseDocument: String, Codable, Hashable, CaseIterable, Sendable {
    case front
    case back
    case selfie
}
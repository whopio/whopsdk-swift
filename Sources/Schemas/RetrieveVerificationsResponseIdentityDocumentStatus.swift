import Foundation

/// Review result of the document. `pending` until the review ends.
public enum RetrieveVerificationsResponseIdentityDocumentStatus: String, Codable, Hashable, CaseIterable, Sendable {
    case pending
    case approved
    case rejected
}
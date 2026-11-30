import Foundation

/// Review result of the document. `pending` until the review ends.
public enum ListVerificationsResponseDataItemIdentityDocumentStatus: String, Codable, Hashable, CaseIterable, Sendable {
    case pending
    case approved
    case rejected
}
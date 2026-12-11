import Foundation

/// The webhook event type
public enum PostAccountDeletedPayloadType: String, Codable, Hashable, CaseIterable, Sendable {
    case accountDeleted = "account.deleted"
}
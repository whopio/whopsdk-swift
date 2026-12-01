import Foundation

/// Must be `pending_information`.
public enum UpdatePreferencesRequestAdsCertificationsValueStatus: String, Codable, Hashable, CaseIterable, Sendable {
    case pendingInformation = "pending_information"
}
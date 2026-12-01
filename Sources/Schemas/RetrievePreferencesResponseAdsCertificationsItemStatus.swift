import Foundation

/// `not_started` until the account applies, `pending_information` while an application waits for answers, and `approved` once every field is answered. `denied` appears only on applications Whop closed.
public enum RetrievePreferencesResponseAdsCertificationsItemStatus: String, Codable, Hashable, CaseIterable, Sendable {
    case notStarted = "not_started"
    case pendingInformation = "pending_information"
    case approved
    case denied
}
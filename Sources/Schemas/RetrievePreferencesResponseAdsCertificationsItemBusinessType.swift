import Foundation

/// The kind of business on the latest application. `null` until the account applies.
public enum RetrievePreferencesResponseAdsCertificationsItemBusinessType: String, Codable, Hashable, CaseIterable, Sendable {
    case onlinePharmacy = "online_pharmacy"
    case pharmaceuticalManufacturer = "pharmaceutical_manufacturer"
    case telehealthProvider = "telehealth_provider"
}
import Foundation

/// The kind of certified business.
public enum AdsCertificationBusinessType: String, Codable, Hashable, CaseIterable, Sendable {
    case onlinePharmacy = "online_pharmacy"
    case pharmaceuticalManufacturer = "pharmaceutical_manufacturer"
    case telehealthProvider = "telehealth_provider"
}
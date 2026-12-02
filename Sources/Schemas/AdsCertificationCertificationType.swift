import Foundation

/// The certification, such as `prescription_drug_ads` for a LegitScript certification.
public enum AdsCertificationCertificationType: String, Codable, Hashable, CaseIterable, Sendable {
    case prescriptionDrugAds = "prescription_drug_ads"
}
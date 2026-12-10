import Foundation

public enum AccountTaxValidationStatus: String, Codable, Hashable, CaseIterable, Sendable {
    case unverified
    case checking
    case verified
    case needsCorrection = "needs_correction"
}
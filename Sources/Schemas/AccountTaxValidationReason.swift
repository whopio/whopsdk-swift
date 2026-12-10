import Foundation

public enum AccountTaxValidationReason: String, Codable, Hashable, CaseIterable, Sendable {
    case invalidFormat = "invalid_format"
}
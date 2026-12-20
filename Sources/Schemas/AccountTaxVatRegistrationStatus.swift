import Foundation

/// Whether the business confirmed it is registered for VAT, GST or a similar tax. `unanswered` until someone confirms, and again after a tax ID change contradicts the answer. `null` when the account has no payments setup.
public enum AccountTaxVatRegistrationStatus: String, Codable, Hashable, CaseIterable, Sendable {
    case registered
    case notRegistered = "not_registered"
    case unanswered
}
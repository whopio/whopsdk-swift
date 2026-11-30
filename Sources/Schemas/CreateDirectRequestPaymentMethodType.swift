import Foundation

/// The kind of payment method; the member named after it carries the credential.
public enum CreateDirectRequestPaymentMethodType: String, Codable, Hashable, CaseIterable, Sendable {
    case card
}
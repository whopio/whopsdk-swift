import Foundation

/// The kind of payment method; the member named after it carries the credential.
public enum CreateDirectRequestPaymentMethodTypeType: String, Codable, Hashable, CaseIterable, Sendable {
    case card
}
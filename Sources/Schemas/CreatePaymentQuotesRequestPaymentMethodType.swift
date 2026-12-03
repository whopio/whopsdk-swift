import Foundation

/// The kind of payment the quote prices.
public enum CreatePaymentQuotesRequestPaymentMethodType: String, Codable, Hashable, CaseIterable, Sendable {
    case cardPresent = "card_present"
}
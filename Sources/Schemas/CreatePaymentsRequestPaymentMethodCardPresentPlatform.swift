import Foundation

/// The platform the reader runs on. Tap to Pay is offered in different countries on each platform, so Whop checks the account against the named one, as the card_present session does.
public enum CreatePaymentsRequestPaymentMethodCardPresentPlatform: String, Codable, Hashable, CaseIterable, Sendable {
    case ios
    case android
}
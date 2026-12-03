import Foundation

/// The Tap to Pay platform to answer for.
public enum RequestCardPresentOnboardingPaymentMethodTypesRequestPlatform: String, Codable, Hashable, CaseIterable, Sendable {
    case ios
    case android
}
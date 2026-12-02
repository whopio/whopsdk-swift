import Foundation

/// The platform the session was created for.
public enum PaymentMethodTypeSessionCardPresentReaderPlatform: String, Codable, Hashable, CaseIterable, Sendable {
    case ios
    case android
}
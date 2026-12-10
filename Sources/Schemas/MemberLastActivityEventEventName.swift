import Foundation

/// The event.
public enum MemberLastActivityEventEventName: String, Codable, Hashable, CaseIterable, Sendable {
    case paymentCompleted = "payment.completed"
    case paymentDisputed = "payment.disputed"
    case paymentResolutionCreated = "payment.resolution.created"
    case pixelCheckoutStarted = "pixel.checkout_started"
    case pixelCustom = "pixel.custom"
}
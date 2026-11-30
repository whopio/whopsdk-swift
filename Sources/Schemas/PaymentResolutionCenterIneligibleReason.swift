import Foundation

/// Why the buyer cannot open a Resolution Center case on this payment with `POST /resolution_center_cases`, or null when they can. `already_opened`: a case is already open or was decided (a withdrawn case does not count). `unsupported_payment_processor`: the payment method does not support cases. `out_of_date`: the window to open a case has passed. `not_paid`: the payment is not `paid`. `free`: nothing was charged. `already_refunded`: some of it has been refunded.
public enum PaymentResolutionCenterIneligibleReason: String, Codable, Hashable, CaseIterable, Sendable {
    case alreadyOpened = "already_opened"
    case unsupportedPaymentProcessor = "unsupported_payment_processor"
    case outOfDate = "out_of_date"
    case notPaid = "not_paid"
    case free
    case alreadyRefunded = "already_refunded"
}
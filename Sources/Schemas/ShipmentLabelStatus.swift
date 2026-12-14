import Foundation

/// `awaiting_payment` until you pay for the label. `purchasing` while Whop buys the label. `purchased` once the label exists, and always for an external label. `voiding` while Whop waits for the carrier to refund a void. `voided` after a refund.
public enum ShipmentLabelStatus: String, Codable, Hashable, CaseIterable, Sendable {
    case awaitingPayment = "awaiting_payment"
    case purchasing
    case purchased
    case voiding
    case voided
}
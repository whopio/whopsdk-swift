import Foundation

/// Other features this application also applies for. They are reviewed with it. `paypal` is PayPal payments through Whop. `checkout_limit` is a higher maximum price per checkout. Present on individual application responses.
public enum FinancingApplicationAlsoAppliedForItem: String, Codable, Hashable, CaseIterable, Sendable {
    case paypal
    case checkoutLimit = "checkout_limit"
}
import Foundation

public enum ListPaymentMethodsRequestBillingAddressLevel: String, Codable, Hashable, CaseIterable, Sendable {
    case full
    case minimal
    case none
}
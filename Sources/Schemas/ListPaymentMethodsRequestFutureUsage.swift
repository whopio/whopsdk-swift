import Foundation

public enum ListPaymentMethodsRequestFutureUsage: String, Codable, Hashable, CaseIterable, Sendable {
    case offSession = "off_session"
    case onSession = "on_session"
}
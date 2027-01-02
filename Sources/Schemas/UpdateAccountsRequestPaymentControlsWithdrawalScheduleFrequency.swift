import Foundation

/// How often the balance withdraws automatically. `manual` turns automatic withdrawals off.
public enum UpdateAccountsRequestPaymentControlsWithdrawalScheduleFrequency: String, Codable, Hashable, CaseIterable, Sendable {
    case manual
    case weekly
    case monthly
    case daily
}
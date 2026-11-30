import Foundation

/// The modes the caller can change to through `PATCH`. Empty when `adjustable` is false.
public enum AccountSubaccountFeeModeAvailableModesItem: String, Codable, Hashable, CaseIterable, Sendable {
    case inherit
    case subaccountRates = "subaccount_rates"
    case subaccountRatesCollectDifference = "subaccount_rates_collect_difference"
}
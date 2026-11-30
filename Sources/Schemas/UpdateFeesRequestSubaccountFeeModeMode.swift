import Foundation

/// How this account charges its subaccounts. `inherit` charges subaccounts this account's rates. `subaccount_rates` charges subaccounts their own rates. `subaccount_rates_collect_difference` charges subaccounts their own rates. With `subaccount_rates_collect_difference`, this account receives the amount above its own rate.
public enum UpdateFeesRequestSubaccountFeeModeMode: String, Codable, Hashable, CaseIterable, Sendable {
    case inherit
    case subaccountRates = "subaccount_rates"
    case subaccountRatesCollectDifference = "subaccount_rates_collect_difference"
}
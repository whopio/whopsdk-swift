import Foundation

/// Why the status is `unsupported`. `country_unsupported`: Tap to Pay on Android is not offered in `business_country`. `business_country_mismatch`: the payment account cannot take in-person payments at a business address in `business_country`. `account_unsupported`: the account or its payment account does not allow it. Null when the status is not `unsupported`.
public enum CardPresentOnboardingAndroidUnsupportedReason: String, Codable, Hashable, CaseIterable, Sendable {
    case countryUnsupported = "country_unsupported"
    case businessCountryMismatch = "business_country_mismatch"
    case accountUnsupported = "account_unsupported"
}
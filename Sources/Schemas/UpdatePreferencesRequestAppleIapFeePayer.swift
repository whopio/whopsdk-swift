import Foundation

/// Who pays Apple's 30% fee on one-time purchases made in the Whop iOS app. Set it to `company` to sell at the product's own price and pay the fee from the sale. Set it to `buyer` to add about 43% to the iOS price, so the buyer pays the fee. Requires the `company:update` scope on your API key.
public enum UpdatePreferencesRequestAppleIapFeePayer: String, Codable, Hashable, CaseIterable, Sendable {
    case buyer
    case company
}
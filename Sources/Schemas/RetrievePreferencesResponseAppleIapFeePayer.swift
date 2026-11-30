import Foundation

/// Who pays Apple's 30% fee on one-time purchases made in the Whop iOS app. `buyer` (the default) adds about 43% to the iOS price, so the buyer pays the fee. `company` keeps the product's own price, and the fee comes out of the sale.
public enum RetrievePreferencesResponseAppleIapFeePayer: String, Codable, Hashable, CaseIterable, Sendable {
    case buyer
    case company
}
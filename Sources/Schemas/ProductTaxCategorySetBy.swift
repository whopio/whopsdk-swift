import Foundation

/// Who set `tax_category`. `self` means the account set it and can change it. `whop` means Whop set it, and an update that sends a different category returns a `409`. `null` when `tax_category` is `null`.
public enum ProductTaxCategorySetBy: String, Codable, Hashable, CaseIterable, Sendable {
    case `self`
    case whop
}
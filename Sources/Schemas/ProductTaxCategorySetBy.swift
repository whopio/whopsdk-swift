import Foundation

/// Who set `tax_category`. `self` means that the account set it. The account can change it. `whop` means that Whop set it. An update that sends a different category returns a `409`. `null` when `tax_category` is `null`.
public enum ProductTaxCategorySetBy: String, Codable, Hashable, CaseIterable, Sendable {
    case `self`
    case whop
}
import Foundation

/// How tax is applied to the account's prices: `inclusive` (tax included in the listed price) or `exclusive` (tax added on top). Defaults to `exclusive` when unset. Set it with `tax_type` on update. `null` when the account has no payment connection that supports a tax setting.
public enum AccountTaxPriceBehavior: String, Codable, Hashable, CaseIterable, Sendable {
    case inclusive
    case exclusive
}
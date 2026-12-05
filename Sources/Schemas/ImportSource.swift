import Foundation

/// Where the data comes from, like `jobber` or `shopify`.
public enum ImportSource: String, Codable, Hashable, CaseIterable, Sendable {
    case jobber
    case housecallPro = "housecall_pro"
    case servicetitan
    case csvCustomers = "csv_customers"
    case stripe
    case shopify
    case woocommerce
    case gumroad
    case kajabi
    case skool
    case patreon
    case stan
    case teachable
    case squarespace
    case wix
    case magento
    case nas
    case hotmart
    case stripeLinks = "stripe_links"
}
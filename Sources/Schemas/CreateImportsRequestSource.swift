import Foundation

/// Where to import from. File sources (`jobber`, `housecall_pro`, `servicetitan`, `csv_customers`) take `file_ids`, store sources like `shopify` take `url`, and `stripe` takes neither.
public enum CreateImportsRequestSource: String, Codable, Hashable, CaseIterable, Sendable {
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
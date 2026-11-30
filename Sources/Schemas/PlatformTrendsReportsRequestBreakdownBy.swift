import Foundation

public enum PlatformTrendsReportsRequestBreakdownBy: String, Codable, Hashable, CaseIterable, Sendable {
    case businessType = "business_type"
    case industryType = "industry_type"
    case productCategory = "product_category"
    case accountCountry = "account_country"
    case customerCountry = "customer_country"
    case orderValueBand = "order_value_band"
    case customerAgeBand = "customer_age_band"
    case ownerAgeBand = "owner_age_band"
    case businessAgeBand = "business_age_band"
    case productsPerBusinessBand = "products_per_business_band"
    case paymentsPerCustomerBand = "payments_per_customer_band"
}
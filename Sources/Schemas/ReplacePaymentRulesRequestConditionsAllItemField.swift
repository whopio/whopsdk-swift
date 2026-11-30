import Foundation

/// The payment attribute this condition reads.
public enum ReplacePaymentRulesRequestConditionsAllItemField: String, Codable, Hashable, CaseIterable, Sendable {
    case riskScore = "risk_score"
    case amountInUsd = "amount_in_usd"
    case cardCountry = "card_country"
    case cardBrand = "card_brand"
    case cardFunding = "card_funding"
    case cardBin = "card_bin"
    case billingCountry = "billing_country"
    case billingPostalCode = "billing_postal_code"
    case billingCity = "billing_city"
    case customerEmail = "customer_email"
    case emailDomain = "email_domain"
    case ipAddress = "ip_address"
    case ipCountry = "ip_country"
    case avsCheck = "avs_check"
    case cvvCheck = "cvv_check"
}
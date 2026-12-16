import Foundation

/// Why Whop suspended the user's account. Populated only on the self view (retrieved with the reserved id `me`) for callers with the `user:email:read` scope. `null` otherwise, when the account is not suspended, or when the suspension has no current code.
public enum UserSuspensionCode: String, Codable, Hashable, CaseIterable, Sendable {
    case fraudulentActivity = "fraudulent_activity"
    case unauthorizedPayments = "unauthorized_payments"
    case previousFraudSuspension = "previous_fraud_suspension"
    case prohibitedBusinessCategory = "prohibited_business_category"
    case unverifiableBusiness = "unverifiable_business"
    case unverifiableFulfillment = "unverifiable_fulfillment"
    case sanctions
    case unsupportedJurisdiction = "unsupported_jurisdiction"
    case prohibitedContent = "prohibited_content"
    case intellectualPropertyInfringement = "intellectual_property_infringement"
    case scammingOrDeceptivePractices = "scamming_or_deceptive_practices"
    case excessiveDisputeRate = "excessive_dispute_rate"
    case taxAuthorityOrder = "tax_authority_order"
    case platformRequest = "platform_request"
    case formerEmployee = "former_employee"
}
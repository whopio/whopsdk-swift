import Foundation

/// Why the account was suspended. `null` when the suspension has no current code.
public enum SuspensionAppealSubjectSuspensionCode: String, Codable, Hashable, CaseIterable, Sendable {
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
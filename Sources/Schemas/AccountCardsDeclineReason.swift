import Foundation

/// Reason the card issuer declined the application. `unsupported_state` replaces `unsupported_region` for a verified person or business in the United States. `compliance` covers sanctions, politically exposed person, and adverse media checks. `other` covers reasons that are not in this list. `null` when `status` is not `denied`, or when the issuer did not decline the application.
public enum AccountCardsDeclineReason: String, Codable, Hashable, CaseIterable, Sendable {
    case compromisedIdentity = "compromised_identity"
    case duplicate
    case unsupportedRegion = "unsupported_region"
    case compliance
    case fraud
    case verificationFailed = "verification_failed"
    case unsupportedState = "unsupported_state"
    case other
}
import Foundation

/// Set it to `training` to enroll the account in dispute insurance and accept the dispute insurance fee on each payment. Whop then sends the account's card payments to an insurer for fraud review. Any other value is rejected. Not available to all accounts yet. Whop describes the business to the insurer from what it already knows about it. Requires the `payment:dispute` scope on your API key.
public enum UpdatePreferencesRequestDisputeInsuranceStatus: String, Codable, Hashable, CaseIterable, Sendable {
    case training
}
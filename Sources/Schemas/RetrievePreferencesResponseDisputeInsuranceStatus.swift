import Foundation

/// Where the account's dispute insurance stands. `inactive`: the account is not enrolled. `training`: the account is enrolled and the insurer is learning its payments, so no dispute is covered yet. `active`: fraud disputes on payments the insurer approved are covered. Set it to `training` to enroll the account and accept the dispute insurance fee on each payment. Whop then sends the account's card payments to an insurer for fraud review. It cannot be set back, and only Whop moves it to `active`. `null` when dispute insurance is not available to the account.
public enum RetrievePreferencesResponseDisputeInsuranceStatus: String, Codable, Hashable, CaseIterable, Sendable {
    case inactive
    case training
    case active
}
import Foundation

/// Whether fraud disputes on the account's payments are covered yet. `calibrating`: the insurer is learning the account's payments after it enrolled, so no fraud dispute is covered yet. `active`: a fraud dispute is covered when the insurer approved its payment. Whop moves the account from `calibrating` to `active`. `null` when the account is not enrolled.
public enum AccountDisputeInsuranceStatus: String, Codable, Hashable, CaseIterable, Sendable {
    case calibrating
    case active
}
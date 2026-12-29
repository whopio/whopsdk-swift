import Foundation

/// How fast the funds should arrive. `instant` is only accepted when the account and payout method are eligible. Otherwise, the payout is rejected. A US bank account saved once can be paid at either speed: `standard` goes over ACH and `instant` over RTP, which the bank must support.
public enum CreatePayoutsRequestSpeed: String, Codable, Hashable, CaseIterable, Sendable {
    case standard
    case instant
}
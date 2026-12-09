import Foundation

/// Randomization unit, and the only identity the assignment is keyed on. Evaluation fails rather than falling back to another identity. `user` (default) uses `subject[user_id]`. `account` uses `subject[account_id]`, so every user of an account gets the same arm. `anonymous` uses the anonymous id and survives sign-in. `member` uses `subject[member_id]`, the member of the account the subject is, with or without a user. Fixed after creation.
public enum CreateExperimentsRequestBucketBy: String, Codable, Hashable, CaseIterable, Sendable {
    case user
    case account
    case anonymous
    case member
}
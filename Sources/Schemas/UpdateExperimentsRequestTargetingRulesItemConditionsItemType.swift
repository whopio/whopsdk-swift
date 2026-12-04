import Foundation

/// What the condition matches. `user_id` matches the subject's user ID. `account_id` matches the subject's account ID, prefixed `biz_`. `property` matches the subject property that `field` names. `flag` matches whether the boolean flag that `field` names is on for the subject. Use `eq` with `true` or `false` for a `flag` condition. When that flag is not active, the experiment is off for every subject.
public enum UpdateExperimentsRequestTargetingRulesItemConditionsItemType: String, Codable, Hashable, CaseIterable, Sendable {
    case userId = "user_id"
    case accountId = "account_id"
    case property
    case flag
}
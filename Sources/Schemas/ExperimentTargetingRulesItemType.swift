import Foundation

/// What the rule does to the subjects it matches. `include` lets them in. `exclude` keeps them out, even when an `include` rule matches them. Absent means `include`.
public enum ExperimentTargetingRulesItemType: String, Codable, Hashable, CaseIterable, Sendable {
    case include
    case exclude
}
import Foundation

/// What the rule does to the subjects it matches. `include` lets them in. `exclude` keeps them out, even when an `include` rule matches them. Defaults to `include`.
public enum CreateExperimentsRequestTargetingRulesItemType: String, Codable, Hashable, CaseIterable, Sendable {
    case include
    case exclude
}
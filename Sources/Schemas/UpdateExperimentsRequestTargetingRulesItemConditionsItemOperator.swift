import Foundation

/// Comparison to apply. `any` and `none` test whether the subject's value is in `value`. `eq` and `neq` test equality. `gt`, `gte`, `lt` and `lte` compare numbers, or `major.minor.patch` versions on `property` conditions. A condition never matches a subject that has no value for it.
public enum UpdateExperimentsRequestTargetingRulesItemConditionsItemOperator: String, Codable, Hashable, CaseIterable, Sendable {
    case any
    case none
    case eq
    case neq
    case gt
    case gte
    case lt
    case lte
}
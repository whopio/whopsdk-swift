import Foundation

/// The kind of experiment: `boolean` is a feature flag, `experiment` assigns its subjects to arms, `beforeafter` compares a change with the period before it.
public enum ExperimentKind: String, Codable, Hashable, CaseIterable, Sendable {
    case boolean
    case experiment
    case beforeafter
}
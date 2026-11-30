import Foundation

/// `experiment` assigns its subjects to arms and takes `variants`. `beforeafter` compares a change with the period before it: it assigns nobody and needs `target_stats`. Defaults to `experiment`.
public enum CreateExperimentsRequestKind: String, Codable, Hashable, CaseIterable, Sendable {
    case experiment
    case beforeafter
}
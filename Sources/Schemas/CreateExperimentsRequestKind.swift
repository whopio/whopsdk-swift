import Foundation

/// `experiment` assigns its subjects to arms and takes `variants`. `beforeafter` compares a change with the period before it: it assigns nobody and reads `target_stats`, or its `related_resource`'s primary stats when left out. Defaults to `experiment`.
public enum CreateExperimentsRequestKind: String, Codable, Hashable, CaseIterable, Sendable {
    case experiment
    case beforeafter
}
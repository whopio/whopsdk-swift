import Foundation

/// Whether this step's message is `transactional` or `marketing`. `null` when its code is being classified.
public enum AutomationStepPurpose: String, Codable, Hashable, CaseIterable, Sendable {
    case transactional
    case marketing
}
import Foundation

/// The actions a rule that reads this field can take.
public enum PaymentRuleFieldActionsItem: String, Codable, Hashable, CaseIterable, Sendable {
    case allow
    case block
    case review
    case enforce3Ds = "enforce_3ds"
}
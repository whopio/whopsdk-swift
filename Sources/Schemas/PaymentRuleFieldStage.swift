import Foundation

/// When a rule on this field runs. An `after_authorization` field reads the bank's answer, so its rule runs after the bank authorizes the card. A rule cannot mix fields from both stages.
public enum PaymentRuleFieldStage: String, Codable, Hashable, CaseIterable, Sendable {
    case beforeAuthorization = "before_authorization"
    case afterAuthorization = "after_authorization"
}
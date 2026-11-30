import Foundation

/// How the experiment is decided. `autopilot` ends it as soon as a result is outside the margin of error, shipping the arm that won or keeping control if it lost. If its window passes with no clear result, `autopilot` keeps control. `require_approval` leaves every arm serving for the owner to end. Send `null` to leave it to the owner. Not accepted on feature flags. Omit to leave unchanged.
public enum UpdateExperimentsRequestDecisionMode: String, Codable, Hashable, CaseIterable, Sendable {
    case autopilot
    case requireApproval = "require_approval"
}
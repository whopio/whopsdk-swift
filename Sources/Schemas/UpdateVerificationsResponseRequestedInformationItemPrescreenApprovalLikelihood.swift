import Foundation

/// How likely review is to accept the answer. `low` means review will probably refuse it.
public enum UpdateVerificationsResponseRequestedInformationItemPrescreenApprovalLikelihood: String, Codable, Hashable, CaseIterable, Sendable {
    case low
    case medium
    case high
}
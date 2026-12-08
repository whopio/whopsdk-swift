import Foundation

public enum UpdateVerificationsResponseAvailableActionsItem: String, Codable, Hashable, CaseIterable, Sendable {
    case unlink
    case updateDetails = "update_details"
}
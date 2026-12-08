import Foundation

public enum CreateVerificationsResponseAvailableActionsItem: String, Codable, Hashable, CaseIterable, Sendable {
    case unlink
    case updateDetails = "update_details"
}
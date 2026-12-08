import Foundation

public enum RetrieveVerificationsResponseAvailableActionsItem: String, Codable, Hashable, CaseIterable, Sendable {
    case unlink
    case updateDetails = "update_details"
}
import Foundation

public enum ListVerificationsResponseDataItemAvailableActionsItem: String, Codable, Hashable, CaseIterable, Sendable {
    case unlink
    case updateDetails = "update_details"
}
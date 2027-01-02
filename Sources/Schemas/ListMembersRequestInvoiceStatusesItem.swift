import Foundation

public enum ListMembersRequestInvoiceStatusesItem: String, Codable, Hashable, CaseIterable, Sendable {
    case draft
    case open
}
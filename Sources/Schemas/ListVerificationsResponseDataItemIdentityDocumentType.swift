import Foundation

/// Kind of identity document.
public enum ListVerificationsResponseDataItemIdentityDocumentType: String, Codable, Hashable, CaseIterable, Sendable {
    case idCard = "id_card"
    case drivers
    case residencePermit = "residence_permit"
    case passport
}
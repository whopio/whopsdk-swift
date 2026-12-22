import Foundation

/// Column layout of the hashed CSV (`sha256_customer_list`: `email,phone,fn,ln,ct,st,zip,country`).
public enum AudienceHashedFileDownloadFormat: String, Codable, Hashable, CaseIterable, Sendable {
    case sha256CustomerList = "sha256_customer_list"
}
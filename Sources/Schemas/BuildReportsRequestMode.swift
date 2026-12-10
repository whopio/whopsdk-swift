import Foundation

public enum BuildReportsRequestMode: String, Codable, Hashable, CaseIterable, Sendable {
    case owner
    case partners
    case platforms
    case `public`
}
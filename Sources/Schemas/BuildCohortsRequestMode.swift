import Foundation

public enum BuildCohortsRequestMode: String, Codable, Hashable, CaseIterable, Sendable {
    case owner
    case partners
    case platforms
    case `public`
}
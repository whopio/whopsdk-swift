import Foundation

public enum RetrieveStatsRequestMode: String, Codable, Hashable, CaseIterable, Sendable {
    case owner
    case partners
    case platforms
    case `public`
}
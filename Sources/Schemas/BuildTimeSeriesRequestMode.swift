import Foundation

public enum BuildTimeSeriesRequestMode: String, Codable, Hashable, CaseIterable, Sendable {
    case global
    case owner
    case partners
    case platforms
    case `public`
}
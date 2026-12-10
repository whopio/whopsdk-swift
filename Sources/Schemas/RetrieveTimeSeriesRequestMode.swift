import Foundation

public enum RetrieveTimeSeriesRequestMode: String, Codable, Hashable, CaseIterable, Sendable {
    case owner
    case partners
    case platforms
    case `public`
}
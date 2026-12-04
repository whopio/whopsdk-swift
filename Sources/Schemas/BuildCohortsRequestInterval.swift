import Foundation

public enum BuildCohortsRequestInterval: String, Codable, Hashable, CaseIterable, Sendable {
    case day
    case week
    case month
}
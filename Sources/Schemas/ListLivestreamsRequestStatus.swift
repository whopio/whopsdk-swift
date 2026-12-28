import Foundation

public enum ListLivestreamsRequestStatus: String, Codable, Hashable, CaseIterable, Sendable {
    case scheduled
    case live
    case ended
}
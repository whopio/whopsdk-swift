import Foundation

public enum ListLivestreamsRequestRecordingStatusesItem: String, Codable, Hashable, CaseIterable, Sendable {
    case recording
    case processing
    case completed
    case failed
}
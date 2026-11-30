import Foundation

/// How the selfie is taken. `liveness` is a live camera check. `upload` is a photo sent as a file.
public enum ListVerificationsResponseDataItemSelfieCapture: String, Codable, Hashable, CaseIterable, Sendable {
    case upload
    case liveness
}
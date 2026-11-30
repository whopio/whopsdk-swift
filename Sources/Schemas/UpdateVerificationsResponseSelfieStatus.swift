import Foundation

/// Review result of the selfie check. `pending` until the review ends.
public enum UpdateVerificationsResponseSelfieStatus: String, Codable, Hashable, CaseIterable, Sendable {
    case pending
    case approved
    case rejected
}
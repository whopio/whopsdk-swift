import Foundation

/// How to review the ad again. `website` reviews it against its website as it is now.
public enum AppealAdsRequestType: String, Codable, Hashable, CaseIterable, Sendable {
    case website
}
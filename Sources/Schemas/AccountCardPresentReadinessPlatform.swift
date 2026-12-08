import Foundation

/// The Tap to Pay platform this entry is for.
public enum AccountCardPresentReadinessPlatform: String, Codable, Hashable, CaseIterable, Sendable {
    case ios
    case android
}
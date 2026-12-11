import Foundation

/// Why you decline the ad.
public enum DeclineAdsRequestReason: String, Codable, Hashable, CaseIterable, Sendable {
    case offBrand = "off_brand"
    case wrongOffer = "wrong_offer"
    case misleading
    case lowQuality = "low_quality"
    case other
}
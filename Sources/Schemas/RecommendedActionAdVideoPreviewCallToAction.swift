import Foundation

/// Button on the ad.
public enum RecommendedActionAdVideoPreviewCallToAction: String, Codable, Hashable, CaseIterable, Sendable {
    case shopNow = "shop_now"
    case learnMore = "learn_more"
    case signUp = "sign_up"
    case subscribe
    case getOffer = "get_offer"
}
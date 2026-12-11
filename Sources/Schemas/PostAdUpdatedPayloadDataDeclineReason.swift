import Foundation

/// Why the business declined the ad. `expired` means the business did not decide within 7 days. `null` unless `status` is `declined`.
public enum PostAdUpdatedPayloadDataDeclineReason: String, Codable, Hashable, CaseIterable, Sendable {
    case offBrand = "off_brand"
    case wrongOffer = "wrong_offer"
    case misleading
    case lowQuality = "low_quality"
    case other
    case expired
}
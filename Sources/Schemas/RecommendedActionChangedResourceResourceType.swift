import Foundation

/// Type of the resource. New types can be added, so skip an entry whose `resource_type` you do not know.
public enum RecommendedActionChangedResourceResourceType: String, Codable, Hashable, CaseIterable, Sendable {
    case variant
    case promoCode = "promo_code"
}
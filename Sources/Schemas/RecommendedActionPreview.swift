import Foundation

/// The change a recommended action makes when it runs, to show before running it. `type` picks the shape. New types can be added, so skip a preview whose `type` you do not know.
public enum RecommendedActionPreview: Codable, Hashable, Sendable {
    case checkoutChange(RecommendedActionCheckoutChangePreview)
    case websiteAbTest(RecommendedActionWebsiteAbTestPreview)
    case websiteChange(RecommendedActionWebsiteChangePreview)

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        let discriminant = try container.decode(String.self, forKey: .type)
        switch discriminant {
        case "checkout_change":
            self = .checkoutChange(try RecommendedActionCheckoutChangePreview(from: decoder))
        case "website_ab_test":
            self = .websiteAbTest(try RecommendedActionWebsiteAbTestPreview(from: decoder))
        case "website_change":
            self = .websiteChange(try RecommendedActionWebsiteChangePreview(from: decoder))
        default:
            throw DecodingError.dataCorrupted(
                DecodingError.Context(
                    codingPath: decoder.codingPath,
                    debugDescription: "Unknown shape discriminant value: \(discriminant)"
                )
            )
        }
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        switch self {
        case .checkoutChange(let data):
            try container.encode("checkout_change", forKey: .type)
            try data.encode(to: encoder)
        case .websiteAbTest(let data):
            try container.encode("website_ab_test", forKey: .type)
            try data.encode(to: encoder)
        case .websiteChange(let data):
            try container.encode("website_change", forKey: .type)
            try data.encode(to: encoder)
        }
    }

    enum CodingKeys: String, CodingKey, CaseIterable {
        case type
    }
}
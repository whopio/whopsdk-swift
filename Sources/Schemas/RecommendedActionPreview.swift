import Foundation

/// The change a recommended action makes when it runs, to show before running it. A website change has `app_id`. A checkout change has `plan_id`. An email has `html`. A video ad has `video_url`. New shapes can be added, so skip a preview you do not recognize.
public enum RecommendedActionPreview: Codable, Hashable, Sendable {
    case recommendedActionWebsitePreview(RecommendedActionWebsitePreview)
    case recommendedActionCheckoutChangePreview(RecommendedActionCheckoutChangePreview)
    case recommendedActionEmailPreview(RecommendedActionEmailPreview)
    case recommendedActionAdVideoPreview(RecommendedActionAdVideoPreview)

    public init(from decoder: Decoder) throws {
        let container = try decoder.singleValueContainer()
        if let value = try? container.decode(RecommendedActionWebsitePreview.self) {
            self = .recommendedActionWebsitePreview(value)
        } else if let value = try? container.decode(RecommendedActionCheckoutChangePreview.self) {
            self = .recommendedActionCheckoutChangePreview(value)
        } else if let value = try? container.decode(RecommendedActionEmailPreview.self) {
            self = .recommendedActionEmailPreview(value)
        } else if let value = try? container.decode(RecommendedActionAdVideoPreview.self) {
            self = .recommendedActionAdVideoPreview(value)
        } else {
            throw DecodingError.dataCorruptedError(
                in: container,
                debugDescription: "Unexpected value."
            )
        }
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.singleValueContainer()
        switch self {
        case .recommendedActionWebsitePreview(let value):
            try container.encode(value)
        case .recommendedActionCheckoutChangePreview(let value):
            try container.encode(value)
        case .recommendedActionEmailPreview(let value):
            try container.encode(value)
        case .recommendedActionAdVideoPreview(let value):
            try container.encode(value)
        }
    }
}
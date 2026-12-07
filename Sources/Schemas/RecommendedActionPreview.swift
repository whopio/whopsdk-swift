import Foundation

/// The change a recommended action makes when it runs, to show before running it. A website change has `app_id`. A checkout change has `plan_id`. An email has `html`. New shapes can be added, so skip a preview you do not recognize.
public enum RecommendedActionPreview: Codable, Hashable, Sendable {
    case recommendedActionWebsitePreview(RecommendedActionWebsitePreview)
    case recommendedActionCheckoutChangePreview(RecommendedActionCheckoutChangePreview)
    case recommendedActionEmailPreview(RecommendedActionEmailPreview)

    public init(from decoder: Decoder) throws {
        let container = try decoder.singleValueContainer()
        if let value = try? container.decode(RecommendedActionWebsitePreview.self) {
            self = .recommendedActionWebsitePreview(value)
        } else if let value = try? container.decode(RecommendedActionCheckoutChangePreview.self) {
            self = .recommendedActionCheckoutChangePreview(value)
        } else if let value = try? container.decode(RecommendedActionEmailPreview.self) {
            self = .recommendedActionEmailPreview(value)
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
        }
    }
}
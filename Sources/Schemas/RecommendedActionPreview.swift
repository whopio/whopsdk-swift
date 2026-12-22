import Foundation

/// The change a recommended action makes when it runs, to show before running it. A website change has `app_id`. A checkout change has `plan_id`. An email has `html`. A member blast has `audience`. A video ad has `video_url`. An image ad has `image_url`. A new version of an automation has `automation_id`. An ad group switching the event it optimizes for has `previous_conversion_event`. New shapes can be added, so skip a preview you do not recognize.
public enum RecommendedActionPreview: Codable, Hashable, Sendable {
    case recommendedActionWebsitePreview(RecommendedActionWebsitePreview)
    case recommendedActionCheckoutChangePreview(RecommendedActionCheckoutChangePreview)
    case recommendedActionEmailPreview(RecommendedActionEmailPreview)
    case recommendedActionBlastPreview(RecommendedActionBlastPreview)
    case recommendedActionAdVideoPreview(RecommendedActionAdVideoPreview)
    case recommendedActionAdImagePreview(RecommendedActionAdImagePreview)
    case recommendedActionAutomationPreview(RecommendedActionAutomationPreview)
    case recommendedActionAdConversionEventPreview(RecommendedActionAdConversionEventPreview)

    public init(from decoder: Decoder) throws {
        let container = try decoder.singleValueContainer()
        if let value = try? container.decode(RecommendedActionWebsitePreview.self) {
            self = .recommendedActionWebsitePreview(value)
        } else if let value = try? container.decode(RecommendedActionCheckoutChangePreview.self) {
            self = .recommendedActionCheckoutChangePreview(value)
        } else if let value = try? container.decode(RecommendedActionEmailPreview.self) {
            self = .recommendedActionEmailPreview(value)
        } else if let value = try? container.decode(RecommendedActionBlastPreview.self) {
            self = .recommendedActionBlastPreview(value)
        } else if let value = try? container.decode(RecommendedActionAdVideoPreview.self) {
            self = .recommendedActionAdVideoPreview(value)
        } else if let value = try? container.decode(RecommendedActionAdImagePreview.self) {
            self = .recommendedActionAdImagePreview(value)
        } else if let value = try? container.decode(RecommendedActionAutomationPreview.self) {
            self = .recommendedActionAutomationPreview(value)
        } else if let value = try? container.decode(RecommendedActionAdConversionEventPreview.self) {
            self = .recommendedActionAdConversionEventPreview(value)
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
        case .recommendedActionBlastPreview(let value):
            try container.encode(value)
        case .recommendedActionAdVideoPreview(let value):
            try container.encode(value)
        case .recommendedActionAdImagePreview(let value):
            try container.encode(value)
        case .recommendedActionAutomationPreview(let value):
            try container.encode(value)
        case .recommendedActionAdConversionEventPreview(let value):
            try container.encode(value)
        }
    }
}
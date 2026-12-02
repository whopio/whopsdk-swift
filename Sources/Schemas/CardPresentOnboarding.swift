import Foundation

/// Where an account stands with in-person collection on one Tap to Pay platform. `platform` picks the variant, so switching on it gives you exactly that platform's answer.
public enum CardPresentOnboarding: Codable, Hashable, Sendable {
    case android(CardPresentOnboardingAndroid)
    case ios(CardPresentOnboardingIos)

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        let discriminant = try container.decode(String.self, forKey: .platform)
        switch discriminant {
        case "android":
            self = .android(try CardPresentOnboardingAndroid(from: decoder))
        case "ios":
            self = .ios(try CardPresentOnboardingIos(from: decoder))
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
        case .android(let data):
            try container.encode("android", forKey: .platform)
            try data.encode(to: encoder)
        case .ios(let data):
            try container.encode("ios", forKey: .platform)
            try data.encode(to: encoder)
        }
    }

    enum CodingKeys: String, CodingKey, CaseIterable {
        case platform
    }
}
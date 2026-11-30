import Foundation

/// The provider limit that stopped the payout. `type` is `amount` for a monetary cap or `count` for a transaction count cap.
public enum PayoutFailureLimit: Codable, Hashable, Sendable {
    case amount(PayoutFailureLimitAmount)
    case count(PayoutFailureLimitCount)

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        let discriminant = try container.decode(String.self, forKey: .type)
        switch discriminant {
        case "amount":
            self = .amount(try PayoutFailureLimitAmount(from: decoder))
        case "count":
            self = .count(try PayoutFailureLimitCount(from: decoder))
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
        case .amount(let data):
            try container.encode("amount", forKey: .type)
            try data.encode(to: encoder)
        case .count(let data):
            try container.encode("count", forKey: .type)
            try data.encode(to: encoder)
        }
    }

    enum CodingKeys: String, CodingKey, CaseIterable {
        case type
    }
}
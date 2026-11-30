import Foundation

public enum PaymentRegisterDiscount: Codable, Hashable, Sendable {
    case flatAmount(PaymentRegisterDiscountFlatAmount)
    case percentage(PaymentRegisterDiscountPercentage)

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        let discriminant = try container.decode(String.self, forKey: .type)
        switch discriminant {
        case "flat_amount":
            self = .flatAmount(try PaymentRegisterDiscountFlatAmount(from: decoder))
        case "percentage":
            self = .percentage(try PaymentRegisterDiscountPercentage(from: decoder))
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
        case .flatAmount(let data):
            try container.encode("flat_amount", forKey: .type)
            try data.encode(to: encoder)
        case .percentage(let data):
            try container.encode("percentage", forKey: .type)
            try data.encode(to: encoder)
        }
    }

    enum CodingKeys: String, CodingKey, CaseIterable {
        case type
    }
}
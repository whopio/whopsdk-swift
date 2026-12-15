import Foundation

/// A saved payment method in a list. `typename` picks the schema, and each type keeps its details under a key of its own, such as `card`.
public enum PaymentMethodListItem: Codable, Hashable, Sendable {
    case basePaymentMethod(BasePaymentMethod)
    case cardPaymentMethod(CardPaymentMethod)
    case cashappPaymentMethod(CashappPaymentMethod)
    case idealPaymentMethod(IdealPaymentMethod)
    case sepaDebitPaymentMethod(SepaDebitPaymentMethod)
    case usBankAccountPaymentMethod(UsBankAccountPaymentMethod)

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        let discriminant = try container.decode(String.self, forKey: .typename)
        switch discriminant {
        case "BasePaymentMethod":
            self = .basePaymentMethod(try BasePaymentMethod(from: decoder))
        case "CardPaymentMethod":
            self = .cardPaymentMethod(try CardPaymentMethod(from: decoder))
        case "CashappPaymentMethod":
            self = .cashappPaymentMethod(try CashappPaymentMethod(from: decoder))
        case "IdealPaymentMethod":
            self = .idealPaymentMethod(try IdealPaymentMethod(from: decoder))
        case "SepaDebitPaymentMethod":
            self = .sepaDebitPaymentMethod(try SepaDebitPaymentMethod(from: decoder))
        case "UsBankAccountPaymentMethod":
            self = .usBankAccountPaymentMethod(try UsBankAccountPaymentMethod(from: decoder))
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
        case .basePaymentMethod(let data):
            try container.encode("BasePaymentMethod", forKey: .typename)
            try data.encode(to: encoder)
        case .cardPaymentMethod(let data):
            try container.encode("CardPaymentMethod", forKey: .typename)
            try data.encode(to: encoder)
        case .cashappPaymentMethod(let data):
            try container.encode("CashappPaymentMethod", forKey: .typename)
            try data.encode(to: encoder)
        case .idealPaymentMethod(let data):
            try container.encode("IdealPaymentMethod", forKey: .typename)
            try data.encode(to: encoder)
        case .sepaDebitPaymentMethod(let data):
            try container.encode("SepaDebitPaymentMethod", forKey: .typename)
            try data.encode(to: encoder)
        case .usBankAccountPaymentMethod(let data):
            try container.encode("UsBankAccountPaymentMethod", forKey: .typename)
            try data.encode(to: encoder)
        }
    }

    enum CodingKeys: String, CodingKey, CaseIterable {
        case typename
    }
}
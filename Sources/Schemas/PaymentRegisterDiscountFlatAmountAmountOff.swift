import Foundation

/// The amount taken off, in the currency of the sale.
public struct PaymentRegisterDiscountFlatAmountAmountOff: Codable, Hashable, Sendable {
    /// The amount in major units, as a decimal string. For example, `"2.50"` is two dollars fifty. It must be more than 0. It can't have more decimal places than the currency.
    public let amount: PaymentRegisterDiscountFlatAmountAmountOffAmount
    /// Three-letter ISO 4217 currency code. It must be the currency of the sale.
    public let currency: String
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        amount: PaymentRegisterDiscountFlatAmountAmountOffAmount,
        currency: String,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.amount = amount
        self.currency = currency
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.amount = try container.decode(PaymentRegisterDiscountFlatAmountAmountOffAmount.self, forKey: .amount)
        self.currency = try container.decode(String.self, forKey: .currency)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.amount, forKey: .amount)
        try container.encode(self.currency, forKey: .currency)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case amount
        case currency
    }
}
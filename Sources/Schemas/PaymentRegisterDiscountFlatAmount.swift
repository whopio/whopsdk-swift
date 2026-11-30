import Foundation

/// Takes a fixed amount off.
public struct PaymentRegisterDiscountFlatAmount: Codable, Hashable, Sendable {
    /// The amount taken off, in the currency of the sale.
    public let amountOff: PaymentRegisterDiscountFlatAmountAmountOff
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        amountOff: PaymentRegisterDiscountFlatAmountAmountOff,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.amountOff = amountOff
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.amountOff = try container.decode(PaymentRegisterDiscountFlatAmountAmountOff.self, forKey: .amountOff)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.amountOff, forKey: .amountOff)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case amountOff = "amount_off"
    }
}
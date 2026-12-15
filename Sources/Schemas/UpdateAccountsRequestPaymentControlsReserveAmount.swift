import Foundation

/// The total to hold in reserve now, in USD. Whop reserves or releases funds to reach it when it differs from the amount you set before. It doesn't change later: new payments still add the `percentage`. Takes the money object `GET` returns, and Whop ignores `decimals` and `display_decimals`.
public struct UpdateAccountsRequestPaymentControlsReserveAmount: Codable, Hashable, Sendable {
    /// The amount as a decimal string, such as `300.00`.
    public let amount: String
    /// Only `usd`.
    public let currency: UpdateAccountsRequestPaymentControlsReserveAmountCurrency
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        amount: String,
        currency: UpdateAccountsRequestPaymentControlsReserveAmountCurrency,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.amount = amount
        self.currency = currency
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.amount = try container.decode(String.self, forKey: .amount)
        self.currency = try container.decode(UpdateAccountsRequestPaymentControlsReserveAmountCurrency.self, forKey: .currency)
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
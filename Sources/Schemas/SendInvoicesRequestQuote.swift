import Foundation

/// The quote's deposit. Only with `send_as` set to `quote`. Left out or `null`, a quote sent again keeps its deposit.
public struct SendInvoicesRequestQuote: Codable, Hashable, Sendable {
    /// A fixed amount in the invoice's currency to bill as a deposit when the customer signs, such as `200` for $200.00. It must be less than the quote total. Mutually exclusive with `deposit_percentage`.
    public let depositAmount: Nullable<Double>?
    /// The share of the quote to bill as a deposit when the customer signs, such as `30` for 30%. The customer is then taken to pay it.
    public let depositPercentage: Nullable<Double>?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        depositAmount: Nullable<Double>? = nil,
        depositPercentage: Nullable<Double>? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.depositAmount = depositAmount
        self.depositPercentage = depositPercentage
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.depositAmount = try container.decodeNullableIfPresent(Double.self, forKey: .depositAmount)
        self.depositPercentage = try container.decodeNullableIfPresent(Double.self, forKey: .depositPercentage)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeNullableIfPresent(self.depositAmount, forKey: .depositAmount)
        try container.encodeNullableIfPresent(self.depositPercentage, forKey: .depositPercentage)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case depositAmount = "deposit_amount"
        case depositPercentage = "deposit_percentage"
    }
}
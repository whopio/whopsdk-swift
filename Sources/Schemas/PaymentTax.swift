import Foundation

public struct PaymentTax: Codable, Hashable, Sendable {
    /// Total tax collected in the settlement `currency`, including any tax on buyer fees. Equals `charged_amount` when no currency conversion occurred. Refunds do not reduce this amount. Zero when tax calculated to zero. `null` when no tax amount was recorded.
    public let amount: Nullable<Money>
    /// How tax relates to `subtotal` and `total`. With `inclusive`, tax is already inside `subtotal` and `total`. With `exclusive`, tax is outside `subtotal` and added on top into `total`. `null` when no tax behavior was recorded.
    public let behavior: Nullable<ReceiptTaxBehaviors>
    public let breakdown: Nullable<[PaymentTaxJurisdiction]>
    /// Total tax collected in the currency of `amount_charged`, including any tax on buyer fees. Equals `amount` when no currency conversion occurred. Equals `presentment_amount` when recorded and buyer fees carry no tax. The `amount` values in `breakdown` sum to this figure. Refunds do not reduce this amount. Zero when tax calculated to zero. `null` when no tax amount was recorded.
    public let chargedAmount: Nullable<Money>
    /// Tax collected on the items, in the currency displayed to the buyer (`presentment_total` and `amount_charged`). Excludes tax on buyer fees. Equals `charged_amount` when buyer fees carry no tax and this field is recorded. Refunds do not reduce this amount. Zero when tax calculated to zero. `null` when no presentment tax amount was recorded.
    public let presentmentAmount: Nullable<Money>
    /// Collected tax returned to the buyer so far, in the settlement `currency`. Matches the currency of `tax.amount` and the payment's `refunded_amount`. Refunds increase this field and leave `amount`, `charged_amount`, `presentment_amount`, and `breakdown` unchanged. Zero when no tax was collected or refunded.
    public let refundedAmount: Money
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        amount: Nullable<Money>,
        behavior: Nullable<ReceiptTaxBehaviors>,
        breakdown: Nullable<[PaymentTaxJurisdiction]>,
        chargedAmount: Nullable<Money>,
        presentmentAmount: Nullable<Money>,
        refundedAmount: Money,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.amount = amount
        self.behavior = behavior
        self.breakdown = breakdown
        self.chargedAmount = chargedAmount
        self.presentmentAmount = presentmentAmount
        self.refundedAmount = refundedAmount
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.amount = try container.decode(Nullable<Money>.self, forKey: .amount)
        self.behavior = try container.decode(Nullable<ReceiptTaxBehaviors>.self, forKey: .behavior)
        self.breakdown = try container.decode(Nullable<[PaymentTaxJurisdiction]>.self, forKey: .breakdown)
        self.chargedAmount = try container.decode(Nullable<Money>.self, forKey: .chargedAmount)
        self.presentmentAmount = try container.decode(Nullable<Money>.self, forKey: .presentmentAmount)
        self.refundedAmount = try container.decode(Money.self, forKey: .refundedAmount)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.amount, forKey: .amount)
        try container.encode(self.behavior, forKey: .behavior)
        try container.encode(self.breakdown, forKey: .breakdown)
        try container.encode(self.chargedAmount, forKey: .chargedAmount)
        try container.encode(self.presentmentAmount, forKey: .presentmentAmount)
        try container.encode(self.refundedAmount, forKey: .refundedAmount)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case amount
        case behavior
        case breakdown
        case chargedAmount = "charged_amount"
        case presentmentAmount = "presentment_amount"
        case refundedAmount = "refunded_amount"
    }
}
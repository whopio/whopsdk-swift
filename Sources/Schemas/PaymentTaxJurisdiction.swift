import Foundation

public struct PaymentTaxJurisdiction: Codable, Hashable, Sendable {
    /// Tax collected at this rate, in the currency of `amount_charged`. All row `amount` values in `tax.breakdown` sum to `tax.charged_amount`. Unchanged after refunds.
    public let amount: Money
    /// Name that the tax provider gives the rate, for example `GENERAL STATE SALES TAX`. `null` when the tax provider names none.
    public let label: Nullable<String>
    /// Level of the jurisdiction that charges the tax. `null` when the tax provider reports no level, or a level outside this list.
    public let level: Nullable<PaymentTaxJurisdictionLevel>
    /// Name of the jurisdiction as the tax provider reports it, for example `Illinois` or `Chicago`. A country can appear as its ISO 3166-1 alpha-2 code.
    public let name: String
    /// Tax rate as a percentage, where `6.25` means 6.25%. `null` when the tax provider reports no rate.
    public let percentage: Nullable<Double>
    /// Kind of tax, for example `sales`, `vat` or `gst`. `null` when the tax provider names none.
    public let taxKind: Nullable<String>
    /// Pre-tax amount that this jurisdiction rate applies to, in the currency of `amount_charged`. Unchanged after refunds.
    public let taxableAmount: Money
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        amount: Money,
        label: Nullable<String>,
        level: Nullable<PaymentTaxJurisdictionLevel>,
        name: String,
        percentage: Nullable<Double>,
        taxKind: Nullable<String>,
        taxableAmount: Money,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.amount = amount
        self.label = label
        self.level = level
        self.name = name
        self.percentage = percentage
        self.taxKind = taxKind
        self.taxableAmount = taxableAmount
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.amount = try container.decode(Money.self, forKey: .amount)
        self.label = try container.decode(Nullable<String>.self, forKey: .label)
        self.level = try container.decode(Nullable<PaymentTaxJurisdictionLevel>.self, forKey: .level)
        self.name = try container.decode(String.self, forKey: .name)
        self.percentage = try container.decode(Nullable<Double>.self, forKey: .percentage)
        self.taxKind = try container.decode(Nullable<String>.self, forKey: .taxKind)
        self.taxableAmount = try container.decode(Money.self, forKey: .taxableAmount)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.amount, forKey: .amount)
        try container.encode(self.label, forKey: .label)
        try container.encode(self.level, forKey: .level)
        try container.encode(self.name, forKey: .name)
        try container.encode(self.percentage, forKey: .percentage)
        try container.encode(self.taxKind, forKey: .taxKind)
        try container.encode(self.taxableAmount, forKey: .taxableAmount)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case amount
        case label
        case level
        case name
        case percentage
        case taxKind = "tax_kind"
        case taxableAmount = "taxable_amount"
    }
}
import Foundation

public struct RetrieveFinancialReportsResponseBalancesItemMovementsItem: Codable, Hashable, Sendable {
    /// Signed movement in USD. A savings movement uses the share price when it posted.
    public let amount: Money
    /// Other balance in a move between balances. `null` for all other movements.
    public let counterpartBalance: Nullable<RetrieveFinancialReportsResponseBalancesItemMovementsItemCounterpartBalance>
    /// Line category of the movement. `balance_transfer_in` and `balance_transfer_out` are moves between the account's balances.
    public let lineCategory: String
    /// Signed movement in the balance's currency. `savings_revaluation` has zero units.
    public let units: Money
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        amount: Money,
        counterpartBalance: Nullable<RetrieveFinancialReportsResponseBalancesItemMovementsItemCounterpartBalance>,
        lineCategory: String,
        units: Money,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.amount = amount
        self.counterpartBalance = counterpartBalance
        self.lineCategory = lineCategory
        self.units = units
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.amount = try container.decode(Money.self, forKey: .amount)
        self.counterpartBalance = try container.decode(Nullable<RetrieveFinancialReportsResponseBalancesItemMovementsItemCounterpartBalance>.self, forKey: .counterpartBalance)
        self.lineCategory = try container.decode(String.self, forKey: .lineCategory)
        self.units = try container.decode(Money.self, forKey: .units)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.amount, forKey: .amount)
        try container.encode(self.counterpartBalance, forKey: .counterpartBalance)
        try container.encode(self.lineCategory, forKey: .lineCategory)
        try container.encode(self.units, forKey: .units)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case amount
        case counterpartBalance = "counterpart_balance"
        case lineCategory = "line_category"
        case units
    }
}
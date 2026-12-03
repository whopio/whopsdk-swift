import Foundation

public struct RetrieveFinancialReportsResponseBalancesItem: Codable, Hashable, Sendable {
    /// Name of the balance. `treasury` holds USDT, `savings` holds whopUSD shares, and `card_collateral` funds the card.
    public let balance: RetrieveFinancialReportsResponseBalancesItemBalance
    /// Value of the balance at the end of the report, in USD. Savings shares use the share price at that time.
    public let closingBalance: Money
    /// Units in the balance at the end of the report, in the balance's currency.
    public let closingUnits: Money
    /// Currency code of the units in the balance. `whop_usd` units are savings shares.
    public let currency: String
    /// Money that came into or went out of the balance during the report. Each item adds up one category in one direction.
    public let movements: [RetrieveFinancialReportsResponseBalancesItemMovementsItem]
    /// Value of the balance at the start of the report, in USD. Savings shares use the share price at that time.
    public let openingBalance: Money
    /// Units in the balance at the start of the report, in the balance's currency.
    public let openingUnits: Money
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        balance: RetrieveFinancialReportsResponseBalancesItemBalance,
        closingBalance: Money,
        closingUnits: Money,
        currency: String,
        movements: [RetrieveFinancialReportsResponseBalancesItemMovementsItem],
        openingBalance: Money,
        openingUnits: Money,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.balance = balance
        self.closingBalance = closingBalance
        self.closingUnits = closingUnits
        self.currency = currency
        self.movements = movements
        self.openingBalance = openingBalance
        self.openingUnits = openingUnits
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.balance = try container.decode(RetrieveFinancialReportsResponseBalancesItemBalance.self, forKey: .balance)
        self.closingBalance = try container.decode(Money.self, forKey: .closingBalance)
        self.closingUnits = try container.decode(Money.self, forKey: .closingUnits)
        self.currency = try container.decode(String.self, forKey: .currency)
        self.movements = try container.decode([RetrieveFinancialReportsResponseBalancesItemMovementsItem].self, forKey: .movements)
        self.openingBalance = try container.decode(Money.self, forKey: .openingBalance)
        self.openingUnits = try container.decode(Money.self, forKey: .openingUnits)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.balance, forKey: .balance)
        try container.encode(self.closingBalance, forKey: .closingBalance)
        try container.encode(self.closingUnits, forKey: .closingUnits)
        try container.encode(self.currency, forKey: .currency)
        try container.encode(self.movements, forKey: .movements)
        try container.encode(self.openingBalance, forKey: .openingBalance)
        try container.encode(self.openingUnits, forKey: .openingUnits)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case balance
        case closingBalance = "closing_balance"
        case closingUnits = "closing_units"
        case currency
        case movements
        case openingBalance = "opening_balance"
        case openingUnits = "opening_units"
    }
}
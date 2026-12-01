import Foundation

/// Savings shares and share prices behind the `savings_revaluation` rows. Present on USD `balance_activity` reports for one account when the account held or swapped savings shares in the period. Absent when the request filters by `line_types` or `direction`. To rebuild the `savings_revaluation` total, start with the closing shares times the closing price. Subtract the opening shares times the opening price and the `value_swapped_in` amount, then add the `value_swapped_out` amount.
public struct RetrieveFinancialReportsResponseSavings: Codable, Hashable, Sendable {
    /// USD price of one savings share at the end of the report, as a decimal string with six decimal places. `null` when the account held no shares then.
    public let closingSharePrice: Nullable<String>
    /// Savings shares the account held at the end of the report, as a decimal string.
    public let closingShares: String
    /// USD price of one savings share at the start of the report, as a decimal string with six decimal places. `null` when the account held no shares then.
    public let openingSharePrice: Nullable<String>
    /// Savings shares the account held at the start of the report, as a decimal string.
    public let openingShares: String
    /// Savings shares that swaps added during the report, as a decimal string.
    public let sharesSwappedIn: String
    /// Savings shares that swaps removed during the report, as a decimal string.
    public let sharesSwappedOut: String
    /// USD value of the shares that swaps added, to eight decimal places. Each swap uses the share price when the swap posted.
    public let valueSwappedIn: Money
    /// USD value of the shares that swaps removed, to eight decimal places. Each swap uses the share price when the swap posted.
    public let valueSwappedOut: Money
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        closingSharePrice: Nullable<String>,
        closingShares: String,
        openingSharePrice: Nullable<String>,
        openingShares: String,
        sharesSwappedIn: String,
        sharesSwappedOut: String,
        valueSwappedIn: Money,
        valueSwappedOut: Money,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.closingSharePrice = closingSharePrice
        self.closingShares = closingShares
        self.openingSharePrice = openingSharePrice
        self.openingShares = openingShares
        self.sharesSwappedIn = sharesSwappedIn
        self.sharesSwappedOut = sharesSwappedOut
        self.valueSwappedIn = valueSwappedIn
        self.valueSwappedOut = valueSwappedOut
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.closingSharePrice = try container.decode(Nullable<String>.self, forKey: .closingSharePrice)
        self.closingShares = try container.decode(String.self, forKey: .closingShares)
        self.openingSharePrice = try container.decode(Nullable<String>.self, forKey: .openingSharePrice)
        self.openingShares = try container.decode(String.self, forKey: .openingShares)
        self.sharesSwappedIn = try container.decode(String.self, forKey: .sharesSwappedIn)
        self.sharesSwappedOut = try container.decode(String.self, forKey: .sharesSwappedOut)
        self.valueSwappedIn = try container.decode(Money.self, forKey: .valueSwappedIn)
        self.valueSwappedOut = try container.decode(Money.self, forKey: .valueSwappedOut)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.closingSharePrice, forKey: .closingSharePrice)
        try container.encode(self.closingShares, forKey: .closingShares)
        try container.encode(self.openingSharePrice, forKey: .openingSharePrice)
        try container.encode(self.openingShares, forKey: .openingShares)
        try container.encode(self.sharesSwappedIn, forKey: .sharesSwappedIn)
        try container.encode(self.sharesSwappedOut, forKey: .sharesSwappedOut)
        try container.encode(self.valueSwappedIn, forKey: .valueSwappedIn)
        try container.encode(self.valueSwappedOut, forKey: .valueSwappedOut)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case closingSharePrice = "closing_share_price"
        case closingShares = "closing_shares"
        case openingSharePrice = "opening_share_price"
        case openingShares = "opening_shares"
        case sharesSwappedIn = "shares_swapped_in"
        case sharesSwappedOut = "shares_swapped_out"
        case valueSwappedIn = "value_swapped_in"
        case valueSwappedOut = "value_swapped_out"
    }
}
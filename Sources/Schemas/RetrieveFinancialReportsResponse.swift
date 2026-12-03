import Foundation

public struct RetrieveFinancialReportsResponse: Codable, Hashable, Sendable {
    /// Balances that make up the account total, each with its opening value, movements and closing value in USD. Set only on `balance_activity` reports in USD with no `line_types` or `direction` filter. The opening and closing values add up to `beginning_balance` and `ending_balance`. A balance with no value and no movement in the report is left out.
    public let balances: [RetrieveFinancialReportsResponseBalancesItem]?
    public let beginningBalance: Nullable<Double>?
    /// Cashflow currencies ordered by volume in the requested period. Includes lifetime currencies unless `period_only_currencies` is true.
    public let currencies: [String]?
    public let endingBalance: Nullable<Double>?
    public let fxExcludedCurrencies: [String]?
    /// Payment costs grouped by customer-facing payment method and provider when requested.
    public let paymentFeeBreakdown: [RetrieveFinancialReportsResponsePaymentFeeBreakdownItem]?
    /// The report that was generated, echoing the requested `report_type`.
    public let reportType: RetrieveFinancialReportsResponseReportType
    public let rows: [RetrieveFinancialReportsResponseRowsItem]
    /// Savings shares and share prices behind the `savings_revaluation` rows. Present on USD `balance_activity` reports for one account when the account held or swapped savings shares in the period. Absent when the request filters by `line_types` or `direction`. To rebuild the `savings_revaluation` total, start with the closing shares times the closing price. Subtract the opening shares times the opening price and the `value_swapped_in` amount, then add the `value_swapped_out` amount.
    public let savings: RetrieveFinancialReportsResponseSavings?
    public let total: Double
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        balances: [RetrieveFinancialReportsResponseBalancesItem]? = nil,
        beginningBalance: Nullable<Double>? = nil,
        currencies: [String]? = nil,
        endingBalance: Nullable<Double>? = nil,
        fxExcludedCurrencies: [String]? = nil,
        paymentFeeBreakdown: [RetrieveFinancialReportsResponsePaymentFeeBreakdownItem]? = nil,
        reportType: RetrieveFinancialReportsResponseReportType,
        rows: [RetrieveFinancialReportsResponseRowsItem],
        savings: RetrieveFinancialReportsResponseSavings? = nil,
        total: Double,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.balances = balances
        self.beginningBalance = beginningBalance
        self.currencies = currencies
        self.endingBalance = endingBalance
        self.fxExcludedCurrencies = fxExcludedCurrencies
        self.paymentFeeBreakdown = paymentFeeBreakdown
        self.reportType = reportType
        self.rows = rows
        self.savings = savings
        self.total = total
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.balances = try container.decodeIfPresent([RetrieveFinancialReportsResponseBalancesItem].self, forKey: .balances)
        self.beginningBalance = try container.decodeNullableIfPresent(Double.self, forKey: .beginningBalance)
        self.currencies = try container.decodeIfPresent([String].self, forKey: .currencies)
        self.endingBalance = try container.decodeNullableIfPresent(Double.self, forKey: .endingBalance)
        self.fxExcludedCurrencies = try container.decodeIfPresent([String].self, forKey: .fxExcludedCurrencies)
        self.paymentFeeBreakdown = try container.decodeIfPresent([RetrieveFinancialReportsResponsePaymentFeeBreakdownItem].self, forKey: .paymentFeeBreakdown)
        self.reportType = try container.decode(RetrieveFinancialReportsResponseReportType.self, forKey: .reportType)
        self.rows = try container.decode([RetrieveFinancialReportsResponseRowsItem].self, forKey: .rows)
        self.savings = try container.decodeIfPresent(RetrieveFinancialReportsResponseSavings.self, forKey: .savings)
        self.total = try container.decode(Double.self, forKey: .total)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.balances, forKey: .balances)
        try container.encodeNullableIfPresent(self.beginningBalance, forKey: .beginningBalance)
        try container.encodeIfPresent(self.currencies, forKey: .currencies)
        try container.encodeNullableIfPresent(self.endingBalance, forKey: .endingBalance)
        try container.encodeIfPresent(self.fxExcludedCurrencies, forKey: .fxExcludedCurrencies)
        try container.encodeIfPresent(self.paymentFeeBreakdown, forKey: .paymentFeeBreakdown)
        try container.encode(self.reportType, forKey: .reportType)
        try container.encode(self.rows, forKey: .rows)
        try container.encodeIfPresent(self.savings, forKey: .savings)
        try container.encode(self.total, forKey: .total)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case balances
        case beginningBalance = "beginning_balance"
        case currencies
        case endingBalance = "ending_balance"
        case fxExcludedCurrencies = "fx_excluded_currencies"
        case paymentFeeBreakdown = "payment_fee_breakdown"
        case reportType = "report_type"
        case rows
        case savings
        case total
    }
}
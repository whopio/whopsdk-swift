import Foundation

public struct PartnerRevenueLinesReportsResponseDataReportsItemRowsItem: Codable, Hashable, Sendable {
    /// Commission paid on the line's income source in the window. `null` while a day of the window is still being read. Also `null` on a line with no known income source.
    public let commission: Nullable<Money>?
    public let incomeSource: Nullable<PartnerRevenueLinesReportsResponseDataReportsItemRowsItemIncomeSource>?
    /// `1` when the line's income source paid commission in the window, else `0`. `null` while a day of the window is still being read.
    public let paid: Nullable<Int>?
    public let revenueLine: Nullable<PartnerRevenueLinesReportsResponseDataReportsItemRowsItemRevenueLine>?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        commission: Nullable<Money>? = nil,
        incomeSource: Nullable<PartnerRevenueLinesReportsResponseDataReportsItemRowsItemIncomeSource>? = nil,
        paid: Nullable<Int>? = nil,
        revenueLine: Nullable<PartnerRevenueLinesReportsResponseDataReportsItemRowsItemRevenueLine>? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.commission = commission
        self.incomeSource = incomeSource
        self.paid = paid
        self.revenueLine = revenueLine
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.commission = try container.decodeNullableIfPresent(Money.self, forKey: .commission)
        self.incomeSource = try container.decodeNullableIfPresent(PartnerRevenueLinesReportsResponseDataReportsItemRowsItemIncomeSource.self, forKey: .incomeSource)
        self.paid = try container.decodeNullableIfPresent(Int.self, forKey: .paid)
        self.revenueLine = try container.decodeNullableIfPresent(PartnerRevenueLinesReportsResponseDataReportsItemRowsItemRevenueLine.self, forKey: .revenueLine)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeNullableIfPresent(self.commission, forKey: .commission)
        try container.encodeNullableIfPresent(self.incomeSource, forKey: .incomeSource)
        try container.encodeNullableIfPresent(self.paid, forKey: .paid)
        try container.encodeNullableIfPresent(self.revenueLine, forKey: .revenueLine)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case commission
        case incomeSource = "income_source"
        case paid
        case revenueLine = "revenue_line"
    }
}
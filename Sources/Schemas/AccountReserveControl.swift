import Foundation

public struct AccountReserveControl: Codable, Hashable, Sendable {
    /// The total the platform asked this subaccount to hold in reserve, in USD. `null` unless `set_by` is `platform` and the platform set an amount. The amount held now is on `GET /accounts/{id}/reserves`.
    public let amount: Nullable<Money>
    /// Number of days reserved funds are held before release.
    public let holdPeriodDays: Int
    /// Percentage of incoming payment volume held in reserve. `null` when no reserve is applied.
    public let percentage: Nullable<Double>
    /// Who sets this reserve. `whop` when Whop sets it. `platform` when the platform that covers this subaccount's negative balances set it with `PATCH /accounts/{id}`. Whop then leaves it alone. It goes back to Whop when the platform sends `whop`, Whop stops the cover, or Whop staff set another reserve.
    public let setBy: AccountReserveControlSetBy
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        amount: Nullable<Money>,
        holdPeriodDays: Int,
        percentage: Nullable<Double>,
        setBy: AccountReserveControlSetBy,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.amount = amount
        self.holdPeriodDays = holdPeriodDays
        self.percentage = percentage
        self.setBy = setBy
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.amount = try container.decode(Nullable<Money>.self, forKey: .amount)
        self.holdPeriodDays = try container.decode(Int.self, forKey: .holdPeriodDays)
        self.percentage = try container.decode(Nullable<Double>.self, forKey: .percentage)
        self.setBy = try container.decode(AccountReserveControlSetBy.self, forKey: .setBy)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.amount, forKey: .amount)
        try container.encode(self.holdPeriodDays, forKey: .holdPeriodDays)
        try container.encode(self.percentage, forKey: .percentage)
        try container.encode(self.setBy, forKey: .setBy)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case amount
        case holdPeriodDays = "hold_period_days"
        case percentage
        case setBy = "set_by"
    }
}
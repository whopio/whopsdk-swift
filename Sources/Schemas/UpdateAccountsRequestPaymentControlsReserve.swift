import Foundation

/// Who sets the subaccount's reserve, and the reserve itself. Send `set_by` `platform` with `percentage` to take the reserve, or `set_by` `whop` to hand it back to Whop. Only the platform that covers this subaccount's negative balances can change it, with its API key. Sending back the object from `GET` unchanged, or without `set_by`, changes nothing. A reserve applies to payments from now on and doesn't release funds already in reserve.
public struct UpdateAccountsRequestPaymentControlsReserve: Codable, Hashable, Sendable {
    /// The total to hold in reserve now, in USD. Whop reserves or releases funds to reach it when it differs from the amount you set before. It doesn't change later: new payments still add the `percentage`. Takes the money object `GET` returns, and Whop ignores `decimals` and `display_decimals`.
    public let amount: Nullable<UpdateAccountsRequestPaymentControlsReserveAmount>?
    /// How many days each reserved amount is held before it is released, from `1` to `365`. Required when `percentage` is above `0`. Left out, the current hold period stays.
    public let holdPeriodDays: Nullable<Int>?
    /// The percentage of each payment held in reserve, from `0` to `100`, with at most one decimal place. `0` or `null` holds no reserve. Left out, the current percentage stays.
    public let percentage: Nullable<Double>?
    /// `platform` to set the reserve yourself. `whop` to let Whop set it again. With `whop`, Whop ignores `percentage` and `hold_period_days`.
    public let setBy: UpdateAccountsRequestPaymentControlsReserveSetBy
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        amount: Nullable<UpdateAccountsRequestPaymentControlsReserveAmount>? = nil,
        holdPeriodDays: Nullable<Int>? = nil,
        percentage: Nullable<Double>? = nil,
        setBy: UpdateAccountsRequestPaymentControlsReserveSetBy,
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
        self.amount = try container.decodeNullableIfPresent(UpdateAccountsRequestPaymentControlsReserveAmount.self, forKey: .amount)
        self.holdPeriodDays = try container.decodeNullableIfPresent(Int.self, forKey: .holdPeriodDays)
        self.percentage = try container.decodeNullableIfPresent(Double.self, forKey: .percentage)
        self.setBy = try container.decode(UpdateAccountsRequestPaymentControlsReserveSetBy.self, forKey: .setBy)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeNullableIfPresent(self.amount, forKey: .amount)
        try container.encodeNullableIfPresent(self.holdPeriodDays, forKey: .holdPeriodDays)
        try container.encodeNullableIfPresent(self.percentage, forKey: .percentage)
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
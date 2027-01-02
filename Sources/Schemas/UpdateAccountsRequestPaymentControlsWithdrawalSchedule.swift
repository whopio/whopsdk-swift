import Foundation

/// How often the account's balance withdraws automatically, and to which payout method. A platform can set it on its subaccounts. Sending back the object from `GET` unchanged changes nothing.
public struct UpdateAccountsRequestPaymentControlsWithdrawalSchedule: Codable, Hashable, Sendable {
    /// Day the automatic withdrawal runs on. Required for `weekly`, from `0` (Sunday) to `6` (Saturday). Required for `monthly`, from `1` to `31`. Send it again when you change `frequency`. Whop ignores it for `daily` and `manual`.
    public let day: Nullable<Int>?
    /// How often the balance withdraws automatically. `manual` turns automatic withdrawals off.
    public let frequency: UpdateAccountsRequestPaymentControlsWithdrawalScheduleFrequency?
    /// Read only. Whop ignores it when you send it.
    public let nextPayoutDate: Nullable<String>?
    /// Payout method ID, prefixed `potk_`, that automatic withdrawals pay out to. It must be one of the account's own payout methods. Required to turn automatic withdrawals on when the account has no payout method set for them. `null` keeps the current payout method.
    public let payoutMethodId: Nullable<String>?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        day: Nullable<Int>? = nil,
        frequency: UpdateAccountsRequestPaymentControlsWithdrawalScheduleFrequency? = nil,
        nextPayoutDate: Nullable<String>? = nil,
        payoutMethodId: Nullable<String>? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.day = day
        self.frequency = frequency
        self.nextPayoutDate = nextPayoutDate
        self.payoutMethodId = payoutMethodId
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.day = try container.decodeNullableIfPresent(Int.self, forKey: .day)
        self.frequency = try container.decodeIfPresent(UpdateAccountsRequestPaymentControlsWithdrawalScheduleFrequency.self, forKey: .frequency)
        self.nextPayoutDate = try container.decodeNullableIfPresent(String.self, forKey: .nextPayoutDate)
        self.payoutMethodId = try container.decodeNullableIfPresent(String.self, forKey: .payoutMethodId)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeNullableIfPresent(self.day, forKey: .day)
        try container.encodeIfPresent(self.frequency, forKey: .frequency)
        try container.encodeNullableIfPresent(self.nextPayoutDate, forKey: .nextPayoutDate)
        try container.encodeNullableIfPresent(self.payoutMethodId, forKey: .payoutMethodId)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case day
        case frequency
        case nextPayoutDate = "next_payout_date"
        case payoutMethodId = "payout_method_id"
    }
}
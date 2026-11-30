import Foundation

/// Why the payout ended without paying, or why it reversed after settlement. Present on failed, canceled, denied, and reversed payouts; `null` otherwise.
public struct PostPayoutReversedPayloadDataFailure: Codable, Hashable, Sendable {
    /// Classified failure code from the maintained error catalog.
    public let code: Nullable<String>
    /// The effective time of the reversal that put the funds back in the balance — `null` if they never left it or have not returned yet. Set only once the return is confirmed in the ledger; the ledger posting itself can land moments after this time.
    public let fundsReturnedAt: Nullable<Date>
    /// The provider limit reached by the payout when `code` is `provider_daily_limit_reached`. `null` when the failure does not carry a limit.
    public let limit: Nullable<PayoutFailureLimit>
    /// Human-readable explanation of the failure. Callers holding `payout:destination:read` may receive text personalized to the destination. Other callers get the generic catalog message.
    public let message: Nullable<String>
    /// What to do before a new payout can succeed. `withdraw_again` means that the payout method needs no change. `null` when the failure has no code from the error catalog, or when the account owner canceled the payout.
    public let nextStep: Nullable<PostPayoutReversedPayloadDataFailureNextStep>
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        code: Nullable<String>,
        fundsReturnedAt: Nullable<Date>,
        limit: Nullable<PayoutFailureLimit>,
        message: Nullable<String>,
        nextStep: Nullable<PostPayoutReversedPayloadDataFailureNextStep>,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.code = code
        self.fundsReturnedAt = fundsReturnedAt
        self.limit = limit
        self.message = message
        self.nextStep = nextStep
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.code = try container.decode(Nullable<String>.self, forKey: .code)
        self.fundsReturnedAt = try container.decode(Nullable<Date>.self, forKey: .fundsReturnedAt)
        self.limit = try container.decode(Nullable<PayoutFailureLimit>.self, forKey: .limit)
        self.message = try container.decode(Nullable<String>.self, forKey: .message)
        self.nextStep = try container.decode(Nullable<PostPayoutReversedPayloadDataFailureNextStep>.self, forKey: .nextStep)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.code, forKey: .code)
        try container.encode(self.fundsReturnedAt, forKey: .fundsReturnedAt)
        try container.encode(self.limit, forKey: .limit)
        try container.encode(self.message, forKey: .message)
        try container.encode(self.nextStep, forKey: .nextStep)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case code
        case fundsReturnedAt = "funds_returned_at"
        case limit
        case message
        case nextStep = "next_step"
    }
}
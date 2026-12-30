import Foundation

extension Requests {
    public struct UpdateMembershipsRequest: Codable, Hashable, Sendable {
        /// Number of days between recurring charges, applied to every recurring variant so future renewals use the same cadence. Sets the current period end to the current period start plus this value; when the value is a multiple of 30 or is 365, a membership that renews on a fixed day of the month (for example, after `current_period_end` was set) ends on that day instead. The new period end must remain in the future. Only for active, trialing, or past-due memberships billed automatically by Whop; invoice, externally billed, and canceling memberships are not supported. Existing non-daily memberships cannot be changed to daily billing. Cannot be combined with other fields.
        public let billingPeriodDays: Int?
        /// Set to `true` to end access at the end of the billing period. Past-due memberships end immediately. Set to `false` with `member:manage` to undo a period-end cancellation. This keeps any separate `cancels_at` date.
        public let cancelAtPeriodEnd: Bool?
        /// The date after which the membership stops renewing, as an ISO 8601 timestamp. Renewals due before it still charge, and the membership cancels at the first renewal on or after it. It must be in the future. Pass `null` to remove the date. Only for active, trialing, or past-due renewing memberships billed by Whop that are not already canceling at period end. Canceling at period end later ends the membership sooner and keeps the date, which applies again if that cancellation is reversed. Requires the `member:manage` permission. Cannot be combined with `cancel_at_period_end`.
        public let cancelsAt: Nullable<Date>?
        /// When the next renewal charges, as an ISO 8601 timestamp. A date without a time means midnight UTC. It must fall after today in UTC. Later renewals follow on from this date. Automatic renewals on a variant billed every 30, 60, 90 … 360 or 365 days stay on this day of the month, in UTC. When a month is shorter, they fall on its last day. Only for active or trialing renewing memberships billed by Whop whose payments are not paused. Can be combined only with `renewal_price`.
        public let currentPeriodEnd: Date?
        /// Key-value pairs to merge into the membership's metadata. Pass an empty object to clear it. Keys that Whop manages can't be added or changed.
        public let metadata: [String: JSONValue]?
        /// The ID of a payment method the customer has saved with your account. Future renewals charge it, and an open past-due payment is retried on it right away. Requires the `member:payment_methods:manage` permission.
        public let paymentMethodId: String?
        /// The amount future renewals charge, in the membership's renewal currency. It can only lower the current renewal price. Moves only this membership to the new price and emails the customer the change. Only for active or trialing renewing memberships billed by Whop whose payments are not paused. Can be combined only with `current_period_end`.
        public let renewalPrice: Double?
        /// The ID of the variant to switch to at renewal, prefixed `plan_`. It must use the same currency and billing period. Pass `null` to clear the change. Send this field by itself. Requires the member:manage permission.
        public let scheduledVariantId: Nullable<String>?
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            billingPeriodDays: Int? = nil,
            cancelAtPeriodEnd: Bool? = nil,
            cancelsAt: Nullable<Date>? = nil,
            currentPeriodEnd: Date? = nil,
            metadata: [String: JSONValue]? = nil,
            paymentMethodId: String? = nil,
            renewalPrice: Double? = nil,
            scheduledVariantId: Nullable<String>? = nil,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.billingPeriodDays = billingPeriodDays
            self.cancelAtPeriodEnd = cancelAtPeriodEnd
            self.cancelsAt = cancelsAt
            self.currentPeriodEnd = currentPeriodEnd
            self.metadata = metadata
            self.paymentMethodId = paymentMethodId
            self.renewalPrice = renewalPrice
            self.scheduledVariantId = scheduledVariantId
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.billingPeriodDays = try container.decodeIfPresent(Int.self, forKey: .billingPeriodDays)
            self.cancelAtPeriodEnd = try container.decodeIfPresent(Bool.self, forKey: .cancelAtPeriodEnd)
            self.cancelsAt = try container.decodeNullableIfPresent(Date.self, forKey: .cancelsAt)
            self.currentPeriodEnd = try container.decodeIfPresent(Date.self, forKey: .currentPeriodEnd)
            self.metadata = try container.decodeIfPresent([String: JSONValue].self, forKey: .metadata)
            self.paymentMethodId = try container.decodeIfPresent(String.self, forKey: .paymentMethodId)
            self.renewalPrice = try container.decodeIfPresent(Double.self, forKey: .renewalPrice)
            self.scheduledVariantId = try container.decodeNullableIfPresent(String.self, forKey: .scheduledVariantId)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encodeIfPresent(self.billingPeriodDays, forKey: .billingPeriodDays)
            try container.encodeIfPresent(self.cancelAtPeriodEnd, forKey: .cancelAtPeriodEnd)
            try container.encodeNullableIfPresent(self.cancelsAt, forKey: .cancelsAt)
            try container.encodeIfPresent(self.currentPeriodEnd, forKey: .currentPeriodEnd)
            try container.encodeIfPresent(self.metadata, forKey: .metadata)
            try container.encodeIfPresent(self.paymentMethodId, forKey: .paymentMethodId)
            try container.encodeIfPresent(self.renewalPrice, forKey: .renewalPrice)
            try container.encodeNullableIfPresent(self.scheduledVariantId, forKey: .scheduledVariantId)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case billingPeriodDays = "billing_period_days"
            case cancelAtPeriodEnd = "cancel_at_period_end"
            case cancelsAt = "cancels_at"
            case currentPeriodEnd = "current_period_end"
            case metadata
            case paymentMethodId = "payment_method_id"
            case renewalPrice = "renewal_price"
            case scheduledVariantId = "scheduled_variant_id"
        }
    }
}
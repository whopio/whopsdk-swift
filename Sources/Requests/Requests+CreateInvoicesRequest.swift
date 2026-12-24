import Foundation

extension Requests {
    public struct CreateInvoicesRequest: Codable, Hashable, Sendable {
        /// The issuing account.
        public let accountId: String
        /// Name that overrides the member's name on this invoice. It shows under Bill to on the invoice and its PDF. It does not change the member or their other invoices. Renewal invoices for the same subscription keep it. Whop removes spaces at the start and end. `null` or a blank string removes the override. You can change it on `draft`, `open`, and `uncollectible` invoices.
        public let billToName: Nullable<String>?
        /// Create a billing address linked to this member.
        public let billingAddress: Nullable<CreateInvoicesRequestBillingAddress>?
        /// The buyer's adjustable fee in percentage points, with at most two decimal places: `0` for none, or between 5 and 100. The account keeps it, and Whop waives its take rate on the invoice.
        public let buyerFeePercentage: Double?
        /// When true, the customer pays only each item's initial fee now, and their payment method is first charged the renewal price at `subscription_starts_at`. The membership is `scheduled` and has no access until then. Needs `subscription_starts_at`, items that all renew, no split pay, and renewals that charge the payment method. With nothing due now, it also needs `payment_method_id`. Defaults to `false`. Can be updated on drafts.
        public let chargeAtSubscriptionStart: Bool?
        /// The contact name when creating an email-only member.
        public let customerName: Nullable<String>?
        /// An amount taken off the invoice's items, in their currency. The items share it by what each has left after its own `discount_amount`, and the buyer fee is charged on what is left. It can't be more than the items come to after their own discounts. What is left must be 0, or at least $1.00 in the invoice's currency. It applies to this invoice only, never to renewals. `null` or `0` removes it. Can be updated on drafts. Above 0, requires plan:create. So does keeping it while items are added, removed or come to less, or while the first charge moves, unless the request removes it.
        public let discountAmount: Nullable<Double>?
        /// When payment is due, as an ISO 8601 timestamp.
        public let dueAt: Nullable<Date>?
        /// Resolve or create the member for this email, creating a Whop user when none exists. Mutually exclusive with member_id.
        public let emailAddress: Nullable<String>?
        /// The variants being invoiced, all in the same currency. Each variant may appear once. Use quantity for multiple units. A recurring variant must belong to a product. Its first invoice charges `initial_price` plus `renewal_price`. Later invoices charge only `renewal_price`. When the variant has `trial_period_days`, the first invoice charges only `initial_price`. Paying it starts the trial, and the first renewal is billed when the trial ends. A customer who already had a subscription to the variant gets no trial, so paying starts a paid billing period immediately. Renewal invoices never start a trial. When the trial leaves nothing due, issuing or sending needs a `payment_method_id` or the `send_invoice` collection method. The subscription uses the `collection_method` the invoice was sent or issued with. A finite payment count includes the first paid invoice. With several items, every item that has a product must be a regular product, and all items need compatible payment, tax, access, and trial settings.
        public let items: [CreateInvoicesRequestItemsItem]
        /// An address associated with the member. Mutually exclusive with billing_address.
        public let mailingAddressId: Nullable<String>?
        /// The billed customer, a member of the account, prefixed `mber_`. It can't change once the draft is created. Changing email recipients does not change this buyer.
        public let memberId: Nullable<String>?
        /// A note to the customer, shown on the invoice email, PDF, and checkout page with its line breaks kept. Trimmed; `null` or blank clears it. Can be updated on draft, open, or uncollectible invoices.
        public let memo: Nullable<String>?
        /// Up to 50 caller-owned string key/value pairs. An update replaces all of the pairs, and an empty object clears them. The `invoice_memo` key is reserved and ignored. Set `memo` instead. Can be updated on draft, open, or uncollectible invoices. Keys that Whop manages can't be added or changed.
        public let metadata: [String: String]?
        /// The payment methods the customer can choose from when paying through the invoice's checkout link, in the shape a variant or checkout configuration takes. It takes precedence over the invoice's variants and the account, and changes neither. Send both lists. `null` uses its variants' payment methods. Can be updated on drafts.
        public let paymentMethodConfiguration: Nullable<CreateInvoicesRequestPaymentMethodConfiguration>?
        /// A saved payment method belonging to the member, prefixed `payt_`. Sending or issuing the invoice charges this method at the `charge_at` passed to that call, otherwise on `due_at`, or right away when there is no `due_at` or it has passed. Sending also emails the invoice now when the charge is later; issuing does not. Setting it needs `payment:charge`.
        public let paymentMethodId: Nullable<String>?
        /// Email addresses saved for invoice delivery, independent of the billed customer. Saving them sends no email. Defaults to the customer email when omitted on create. Can be updated on draft, open, or uncollectible invoices.
        public let recipientEmails: [String]?
        /// Whether past due reminders are on for this invoice. Defaults to `true`. Set it to `false` to stop them, including ones already scheduled. Reminders go out only while this and the account's `invoice_reminder_emails` preference are both `true`. The invoice itself is still sent. Can be updated on draft, open, or uncollectible invoices.
        public let remindersEnabled: Bool?
        /// When the first billing period of the invoice's recurring items starts, as an ISO 8601 timestamp in the future. Renewals count from this moment. `null` starts the period when the invoice is paid. Needs a recurring item. Can be updated on drafts. A start date replaces a variant's free trial, and the invoice bills the full price. With `charge_at_subscription_start`, the subscription, its first renewal charge and its access begin at this moment instead.
        public let subscriptionStartsAt: Nullable<Date>?
        /// The IANA time zone for the dates on the invoice's email and PDF. Set it so the due date reads as the day you picked. When omitted, a new invoice uses the time zone Whop has for the user creating it, else UTC. Can be updated on drafts.
        public let timeZone: Nullable<String>?
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            accountId: String,
            billToName: Nullable<String>? = nil,
            billingAddress: Nullable<CreateInvoicesRequestBillingAddress>? = nil,
            buyerFeePercentage: Double? = nil,
            chargeAtSubscriptionStart: Bool? = nil,
            customerName: Nullable<String>? = nil,
            discountAmount: Nullable<Double>? = nil,
            dueAt: Nullable<Date>? = nil,
            emailAddress: Nullable<String>? = nil,
            items: [CreateInvoicesRequestItemsItem],
            mailingAddressId: Nullable<String>? = nil,
            memberId: Nullable<String>? = nil,
            memo: Nullable<String>? = nil,
            metadata: [String: String]? = nil,
            paymentMethodConfiguration: Nullable<CreateInvoicesRequestPaymentMethodConfiguration>? = nil,
            paymentMethodId: Nullable<String>? = nil,
            recipientEmails: [String]? = nil,
            remindersEnabled: Bool? = nil,
            subscriptionStartsAt: Nullable<Date>? = nil,
            timeZone: Nullable<String>? = nil,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.accountId = accountId
            self.billToName = billToName
            self.billingAddress = billingAddress
            self.buyerFeePercentage = buyerFeePercentage
            self.chargeAtSubscriptionStart = chargeAtSubscriptionStart
            self.customerName = customerName
            self.discountAmount = discountAmount
            self.dueAt = dueAt
            self.emailAddress = emailAddress
            self.items = items
            self.mailingAddressId = mailingAddressId
            self.memberId = memberId
            self.memo = memo
            self.metadata = metadata
            self.paymentMethodConfiguration = paymentMethodConfiguration
            self.paymentMethodId = paymentMethodId
            self.recipientEmails = recipientEmails
            self.remindersEnabled = remindersEnabled
            self.subscriptionStartsAt = subscriptionStartsAt
            self.timeZone = timeZone
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.accountId = try container.decode(String.self, forKey: .accountId)
            self.billToName = try container.decodeNullableIfPresent(String.self, forKey: .billToName)
            self.billingAddress = try container.decodeNullableIfPresent(CreateInvoicesRequestBillingAddress.self, forKey: .billingAddress)
            self.buyerFeePercentage = try container.decodeIfPresent(Double.self, forKey: .buyerFeePercentage)
            self.chargeAtSubscriptionStart = try container.decodeIfPresent(Bool.self, forKey: .chargeAtSubscriptionStart)
            self.customerName = try container.decodeNullableIfPresent(String.self, forKey: .customerName)
            self.discountAmount = try container.decodeNullableIfPresent(Double.self, forKey: .discountAmount)
            self.dueAt = try container.decodeNullableIfPresent(Date.self, forKey: .dueAt)
            self.emailAddress = try container.decodeNullableIfPresent(String.self, forKey: .emailAddress)
            self.items = try container.decode([CreateInvoicesRequestItemsItem].self, forKey: .items)
            self.mailingAddressId = try container.decodeNullableIfPresent(String.self, forKey: .mailingAddressId)
            self.memberId = try container.decodeNullableIfPresent(String.self, forKey: .memberId)
            self.memo = try container.decodeNullableIfPresent(String.self, forKey: .memo)
            self.metadata = try container.decodeIfPresent([String: String].self, forKey: .metadata)
            self.paymentMethodConfiguration = try container.decodeNullableIfPresent(CreateInvoicesRequestPaymentMethodConfiguration.self, forKey: .paymentMethodConfiguration)
            self.paymentMethodId = try container.decodeNullableIfPresent(String.self, forKey: .paymentMethodId)
            self.recipientEmails = try container.decodeIfPresent([String].self, forKey: .recipientEmails)
            self.remindersEnabled = try container.decodeIfPresent(Bool.self, forKey: .remindersEnabled)
            self.subscriptionStartsAt = try container.decodeNullableIfPresent(Date.self, forKey: .subscriptionStartsAt)
            self.timeZone = try container.decodeNullableIfPresent(String.self, forKey: .timeZone)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encode(self.accountId, forKey: .accountId)
            try container.encodeNullableIfPresent(self.billToName, forKey: .billToName)
            try container.encodeNullableIfPresent(self.billingAddress, forKey: .billingAddress)
            try container.encodeIfPresent(self.buyerFeePercentage, forKey: .buyerFeePercentage)
            try container.encodeIfPresent(self.chargeAtSubscriptionStart, forKey: .chargeAtSubscriptionStart)
            try container.encodeNullableIfPresent(self.customerName, forKey: .customerName)
            try container.encodeNullableIfPresent(self.discountAmount, forKey: .discountAmount)
            try container.encodeNullableIfPresent(self.dueAt, forKey: .dueAt)
            try container.encodeNullableIfPresent(self.emailAddress, forKey: .emailAddress)
            try container.encode(self.items, forKey: .items)
            try container.encodeNullableIfPresent(self.mailingAddressId, forKey: .mailingAddressId)
            try container.encodeNullableIfPresent(self.memberId, forKey: .memberId)
            try container.encodeNullableIfPresent(self.memo, forKey: .memo)
            try container.encodeIfPresent(self.metadata, forKey: .metadata)
            try container.encodeNullableIfPresent(self.paymentMethodConfiguration, forKey: .paymentMethodConfiguration)
            try container.encodeNullableIfPresent(self.paymentMethodId, forKey: .paymentMethodId)
            try container.encodeIfPresent(self.recipientEmails, forKey: .recipientEmails)
            try container.encodeIfPresent(self.remindersEnabled, forKey: .remindersEnabled)
            try container.encodeNullableIfPresent(self.subscriptionStartsAt, forKey: .subscriptionStartsAt)
            try container.encodeNullableIfPresent(self.timeZone, forKey: .timeZone)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case accountId = "account_id"
            case billToName = "bill_to_name"
            case billingAddress = "billing_address"
            case buyerFeePercentage = "buyer_fee_percentage"
            case chargeAtSubscriptionStart = "charge_at_subscription_start"
            case customerName = "customer_name"
            case discountAmount = "discount_amount"
            case dueAt = "due_at"
            case emailAddress = "email_address"
            case items
            case mailingAddressId = "mailing_address_id"
            case memberId = "member_id"
            case memo
            case metadata
            case paymentMethodConfiguration = "payment_method_configuration"
            case paymentMethodId = "payment_method_id"
            case recipientEmails = "recipient_emails"
            case remindersEnabled = "reminders_enabled"
            case subscriptionStartsAt = "subscription_starts_at"
            case timeZone = "time_zone"
        }
    }
}
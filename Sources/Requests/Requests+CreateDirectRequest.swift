import Foundation

extension Requests {
    public struct CreateDirectRequest: Codable, Hashable, Sendable {
        /// The account the purchase belongs to, prefixed `biz_`.
        public let accountId: String
        /// The promo code as the buyer typed it, matched within the account regardless of case and surrounding spaces, as checkout matches it. It must be valid for the variant. Send it or `promo_code_id`, not both; an empty or whitespace-only string counts as not sent. A code the account does not have, or one that is no longer active, is refused before anything is written, with the error code `promo_invalid`. A code this purchase cannot use, such as one with no uses left or one restricted to other variants, products or buyers, is refused with `promo_invalid` too, and the error's message says why.
        public let promoCode: Nullable<String>?
        /// An active promo code to apply, prefixed `promo_`. It must belong to the account and be valid for the variant. Send it or `promo_code`, not both. A code this purchase cannot use is refused with the error code `promo_invalid`, and the error's message says why.
        public let promoCodeId: Nullable<String>?
        /// The variant purchased, described by its attributes instead of an id: the variant with exactly these attributes is used, and one is created when none exists. Mutually exclusive with `variant_id` and `line_items`. Creating a variant requires `plan:create`; creating or updating a product requires the corresponding product permission.
        public let variant: PaymentInputVariant?
        /// The variant purchased, prefixed `plan_`. It must belong to the account. Mutually exclusive with `variant` and `line_items`.
        public let variantId: String?
        /// The code an affiliate link carries, which is the affiliate's username. The affiliate is credited for this payment as on a checkout session. A code naming no one eligible to earn on the product is ignored, and the payment goes ahead. A promo code with its own affiliate takes precedence. No affiliate is credited on a variant without a product or on a purchase of several variants. At most 255 characters.
        public let affiliateCode: Nullable<String>?
        /// Minutes after authorization at which Whop captures the hold automatically unless it has been voided. Requires `capture: false`. Between 5 and 5760 (4 days).
        public let autoCaptureAfterMinutes: Nullable<Int>?
        /// The buyer's billing details.
        public let billingDetails: CreateDirectRequestBillingDetails
        /// Whether to capture the payment immediately. Defaults to true. Pass false to place an authorization hold that must be captured in full within five days via the capture endpoint, or automatically after `auto_capture_after_minutes`.
        public let capture: Nullable<Bool>?
        /// What the buyer is purchasing. Each entry names an existing variant by `variant_id`. Several entries form a cart, which requires every variant to be compatible, belong to this account, and use the same currency.
        public let lineItems: [CreateDirectRequestLineItemsItem]?
        /// The member to charge, prefixed `mber_`. When omitted the buyer is resolved from `billing_details.email`.
        public let memberId: Nullable<String>?
        /// Custom metadata to attach to the payment.
        public let metadata: Nullable<[String: Nullable<String>]>?
        /// Whether the charge is merchant-initiated, with the buyer not present. Defaults to false. When true, `payment_method.card.network_transaction_id` is required: a merchant-initiated charge on a card Whop has not charged before carries the id of the card's prior customer-initiated transaction. No 3D Secure step is offered: an issuer that requires the buyer to authenticate declines the charge, and the payment fails with that reason so the card can be charged again with the buyer present. A declined card is not saved.
        public let offSession: Nullable<Bool>?
        /// The payment method to charge, as the raw details the caller holds. Raw details are accepted only on the vault host, where Whop's vault tokenizes them in transit; the official SDKs route this operation there. Whop's own clients, which tokenize with the Basis Theory SDK, send the resulting token intent id to the regular host.
        public let paymentMethod: CreateDirectRequestPaymentMethod
        /// Deprecated: send `variant`, which takes `billing_type` in place of `plan_type`. Accepted only from callers pinned to an API version before 2026-10-27-2.
        public let plan: CreateDirectRequestPlan?
        /// Deprecated: send `variant_id`. Accepted only from callers pinned to an API version before 2026-10-27-2.
        public let planId: String?
        /// A payment quote from `POST /payment_quotes`, prefixed `pq_`. The payment charges exactly the quote: its purchase (its variants and quantities, or the `variant` it priced), which this body may then omit, its promo code, and its tax, the quote's `tax_amount` rather than a figure calculated now. Omit it, or send null, to have tax calculated when the payment is charged. The quote must belong to `account_id`. A purchase field you omit or send as null takes the quote's value; the buyer's email, the addresses and the payment method are this request's own, never the quote's. Whatever you do send must describe the quoted purchase: the same variants, quantities and promo code. A quote that priced `variant` takes only the same `variant` you sent to `POST /payment_quotes` (or omit the purchase to take the quoted one), never `variant_id` or `line_items`, and a quote that priced variants by id never takes `variant`. Unless the quote located no buyer (`located_by` is null), the address the payment carries (its shipping address, else its billing address) must put the buyer where the quote priced tax, by country, state and postal code; otherwise the payment is refused with 400 before the payment method is used. A quote located by IP address or by the country the buyer chose (`located_by` is `ip_address` or `presentment_country`) is a preview and cannot be paid. A `card_present` payment takes only a quote priced with a `card_present` `payment_method`, and its `discount` and `line_items[].discount` must be the ones the quote priced. Any other payment refuses such a quote. A quote is consumed by one payment: a declined payment keeps it and can be retried; a new payment needs a new quote. A quote cannot be charged by a processor that doesn't take quotes, such as a seller's own connected PayPal account; such a payment is refused before the payment method is used. A quote priced in a `presentment_currency` is charged in that currency at the quote's `exchange_rate`. A payment refused over its quote carries an error `code`. `quote_expired`: the quote has expired; quote again. `quote_tax_unavailable`: the quote could not price tax; quote again, or omit `quote_id`. `quote_preview_only`: the quote was located by IP address or by the country the buyer chose; quote again with the buyer's address. `quote_in_use` (409): another payment holds the quote. `quote_mismatch`: the purchase or the buyer's address is not the one quoted. `quote_rate_expired`: the exchange rate the quote was priced at has moved too far to charge; quote again. `payment_method_currency_unsupported`: the payment method cannot pay in the quote's currency; use another method, or quote again in another currency. `quote_processor_unsupported`: the payment would be processed by a processor that doesn't take quotes, such as a seller's own connected PayPal account; use another method, or omit `quote_id` to have tax calculated when the payment is charged.
        public let quoteId: Nullable<String>?
        /// Where the buyer continues after completing an off-site step such as 3D Secure. An absolute https URL without credentials, at most 2,048 characters.
        public let returnUrl: Nullable<String>?
        /// Attests that the buyer was told the card will be saved for later charges. `off_session` for merchant-initiated charges, `on_session` for buyer-present ones.
        public let setupFutureUsage: Nullable<CreateDirectRequestSetupFutureUsage>?
        /// Overrides the text on the buyer's card statement for this payment only. Must start with `WHOP*`, be 5-22 characters, contain at least one letter, and use only Latin letters, numbers, spaces, underscores, hyphens, or asterisks.
        public let statementDescriptor: Nullable<String>?
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            accountId: String,
            promoCode: Nullable<String>? = nil,
            promoCodeId: Nullable<String>? = nil,
            variant: PaymentInputVariant? = nil,
            variantId: String? = nil,
            affiliateCode: Nullable<String>? = nil,
            autoCaptureAfterMinutes: Nullable<Int>? = nil,
            billingDetails: CreateDirectRequestBillingDetails,
            capture: Nullable<Bool>? = nil,
            lineItems: [CreateDirectRequestLineItemsItem]? = nil,
            memberId: Nullable<String>? = nil,
            metadata: Nullable<[String: Nullable<String>]>? = nil,
            offSession: Nullable<Bool>? = nil,
            paymentMethod: CreateDirectRequestPaymentMethod,
            plan: CreateDirectRequestPlan? = nil,
            planId: String? = nil,
            quoteId: Nullable<String>? = nil,
            returnUrl: Nullable<String>? = nil,
            setupFutureUsage: Nullable<CreateDirectRequestSetupFutureUsage>? = nil,
            statementDescriptor: Nullable<String>? = nil,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.accountId = accountId
            self.promoCode = promoCode
            self.promoCodeId = promoCodeId
            self.variant = variant
            self.variantId = variantId
            self.affiliateCode = affiliateCode
            self.autoCaptureAfterMinutes = autoCaptureAfterMinutes
            self.billingDetails = billingDetails
            self.capture = capture
            self.lineItems = lineItems
            self.memberId = memberId
            self.metadata = metadata
            self.offSession = offSession
            self.paymentMethod = paymentMethod
            self.plan = plan
            self.planId = planId
            self.quoteId = quoteId
            self.returnUrl = returnUrl
            self.setupFutureUsage = setupFutureUsage
            self.statementDescriptor = statementDescriptor
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.accountId = try container.decode(String.self, forKey: .accountId)
            self.promoCode = try container.decodeNullableIfPresent(String.self, forKey: .promoCode)
            self.promoCodeId = try container.decodeNullableIfPresent(String.self, forKey: .promoCodeId)
            self.variant = try container.decodeIfPresent(PaymentInputVariant.self, forKey: .variant)
            self.variantId = try container.decodeIfPresent(String.self, forKey: .variantId)
            self.affiliateCode = try container.decodeNullableIfPresent(String.self, forKey: .affiliateCode)
            self.autoCaptureAfterMinutes = try container.decodeNullableIfPresent(Int.self, forKey: .autoCaptureAfterMinutes)
            self.billingDetails = try container.decode(CreateDirectRequestBillingDetails.self, forKey: .billingDetails)
            self.capture = try container.decodeNullableIfPresent(Bool.self, forKey: .capture)
            self.lineItems = try container.decodeIfPresent([CreateDirectRequestLineItemsItem].self, forKey: .lineItems)
            self.memberId = try container.decodeNullableIfPresent(String.self, forKey: .memberId)
            self.metadata = try container.decodeNullableIfPresent([String: Nullable<String>].self, forKey: .metadata)
            self.offSession = try container.decodeNullableIfPresent(Bool.self, forKey: .offSession)
            self.paymentMethod = try container.decode(CreateDirectRequestPaymentMethod.self, forKey: .paymentMethod)
            self.plan = try container.decodeIfPresent(CreateDirectRequestPlan.self, forKey: .plan)
            self.planId = try container.decodeIfPresent(String.self, forKey: .planId)
            self.quoteId = try container.decodeNullableIfPresent(String.self, forKey: .quoteId)
            self.returnUrl = try container.decodeNullableIfPresent(String.self, forKey: .returnUrl)
            self.setupFutureUsage = try container.decodeNullableIfPresent(CreateDirectRequestSetupFutureUsage.self, forKey: .setupFutureUsage)
            self.statementDescriptor = try container.decodeNullableIfPresent(String.self, forKey: .statementDescriptor)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encode(self.accountId, forKey: .accountId)
            try container.encodeNullableIfPresent(self.promoCode, forKey: .promoCode)
            try container.encodeNullableIfPresent(self.promoCodeId, forKey: .promoCodeId)
            try container.encodeIfPresent(self.variant, forKey: .variant)
            try container.encodeIfPresent(self.variantId, forKey: .variantId)
            try container.encodeNullableIfPresent(self.affiliateCode, forKey: .affiliateCode)
            try container.encodeNullableIfPresent(self.autoCaptureAfterMinutes, forKey: .autoCaptureAfterMinutes)
            try container.encode(self.billingDetails, forKey: .billingDetails)
            try container.encodeNullableIfPresent(self.capture, forKey: .capture)
            try container.encodeIfPresent(self.lineItems, forKey: .lineItems)
            try container.encodeNullableIfPresent(self.memberId, forKey: .memberId)
            try container.encodeNullableIfPresent(self.metadata, forKey: .metadata)
            try container.encodeNullableIfPresent(self.offSession, forKey: .offSession)
            try container.encode(self.paymentMethod, forKey: .paymentMethod)
            try container.encodeIfPresent(self.plan, forKey: .plan)
            try container.encodeIfPresent(self.planId, forKey: .planId)
            try container.encodeNullableIfPresent(self.quoteId, forKey: .quoteId)
            try container.encodeNullableIfPresent(self.returnUrl, forKey: .returnUrl)
            try container.encodeNullableIfPresent(self.setupFutureUsage, forKey: .setupFutureUsage)
            try container.encodeNullableIfPresent(self.statementDescriptor, forKey: .statementDescriptor)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case accountId = "account_id"
            case promoCode = "promo_code"
            case promoCodeId = "promo_code_id"
            case variant
            case variantId = "variant_id"
            case affiliateCode = "affiliate_code"
            case autoCaptureAfterMinutes = "auto_capture_after_minutes"
            case billingDetails = "billing_details"
            case capture
            case lineItems = "line_items"
            case memberId = "member_id"
            case metadata
            case offSession = "off_session"
            case paymentMethod = "payment_method"
            case plan
            case planId = "plan_id"
            case quoteId = "quote_id"
            case returnUrl = "return_url"
            case setupFutureUsage = "setup_future_usage"
            case statementDescriptor = "statement_descriptor"
        }
    }
}
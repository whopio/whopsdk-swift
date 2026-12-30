import Foundation

extension Requests {
    public struct UpdatePreferencesRequest: Codable, Hashable, Sendable {
        /// Opens an advertising certification application, keyed by certification type (`prescription_drug_ads`). Set the entry's `status` to `pending_information` to start, then answer the requested fields with `PATCH /verifications/{id}`. The application is approved when every field is answered. Only one application per type can be open at a time. Requires the `ad_campaign:create` scope on your API key.
        public let adsCertifications: [String: UpdatePreferencesRequestAdsCertificationsValue]?
        /// How the account pays for Whop Ads spend. Requires `primary`; `backup` is optional and covers the charge when the primary fails. Requires the `ad_campaign:create` scope on your API key. Configuring a `card` requires a user token; account API keys can configure only `platform_balance` sources.
        public let adsPaymentMethods: UpdatePreferencesRequestAdsPaymentMethods?
        /// Lowercase ISO currency code, such as `usd` or `eur`, used to display ad spend and stats. Defaults to `usd`. Requires the `ad_campaign:create` scope on your API key.
        public let adsReportingCurrency: String?
        /// IANA timezone (e.g. `America/New_York`) used to interpret campaign start/end times and to bucket reports. Cannot be cleared once set — pass a new value to change it. Requires the `ad_campaign:create` scope on your API key.
        public let adsSchedulingTimezone: String?
        /// Connects or disconnects the Triple Whale integration, or changes the shop it reports to. Requires the `ad_campaign:create` scope on your API key. Connecting requires a `shop_domain` to report spend against.
        public let adsTripleWhaleIntegration: UpdatePreferencesRequestAdsTripleWhaleIntegration?
        /// The account's affiliate program. Only the fields you send change, and fields left out keep their current values. To clear a field, set it to `null`. To turn affiliates on or off, set `global_affiliate_status` and `member_affiliate_status` on each product with `PATCH /products/{id}`. Requires the `affiliate:update` scope on your API key.
        public let affiliateProgram: UpdatePreferencesRequestAffiliateProgram?
        /// Whether off-session charges, such as renewals, can use a saved card of a brand the account turned off. `false` by default. Checkouts still refuse that brand. Brands that Whop restricted for the account are always refused. Requires the `company:manage_checkout` scope on your API key.
        public let allowDisabledCardBrandsOnRebills: Bool?
        /// Who pays Apple's 30% fee on one-time purchases made in the Whop iOS app. Set it to `company` to sell at the product's own price and pay the fee from the sale. Set it to `buyer` to add about 43% to the iOS price, so the buyer pays the fee. Requires the `company:update` scope on your API key.
        public let appleIapFeePayer: UpdatePreferencesRequestAppleIapFeePayer?
        /// Whether Whop emails members when their membership is canceled or terminated. Set it to `false` to stop these emails while keeping the account's other customer emails. Requires the `company:update` scope on your API key.
        public let cancellationEmails: Bool?
        /// The card image on the hosted card application of this account and its subaccounts, in place of the Whop Card, replaced as a whole. Pass a JSON object containing an `id` from [Create File](/api-reference/files/create-file). Use a PNG, JPEG or WebP of at most 5 MB. It is cropped to the card's 330:208 shape, so 1320 × 832 pixels fits best. Pass `null` to remove it, so the account shows its parent's image or the Whop Card. The account needs custom cards turned on by Whop first. Until then, setting an image is refused. Requires the `payout:account:update` scope on your API key.
        public let cardApplicationImage: Nullable<UpdatePreferencesRequestCardApplicationImage>?
        /// Set it to `true` to turn on Tap to Pay for the account. Whop first checks the payment account that the account collects on, and returns an error when the account cannot take in-person payments. Sending `true` again refreshes a `pending` account. Setting it to `false` is not supported and returns a `400`. Requires the `payout:account:update` scope on your API key.
        public let cardPresentEnabled: Bool?
        /// The card surcharge a point of sale adds to credit card payments, replaced as a whole. You can always turn it off. You can turn it on only when `card_surcharge.maximum_percentage` is not null. Requires the `company:update` scope on your API key.
        public let cardSurcharge: UpdatePreferencesRequestCardSurcharge?
        /// Whether incoming funds are automatically moved to the account's cards balance. Requires a cards balance on the account and the `payout:account:update` scope on your API key.
        public let cardsAutoTopUp: Bool?
        /// Whether Whop Card notifications reach this account's team. Set it to `false` to stop every card email and push notification for the account — application status, verification and action-required alerts, card-ready alerts, declines, large charges, and cashback summaries. Cardholder onboarding invitations still send, because they carry the only link an invited cardholder can onboard with. Requesting a card is rejected while notifications are off, since the request reaches nobody. Cards on personal accounts are unaffected. Requires a cards balance on the account and the `payout:account:update` scope on your API key.
        public let cardsNotifications: Bool?
        /// Whether this account covers its subaccounts' negative balances. When a subaccount's balance is below zero (from refunds, disputes, or fees), the same amount in USD is held as a reserve on this account. The reserve is released back to this account when the subaccount's balance is back to zero. A reserve still held 180 days later is paid to the subaccount and never comes back to this account. The 180 days start when the subaccount went negative or when this was turned on, whichever is later. Once it is on, only Whop can turn it off. Only accounts with subaccounts can set it. Requires the `payout:account:update` scope on your API key.
        public let coversSubaccountNegativeBalances: Bool?
        /// Customer tracking settings for the hosted tracking page and Element, replaced as a whole: fields left out are reset to their defaults. Pass null to clear them, which turns tracking off. Requires the `company:manage_checkout` scope on your API key.
        public let customerTracking: Nullable<UpdatePreferencesRequestCustomerTracking>?
        /// Whop refunds dispute alerts on payments under this amount in USD automatically, before they become chargebacks. A whole number of dollars, no lower than `dispute_alert_auto_refund_minimum_usd`. Returns a `403` when Whop has locked it. Requires the `payment:dispute` scope on your API key.
        public let disputeAlertAutoRefundThresholdUsd: Int?
        /// Whether Whop assembles and files the evidence response when this account's payments are disputed. Off by default; enabling it also opts the account into the success fee charged only on disputes it wins. Requires the `payment:dispute` scope on your API key.
        public let disputeFighterEnabled: Bool?
        /// The account's dispute insurance. Not available to all accounts yet. Requires the `payment:dispute` scope on your API key.
        public let disputeInsurance: UpdatePreferencesRequestDisputeInsurance?
        /// `false` stops renewing: Economic Intelligence stays on until the end of the current period, and the fee is charged until then. `true` keeps it renewing again before then, or turns it on like the `3_days` offer. Can't be combined with `economic_intelligence_duration_key`. Requires the `company:update` scope on your API key.
        public let economicIntelligenceAutoRenew: Bool?
        /// Turns on Economic Intelligence with the offer that has this `key` in `economic_intelligence_offers`, at that offer's fee. Only `3_days`, the auto-renew offer, is accepted. Any other key is rejected. Returns `403` for an account Economic Intelligence is not offered to. Requires the `company:update` scope on your API key.
        public let economicIntelligenceDurationKey: UpdatePreferencesRequestEconomicIntelligenceDurationKey?
        /// Whether Whop emails members when a renewal payment fails or needs them to verify it. Set it to `false` to stop these emails while keeping the account's other customer emails. Subscriptions billed by invoice still get their invoice emails. Requires the `company:update` scope on your API key.
        public let failedPaymentEmails: Bool?
        /// Replaces the account's own cancel reasons, shown to members in this order when they cancel. Pass an option's `id` to keep it, for example when renaming it. Options without an `id` are added, and options left out are removed. Pass an empty array to go back to Whop's default reasons. Members who already picked an option keep the label they saw. Requires the `company:manage_checkout` scope on your API key.
        public let feedbackOptions: [UpdatePreferencesRequestFeedbackOptionsItem]?
        /// How the account pays for handwritten cards, replaced as a whole.
        public let handwrittenCardsPaymentMethod: UpdatePreferencesRequestHandwrittenCardsPaymentMethod?
        /// Whether Whop emails customers past due reminders for unpaid invoices. Set it to `false` to stop them, including ones already scheduled. The invoice itself is still sent. Requires the `company:update` scope on your API key.
        public let invoiceReminderEmails: Bool?
        /// Set it to `account` to make the account the merchant of record. Only some business categories can switch. A subaccount can also switch when Whop has approved its platform. Its business category must not be prohibited. The business must be verified and registered in the United States. The switch cannot be undone. The response shows `pending` until approval. Checkout takes no payments until then. After the switch, the account accepts only card, Apple Pay, Google Pay, crypto and bank wire payments. The account is the merchant of record for card, Apple Pay and Google Pay payments. Whop stays the merchant of record for crypto and bank wire payments. PayPal, buy now pay later and local payment methods stop. Requires the `payout:account:update` scope on your API key.
        public let merchantOfRecord: UpdatePreferencesRequestMerchantOfRecord?
        /// Whether this account's active payment rules apply to future off-session charges, including renewals. Off by default. Requires the payment:manage scope on your API key.
        public let offSessionPaymentRules: Bool?
        /// Receipt that every register of the account's point of sale prints. Requires the `company:manage_checkout` scope on your API key.
        public let posReceipt: UpdatePreferencesRequestPosReceipt?
        /// Settle every new sale into this currency, regardless of the plan's currency or what the buyer paid in; sales converted this way carry an additional 0.5% FX fee. Pass `null` to go back to settling each sale in its plan's currency. Changing it never converts money already in your balances, and it can change at most once a day (see `preferred_settlement_currency_changeable_at`). Requires the `payout:account:update` scope on your API key.
        public let preferredSettlementCurrency: Nullable<UpdatePreferencesRequestPreferredSettlementCurrency>?
        /// Whether Whop emails members the day before their membership renews or their free trial converts. Set it to `false` to stop that reminder. Members still get the reminders card networks require. Requires the `company:update` scope on your API key.
        public let renewalReminderEmails: Bool?
        /// Whether Whop emails customers after a purchase asking them to leave a review. Set it to `false` to stop these emails, including ones already scheduled. Requires the `company:update` scope on your API key.
        public let reviewRequestEmails: Bool?
        /// Whether Whop emails and notifies the teams of this account's subaccounts. Set it to `false` to stop Whop's emails, push, and in-app notifications to them. These include payout, verification, dispute, and card alerts about their accounts. Only accounts with subaccounts can set it. Requires the `company:update` scope on your API key.
        public let subaccountNotifications: Bool?
        /// Whether this account's subaccounts are view-only for their own team members. Set it to `true` to refuse every change a subaccount's team tries to make while still letting them see what their role allows. Only accounts with subaccounts can set it. Requires the `company:update` scope on your API key.
        public let subaccountTeamViewOnly: Bool?
        /// What happens to a subscription once every retry of a renewal payment has failed. `cancel` (the default) cancels it. `none` leaves it past due and keeps billing it each period; access follows the account's past-due access setting. Requires company:manage_checkout permission.
        public let subscriptionFailureBehavior: UpdatePreferencesRequestSubscriptionFailureBehavior?
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            adsCertifications: [String: UpdatePreferencesRequestAdsCertificationsValue]? = nil,
            adsPaymentMethods: UpdatePreferencesRequestAdsPaymentMethods? = nil,
            adsReportingCurrency: String? = nil,
            adsSchedulingTimezone: String? = nil,
            adsTripleWhaleIntegration: UpdatePreferencesRequestAdsTripleWhaleIntegration? = nil,
            affiliateProgram: UpdatePreferencesRequestAffiliateProgram? = nil,
            allowDisabledCardBrandsOnRebills: Bool? = nil,
            appleIapFeePayer: UpdatePreferencesRequestAppleIapFeePayer? = nil,
            cancellationEmails: Bool? = nil,
            cardApplicationImage: Nullable<UpdatePreferencesRequestCardApplicationImage>? = nil,
            cardPresentEnabled: Bool? = nil,
            cardSurcharge: UpdatePreferencesRequestCardSurcharge? = nil,
            cardsAutoTopUp: Bool? = nil,
            cardsNotifications: Bool? = nil,
            coversSubaccountNegativeBalances: Bool? = nil,
            customerTracking: Nullable<UpdatePreferencesRequestCustomerTracking>? = nil,
            disputeAlertAutoRefundThresholdUsd: Int? = nil,
            disputeFighterEnabled: Bool? = nil,
            disputeInsurance: UpdatePreferencesRequestDisputeInsurance? = nil,
            economicIntelligenceAutoRenew: Bool? = nil,
            economicIntelligenceDurationKey: UpdatePreferencesRequestEconomicIntelligenceDurationKey? = nil,
            failedPaymentEmails: Bool? = nil,
            feedbackOptions: [UpdatePreferencesRequestFeedbackOptionsItem]? = nil,
            handwrittenCardsPaymentMethod: UpdatePreferencesRequestHandwrittenCardsPaymentMethod? = nil,
            invoiceReminderEmails: Bool? = nil,
            merchantOfRecord: UpdatePreferencesRequestMerchantOfRecord? = nil,
            offSessionPaymentRules: Bool? = nil,
            posReceipt: UpdatePreferencesRequestPosReceipt? = nil,
            preferredSettlementCurrency: Nullable<UpdatePreferencesRequestPreferredSettlementCurrency>? = nil,
            renewalReminderEmails: Bool? = nil,
            reviewRequestEmails: Bool? = nil,
            subaccountNotifications: Bool? = nil,
            subaccountTeamViewOnly: Bool? = nil,
            subscriptionFailureBehavior: UpdatePreferencesRequestSubscriptionFailureBehavior? = nil,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.adsCertifications = adsCertifications
            self.adsPaymentMethods = adsPaymentMethods
            self.adsReportingCurrency = adsReportingCurrency
            self.adsSchedulingTimezone = adsSchedulingTimezone
            self.adsTripleWhaleIntegration = adsTripleWhaleIntegration
            self.affiliateProgram = affiliateProgram
            self.allowDisabledCardBrandsOnRebills = allowDisabledCardBrandsOnRebills
            self.appleIapFeePayer = appleIapFeePayer
            self.cancellationEmails = cancellationEmails
            self.cardApplicationImage = cardApplicationImage
            self.cardPresentEnabled = cardPresentEnabled
            self.cardSurcharge = cardSurcharge
            self.cardsAutoTopUp = cardsAutoTopUp
            self.cardsNotifications = cardsNotifications
            self.coversSubaccountNegativeBalances = coversSubaccountNegativeBalances
            self.customerTracking = customerTracking
            self.disputeAlertAutoRefundThresholdUsd = disputeAlertAutoRefundThresholdUsd
            self.disputeFighterEnabled = disputeFighterEnabled
            self.disputeInsurance = disputeInsurance
            self.economicIntelligenceAutoRenew = economicIntelligenceAutoRenew
            self.economicIntelligenceDurationKey = economicIntelligenceDurationKey
            self.failedPaymentEmails = failedPaymentEmails
            self.feedbackOptions = feedbackOptions
            self.handwrittenCardsPaymentMethod = handwrittenCardsPaymentMethod
            self.invoiceReminderEmails = invoiceReminderEmails
            self.merchantOfRecord = merchantOfRecord
            self.offSessionPaymentRules = offSessionPaymentRules
            self.posReceipt = posReceipt
            self.preferredSettlementCurrency = preferredSettlementCurrency
            self.renewalReminderEmails = renewalReminderEmails
            self.reviewRequestEmails = reviewRequestEmails
            self.subaccountNotifications = subaccountNotifications
            self.subaccountTeamViewOnly = subaccountTeamViewOnly
            self.subscriptionFailureBehavior = subscriptionFailureBehavior
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.adsCertifications = try container.decodeIfPresent([String: UpdatePreferencesRequestAdsCertificationsValue].self, forKey: .adsCertifications)
            self.adsPaymentMethods = try container.decodeIfPresent(UpdatePreferencesRequestAdsPaymentMethods.self, forKey: .adsPaymentMethods)
            self.adsReportingCurrency = try container.decodeIfPresent(String.self, forKey: .adsReportingCurrency)
            self.adsSchedulingTimezone = try container.decodeIfPresent(String.self, forKey: .adsSchedulingTimezone)
            self.adsTripleWhaleIntegration = try container.decodeIfPresent(UpdatePreferencesRequestAdsTripleWhaleIntegration.self, forKey: .adsTripleWhaleIntegration)
            self.affiliateProgram = try container.decodeIfPresent(UpdatePreferencesRequestAffiliateProgram.self, forKey: .affiliateProgram)
            self.allowDisabledCardBrandsOnRebills = try container.decodeIfPresent(Bool.self, forKey: .allowDisabledCardBrandsOnRebills)
            self.appleIapFeePayer = try container.decodeIfPresent(UpdatePreferencesRequestAppleIapFeePayer.self, forKey: .appleIapFeePayer)
            self.cancellationEmails = try container.decodeIfPresent(Bool.self, forKey: .cancellationEmails)
            self.cardApplicationImage = try container.decodeNullableIfPresent(UpdatePreferencesRequestCardApplicationImage.self, forKey: .cardApplicationImage)
            self.cardPresentEnabled = try container.decodeIfPresent(Bool.self, forKey: .cardPresentEnabled)
            self.cardSurcharge = try container.decodeIfPresent(UpdatePreferencesRequestCardSurcharge.self, forKey: .cardSurcharge)
            self.cardsAutoTopUp = try container.decodeIfPresent(Bool.self, forKey: .cardsAutoTopUp)
            self.cardsNotifications = try container.decodeIfPresent(Bool.self, forKey: .cardsNotifications)
            self.coversSubaccountNegativeBalances = try container.decodeIfPresent(Bool.self, forKey: .coversSubaccountNegativeBalances)
            self.customerTracking = try container.decodeNullableIfPresent(UpdatePreferencesRequestCustomerTracking.self, forKey: .customerTracking)
            self.disputeAlertAutoRefundThresholdUsd = try container.decodeIfPresent(Int.self, forKey: .disputeAlertAutoRefundThresholdUsd)
            self.disputeFighterEnabled = try container.decodeIfPresent(Bool.self, forKey: .disputeFighterEnabled)
            self.disputeInsurance = try container.decodeIfPresent(UpdatePreferencesRequestDisputeInsurance.self, forKey: .disputeInsurance)
            self.economicIntelligenceAutoRenew = try container.decodeIfPresent(Bool.self, forKey: .economicIntelligenceAutoRenew)
            self.economicIntelligenceDurationKey = try container.decodeIfPresent(UpdatePreferencesRequestEconomicIntelligenceDurationKey.self, forKey: .economicIntelligenceDurationKey)
            self.failedPaymentEmails = try container.decodeIfPresent(Bool.self, forKey: .failedPaymentEmails)
            self.feedbackOptions = try container.decodeIfPresent([UpdatePreferencesRequestFeedbackOptionsItem].self, forKey: .feedbackOptions)
            self.handwrittenCardsPaymentMethod = try container.decodeIfPresent(UpdatePreferencesRequestHandwrittenCardsPaymentMethod.self, forKey: .handwrittenCardsPaymentMethod)
            self.invoiceReminderEmails = try container.decodeIfPresent(Bool.self, forKey: .invoiceReminderEmails)
            self.merchantOfRecord = try container.decodeIfPresent(UpdatePreferencesRequestMerchantOfRecord.self, forKey: .merchantOfRecord)
            self.offSessionPaymentRules = try container.decodeIfPresent(Bool.self, forKey: .offSessionPaymentRules)
            self.posReceipt = try container.decodeIfPresent(UpdatePreferencesRequestPosReceipt.self, forKey: .posReceipt)
            self.preferredSettlementCurrency = try container.decodeNullableIfPresent(UpdatePreferencesRequestPreferredSettlementCurrency.self, forKey: .preferredSettlementCurrency)
            self.renewalReminderEmails = try container.decodeIfPresent(Bool.self, forKey: .renewalReminderEmails)
            self.reviewRequestEmails = try container.decodeIfPresent(Bool.self, forKey: .reviewRequestEmails)
            self.subaccountNotifications = try container.decodeIfPresent(Bool.self, forKey: .subaccountNotifications)
            self.subaccountTeamViewOnly = try container.decodeIfPresent(Bool.self, forKey: .subaccountTeamViewOnly)
            self.subscriptionFailureBehavior = try container.decodeIfPresent(UpdatePreferencesRequestSubscriptionFailureBehavior.self, forKey: .subscriptionFailureBehavior)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encodeIfPresent(self.adsCertifications, forKey: .adsCertifications)
            try container.encodeIfPresent(self.adsPaymentMethods, forKey: .adsPaymentMethods)
            try container.encodeIfPresent(self.adsReportingCurrency, forKey: .adsReportingCurrency)
            try container.encodeIfPresent(self.adsSchedulingTimezone, forKey: .adsSchedulingTimezone)
            try container.encodeIfPresent(self.adsTripleWhaleIntegration, forKey: .adsTripleWhaleIntegration)
            try container.encodeIfPresent(self.affiliateProgram, forKey: .affiliateProgram)
            try container.encodeIfPresent(self.allowDisabledCardBrandsOnRebills, forKey: .allowDisabledCardBrandsOnRebills)
            try container.encodeIfPresent(self.appleIapFeePayer, forKey: .appleIapFeePayer)
            try container.encodeIfPresent(self.cancellationEmails, forKey: .cancellationEmails)
            try container.encodeNullableIfPresent(self.cardApplicationImage, forKey: .cardApplicationImage)
            try container.encodeIfPresent(self.cardPresentEnabled, forKey: .cardPresentEnabled)
            try container.encodeIfPresent(self.cardSurcharge, forKey: .cardSurcharge)
            try container.encodeIfPresent(self.cardsAutoTopUp, forKey: .cardsAutoTopUp)
            try container.encodeIfPresent(self.cardsNotifications, forKey: .cardsNotifications)
            try container.encodeIfPresent(self.coversSubaccountNegativeBalances, forKey: .coversSubaccountNegativeBalances)
            try container.encodeNullableIfPresent(self.customerTracking, forKey: .customerTracking)
            try container.encodeIfPresent(self.disputeAlertAutoRefundThresholdUsd, forKey: .disputeAlertAutoRefundThresholdUsd)
            try container.encodeIfPresent(self.disputeFighterEnabled, forKey: .disputeFighterEnabled)
            try container.encodeIfPresent(self.disputeInsurance, forKey: .disputeInsurance)
            try container.encodeIfPresent(self.economicIntelligenceAutoRenew, forKey: .economicIntelligenceAutoRenew)
            try container.encodeIfPresent(self.economicIntelligenceDurationKey, forKey: .economicIntelligenceDurationKey)
            try container.encodeIfPresent(self.failedPaymentEmails, forKey: .failedPaymentEmails)
            try container.encodeIfPresent(self.feedbackOptions, forKey: .feedbackOptions)
            try container.encodeIfPresent(self.handwrittenCardsPaymentMethod, forKey: .handwrittenCardsPaymentMethod)
            try container.encodeIfPresent(self.invoiceReminderEmails, forKey: .invoiceReminderEmails)
            try container.encodeIfPresent(self.merchantOfRecord, forKey: .merchantOfRecord)
            try container.encodeIfPresent(self.offSessionPaymentRules, forKey: .offSessionPaymentRules)
            try container.encodeIfPresent(self.posReceipt, forKey: .posReceipt)
            try container.encodeNullableIfPresent(self.preferredSettlementCurrency, forKey: .preferredSettlementCurrency)
            try container.encodeIfPresent(self.renewalReminderEmails, forKey: .renewalReminderEmails)
            try container.encodeIfPresent(self.reviewRequestEmails, forKey: .reviewRequestEmails)
            try container.encodeIfPresent(self.subaccountNotifications, forKey: .subaccountNotifications)
            try container.encodeIfPresent(self.subaccountTeamViewOnly, forKey: .subaccountTeamViewOnly)
            try container.encodeIfPresent(self.subscriptionFailureBehavior, forKey: .subscriptionFailureBehavior)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case adsCertifications = "ads_certifications"
            case adsPaymentMethods = "ads_payment_methods"
            case adsReportingCurrency = "ads_reporting_currency"
            case adsSchedulingTimezone = "ads_scheduling_timezone"
            case adsTripleWhaleIntegration = "ads_triple_whale_integration"
            case affiliateProgram = "affiliate_program"
            case allowDisabledCardBrandsOnRebills = "allow_disabled_card_brands_on_rebills"
            case appleIapFeePayer = "apple_iap_fee_payer"
            case cancellationEmails = "cancellation_emails"
            case cardApplicationImage = "card_application_image"
            case cardPresentEnabled = "card_present_enabled"
            case cardSurcharge = "card_surcharge"
            case cardsAutoTopUp = "cards_auto_top_up"
            case cardsNotifications = "cards_notifications"
            case coversSubaccountNegativeBalances = "covers_subaccount_negative_balances"
            case customerTracking = "customer_tracking"
            case disputeAlertAutoRefundThresholdUsd = "dispute_alert_auto_refund_threshold_usd"
            case disputeFighterEnabled = "dispute_fighter_enabled"
            case disputeInsurance = "dispute_insurance"
            case economicIntelligenceAutoRenew = "economic_intelligence_auto_renew"
            case economicIntelligenceDurationKey = "economic_intelligence_duration_key"
            case failedPaymentEmails = "failed_payment_emails"
            case feedbackOptions = "feedback_options"
            case handwrittenCardsPaymentMethod = "handwritten_cards_payment_method"
            case invoiceReminderEmails = "invoice_reminder_emails"
            case merchantOfRecord = "merchant_of_record"
            case offSessionPaymentRules = "off_session_payment_rules"
            case posReceipt = "pos_receipt"
            case preferredSettlementCurrency = "preferred_settlement_currency"
            case renewalReminderEmails = "renewal_reminder_emails"
            case reviewRequestEmails = "review_request_emails"
            case subaccountNotifications = "subaccount_notifications"
            case subaccountTeamViewOnly = "subaccount_team_view_only"
            case subscriptionFailureBehavior = "subscription_failure_behavior"
        }
    }
}
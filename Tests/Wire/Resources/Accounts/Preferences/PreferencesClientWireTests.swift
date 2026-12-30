import Foundation
import Testing
import WhopSDK

@Suite("PreferencesClient Wire Tests") struct PreferencesClientWireTests {
    @Test func retrieve1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "ads_agreement": {
                    "accepted_at": "2026-01-01T12:00:00.000Z",
                    "agreement_version": "2026-01-01",
                    "printed_name": "Marcus Webb",
                    "status": "not_required"
                  },
                  "ads_certifications": [
                    {
                      "business_name": "business_name",
                      "business_type": "online_pharmacy",
                      "certification_type": "prescription_drug_ads",
                      "countries": [
                        "countries"
                      ],
                      "denial_reason": "denial_reason",
                      "request_id": "request_id",
                      "status": "not_started",
                      "url": "url"
                    }
                  ],
                  "ads_payment_methods": {
                    "backup": {
                      "card_brand": "visa",
                      "exp_month": 10,
                      "exp_year": 2031,
                      "icon_url": "https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx",
                      "id": "ldgr_xxxxxxxxxxxxxx",
                      "last4": "4242",
                      "title": "Shine Time Auto Detailing",
                      "type": "platform_balance"
                    },
                    "primary": {
                      "card_brand": "visa",
                      "exp_month": 10,
                      "exp_year": 2031,
                      "icon_url": "https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx",
                      "id": "ldgr_xxxxxxxxxxxxxx",
                      "last4": "4242",
                      "title": "Shine Time Auto Detailing",
                      "type": "platform_balance"
                    }
                  },
                  "ads_reporting_currency": "usd",
                  "ads_scheduling_timezone": "America/New_York",
                  "ads_triple_whale_integration": {
                    "masked_api_key": "tw_live_********",
                    "shop_domain": "shinetime.myshopify.com",
                    "status": "connected"
                  },
                  "affiliate_program": {
                    "application_questions": [
                      {
                        "field_type": "text",
                        "id": "field_xxxxxxxxxxxxxx",
                        "name": "Where do you post?",
                        "order": 0,
                        "placeholder": null,
                        "required": true
                      }
                    ],
                    "application_required": true,
                    "featured_product_id": "prod_xxxxxxxxxxxxxx",
                    "instructions": "Share your link on your socials."
                  },
                  "allow_disabled_card_brands_on_rebills": false,
                  "apple_iap_fee_payer": "buyer",
                  "cancellation_emails": true,
                  "card_application_image_account_id": "card_application_image_account_id",
                  "card_application_image_url": "card_application_image_url",
                  "card_present_enabled": false,
                  "card_surcharge": {
                    "enabled": true,
                    "maximum_percentage": 2,
                    "percentage": 2
                  },
                  "cards_auto_top_up": false,
                  "cards_notifications": true,
                  "covers_subaccount_negative_balances": true,
                  "customer_tracking": {
                    "accent_color": "accent_color",
                    "enabled": true,
                    "show_business_name": true,
                    "show_logo": true,
                    "support_email": "support_email",
                    "support_url": "support_url"
                  },
                  "dispute_alert_auto_refund_locked": false,
                  "dispute_alert_auto_refund_minimum_usd": 500,
                  "dispute_alert_auto_refund_threshold_usd": 500,
                  "dispute_fighter_enabled": false,
                  "dispute_insurance": {
                    "enrolled": true,
                    "status": "calibrating"
                  },
                  "economic_intelligence": false,
                  "economic_intelligence_auto_renew": false,
                  "economic_intelligence_ends_at": "economic_intelligence_ends_at",
                  "economic_intelligence_fee_percentage": 1.1,
                  "economic_intelligence_first_renewal_at": "economic_intelligence_first_renewal_at",
                  "economic_intelligence_offers": [
                    {
                      "auto_renew": true,
                      "duration": 3,
                      "duration_unit": "hours",
                      "fee_percentage": 3,
                      "key": "3_days",
                      "recommended": true
                    }
                  ],
                  "economic_intelligence_previous_period": {
                    "ended_at": "2026-01-01T12:00:00.000Z",
                    "fee_percentage": 3
                  },
                  "failed_payment_emails": true,
                  "feedback_options": [
                    {
                      "category": "too_expensive",
                      "id": "fo_xxxxxxxxxxxxxx",
                      "label": "I don't get my car detailed often enough"
                    }
                  ],
                  "handwritten_cards_payment_method": {
                    "card_brand": "visa",
                    "exp_month": 10,
                    "exp_year": 2031,
                    "icon_url": "https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx",
                    "id": "ldgr_xxxxxxxxxxxxxx",
                    "last4": "4242",
                    "title": "Shine Time Auto Detailing",
                    "type": "platform_balance"
                  },
                  "invoice_reminder_emails": true,
                  "merchant_of_record": "whop",
                  "off_session_payment_rules": false,
                  "pos_receipt": {
                    "footer_message": "",
                    "header_message": "",
                    "logo": {
                      "file_id": "file_id",
                      "file_url": "file_url",
                      "size": "small",
                      "style": "shaded"
                    },
                    "paper_width": "mm58",
                    "print_after_sales": false,
                    "qr_codes": [
                      {
                        "label": "label",
                        "type": "reviews",
                        "value": "value"
                      }
                    ],
                    "return_policy": "",
                    "show_address": false
                  },
                  "preferred_settlement_currency": "usd",
                  "preferred_settlement_currency_changeable_at": "preferred_settlement_currency_changeable_at",
                  "renewal_reminder_emails": true,
                  "review_request_emails": true,
                  "subaccount_notifications": true,
                  "subaccount_team_view_only": true,
                  "subscription_failure_behavior": "cancel"
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = RetrievePreferencesResponse(
            adsAgreement: RetrievePreferencesResponseAdsAgreement(
                acceptedAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
                agreementVersion: Nullable<String>.value("2026-01-01"),
                printedName: Nullable<String>.value("Marcus Webb"),
                status: RetrievePreferencesResponseAdsAgreementStatus.notRequired
            ),
            adsCertifications: [
                RetrievePreferencesResponseAdsCertificationsItem(
                    businessName: Nullable<String>.value("business_name"),
                    businessType: Nullable<RetrievePreferencesResponseAdsCertificationsItemBusinessType>.value(RetrievePreferencesResponseAdsCertificationsItemBusinessType.onlinePharmacy),
                    certificationType: RetrievePreferencesResponseAdsCertificationsItemCertificationType.prescriptionDrugAds,
                    countries: [
                        "countries"
                    ],
                    denialReason: Nullable<String>.value("denial_reason"),
                    requestId: Nullable<String>.value("request_id"),
                    status: RetrievePreferencesResponseAdsCertificationsItemStatus.notStarted,
                    url: Nullable<String>.value("url")
                )
            ],
            adsPaymentMethods: Nullable<RetrievePreferencesResponseAdsPaymentMethods>.value(RetrievePreferencesResponseAdsPaymentMethods(
                backup: Nullable<RetrievePreferencesResponseAdsPaymentMethodsBackup>.value(RetrievePreferencesResponseAdsPaymentMethodsBackup(
                    cardBrand: Optional(Nullable<String>.value("visa")),
                    expMonth: Optional(Nullable<Int>.value(10)),
                    expYear: Optional(Nullable<Int>.value(2031)),
                    iconUrl: Optional(Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx")),
                    id: "ldgr_xxxxxxxxxxxxxx",
                    last4: Optional(Nullable<String>.value("4242")),
                    title: Optional(Nullable<String>.value("Shine Time Auto Detailing")),
                    type: RetrievePreferencesResponseAdsPaymentMethodsBackupType.platformBalance
                )),
                primary: Nullable<RetrievePreferencesResponseAdsPaymentMethodsPrimary>.value(RetrievePreferencesResponseAdsPaymentMethodsPrimary(
                    cardBrand: Optional(Nullable<String>.value("visa")),
                    expMonth: Optional(Nullable<Int>.value(10)),
                    expYear: Optional(Nullable<Int>.value(2031)),
                    iconUrl: Optional(Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx")),
                    id: "ldgr_xxxxxxxxxxxxxx",
                    last4: Optional(Nullable<String>.value("4242")),
                    title: Optional(Nullable<String>.value("Shine Time Auto Detailing")),
                    type: RetrievePreferencesResponseAdsPaymentMethodsPrimaryType.platformBalance
                ))
            )),
            adsReportingCurrency: "usd",
            adsSchedulingTimezone: "America/New_York",
            adsTripleWhaleIntegration: RetrievePreferencesResponseAdsTripleWhaleIntegration(
                maskedApiKey: Nullable<String>.value("tw_live_********"),
                shopDomain: Nullable<String>.value("shinetime.myshopify.com"),
                status: RetrievePreferencesResponseAdsTripleWhaleIntegrationStatus.connected
            ),
            affiliateProgram: AccountAffiliateProgram(
                applicationQuestions: [
                    AccountAffiliateProgramQuestion(
                        fieldType: AccountAffiliateProgramQuestionFieldType.text,
                        id: "field_xxxxxxxxxxxxxx",
                        name: "Where do you post?",
                        order: 0,
                        placeholder: .null,
                        required: true
                    )
                ],
                applicationRequired: true,
                featuredProductId: Nullable<String>.value("prod_xxxxxxxxxxxxxx"),
                instructions: Nullable<String>.value("Share your link on your socials.")
            ),
            allowDisabledCardBrandsOnRebills: false,
            appleIapFeePayer: RetrievePreferencesResponseAppleIapFeePayer.buyer,
            cancellationEmails: true,
            cardApplicationImageAccountId: Nullable<String>.value("card_application_image_account_id"),
            cardApplicationImageUrl: Nullable<String>.value("card_application_image_url"),
            cardPresentEnabled: false,
            cardSurcharge: CardSurchargePreferences(
                enabled: true,
                maximumPercentage: Nullable<Double>.value(2),
                percentage: Nullable<Double>.value(2)
            ),
            cardsAutoTopUp: false,
            cardsNotifications: true,
            coversSubaccountNegativeBalances: Nullable<Bool>.value(true),
            customerTracking: Nullable<CustomerTrackingPreferences>.value(CustomerTrackingPreferences(
                accentColor: "accent_color",
                enabled: true,
                showBusinessName: true,
                showLogo: true,
                supportEmail: Nullable<String>.value("support_email"),
                supportUrl: Nullable<String>.value("support_url")
            )),
            disputeAlertAutoRefundLocked: false,
            disputeAlertAutoRefundMinimumUsd: 500,
            disputeAlertAutoRefundThresholdUsd: 500,
            disputeFighterEnabled: false,
            disputeInsurance: Nullable<AccountDisputeInsurance>.value(AccountDisputeInsurance(
                enrolled: true,
                status: Nullable<AccountDisputeInsuranceStatus>.value(AccountDisputeInsuranceStatus.calibrating)
            )),
            economicIntelligence: false,
            economicIntelligenceAutoRenew: false,
            economicIntelligenceEndsAt: Nullable<String>.value("economic_intelligence_ends_at"),
            economicIntelligenceFeePercentage: Nullable<Double>.value(1.1),
            economicIntelligenceFirstRenewalAt: Nullable<String>.value("economic_intelligence_first_renewal_at"),
            economicIntelligenceOffers: [
                RetrievePreferencesResponseEconomicIntelligenceOffersItem(
                    autoRenew: true,
                    duration: 3,
                    durationUnit: RetrievePreferencesResponseEconomicIntelligenceOffersItemDurationUnit.hours,
                    feePercentage: 3,
                    key: RetrievePreferencesResponseEconomicIntelligenceOffersItemKey.threeDays,
                    recommended: true
                )
            ],
            economicIntelligencePreviousPeriod: Nullable<RetrievePreferencesResponseEconomicIntelligencePreviousPeriod>.value(RetrievePreferencesResponseEconomicIntelligencePreviousPeriod(
                endedAt: "2026-01-01T12:00:00.000Z",
                feePercentage: 3
            )),
            failedPaymentEmails: true,
            feedbackOptions: [
                RetrievePreferencesResponseFeedbackOptionsItem(
                    category: RetrievePreferencesResponseFeedbackOptionsItemCategory.tooExpensive,
                    id: "fo_xxxxxxxxxxxxxx",
                    label: "I don't get my car detailed often enough"
                )
            ],
            handwrittenCardsPaymentMethod: Nullable<RetrievePreferencesResponseHandwrittenCardsPaymentMethod>.value(RetrievePreferencesResponseHandwrittenCardsPaymentMethod(
                cardBrand: Optional(Nullable<String>.value("visa")),
                expMonth: Optional(Nullable<Int>.value(10)),
                expYear: Optional(Nullable<Int>.value(2031)),
                iconUrl: Optional(Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx")),
                id: "ldgr_xxxxxxxxxxxxxx",
                last4: Optional(Nullable<String>.value("4242")),
                title: Optional(Nullable<String>.value("Shine Time Auto Detailing")),
                type: RetrievePreferencesResponseHandwrittenCardsPaymentMethodType.platformBalance
            )),
            invoiceReminderEmails: true,
            merchantOfRecord: Nullable<RetrievePreferencesResponseMerchantOfRecord>.value(RetrievePreferencesResponseMerchantOfRecord.whop),
            offSessionPaymentRules: false,
            posReceipt: PosReceiptPreferences(
                footerMessage: "",
                headerMessage: "",
                logo: Nullable<PosReceiptLogo>.value(PosReceiptLogo(
                    fileId: Nullable<String>.value("file_id"),
                    fileUrl: Nullable<String>.value("file_url"),
                    size: PosReceiptLogoSize.small,
                    style: PosReceiptLogoStyle.shaded
                )),
                paperWidth: Nullable<PosReceiptPreferencesPaperWidth>.value(PosReceiptPreferencesPaperWidth.mm58),
                printAfterSales: false,
                qrCodes: [
                    PosReceiptQrCode(
                        label: "label",
                        type: PosReceiptQrCodeType.reviews,
                        value: "value"
                    )
                ],
                returnPolicy: "",
                showAddress: false
            ),
            preferredSettlementCurrency: Nullable<RetrievePreferencesResponsePreferredSettlementCurrency>.value(RetrievePreferencesResponsePreferredSettlementCurrency.usd),
            preferredSettlementCurrencyChangeableAt: Nullable<String>.value("preferred_settlement_currency_changeable_at"),
            renewalReminderEmails: true,
            reviewRequestEmails: true,
            subaccountNotifications: Nullable<Bool>.value(true),
            subaccountTeamViewOnly: Nullable<Bool>.value(true),
            subscriptionFailureBehavior: RetrievePreferencesResponseSubscriptionFailureBehavior.cancel
        )
        let response = try await client.accounts.preferences.retrieve(
            accountId: "account_id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func retrieve2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "ads_agreement": {
                    "accepted_at": "accepted_at",
                    "agreement_version": "agreement_version",
                    "printed_name": "printed_name",
                    "status": "not_required"
                  },
                  "ads_certifications": [
                    {
                      "business_name": "business_name",
                      "business_type": "online_pharmacy",
                      "certification_type": "prescription_drug_ads",
                      "countries": [
                        "countries",
                        "countries"
                      ],
                      "denial_reason": "denial_reason",
                      "request_id": "request_id",
                      "status": "not_started",
                      "url": "url"
                    },
                    {
                      "business_name": "business_name",
                      "business_type": "online_pharmacy",
                      "certification_type": "prescription_drug_ads",
                      "countries": [
                        "countries",
                        "countries"
                      ],
                      "denial_reason": "denial_reason",
                      "request_id": "request_id",
                      "status": "not_started",
                      "url": "url"
                    }
                  ],
                  "ads_payment_methods": {
                    "backup": {
                      "card_brand": "card_brand",
                      "exp_month": 1,
                      "exp_year": 1,
                      "icon_url": "icon_url",
                      "id": "id",
                      "last4": "last4",
                      "title": "title",
                      "type": "platform_balance"
                    },
                    "primary": {
                      "card_brand": "card_brand",
                      "exp_month": 1,
                      "exp_year": 1,
                      "icon_url": "icon_url",
                      "id": "id",
                      "last4": "last4",
                      "title": "title",
                      "type": "platform_balance"
                    }
                  },
                  "ads_reporting_currency": "ads_reporting_currency",
                  "ads_scheduling_timezone": "ads_scheduling_timezone",
                  "ads_triple_whale_integration": {
                    "masked_api_key": "masked_api_key",
                    "shop_domain": "shop_domain",
                    "status": "connected"
                  },
                  "affiliate_program": {
                    "application_questions": [
                      {
                        "field_type": "text",
                        "id": "id",
                        "name": "name",
                        "order": 1.1,
                        "placeholder": "placeholder",
                        "required": true
                      },
                      {
                        "field_type": "text",
                        "id": "id",
                        "name": "name",
                        "order": 1.1,
                        "placeholder": "placeholder",
                        "required": true
                      }
                    ],
                    "application_required": true,
                    "featured_product_id": "featured_product_id",
                    "instructions": "instructions"
                  },
                  "allow_disabled_card_brands_on_rebills": true,
                  "apple_iap_fee_payer": "buyer",
                  "cancellation_emails": true,
                  "card_application_image_account_id": "card_application_image_account_id",
                  "card_application_image_url": "card_application_image_url",
                  "card_present_enabled": true,
                  "card_surcharge": {
                    "enabled": true,
                    "maximum_percentage": 1.1,
                    "percentage": 1.1
                  },
                  "cards_auto_top_up": true,
                  "cards_notifications": true,
                  "covers_subaccount_negative_balances": true,
                  "customer_tracking": {
                    "accent_color": "accent_color",
                    "enabled": true,
                    "show_business_name": true,
                    "show_logo": true,
                    "support_email": "support_email",
                    "support_url": "support_url"
                  },
                  "dispute_alert_auto_refund_locked": true,
                  "dispute_alert_auto_refund_minimum_usd": 1,
                  "dispute_alert_auto_refund_threshold_usd": 1,
                  "dispute_fighter_enabled": true,
                  "dispute_insurance": {
                    "enrolled": true,
                    "status": "calibrating"
                  },
                  "economic_intelligence": true,
                  "economic_intelligence_auto_renew": true,
                  "economic_intelligence_ends_at": "economic_intelligence_ends_at",
                  "economic_intelligence_fee_percentage": 1.1,
                  "economic_intelligence_first_renewal_at": "economic_intelligence_first_renewal_at",
                  "economic_intelligence_offers": [
                    {
                      "auto_renew": true,
                      "duration": 1,
                      "duration_unit": "hours",
                      "fee_percentage": 1.1,
                      "key": "3_days",
                      "recommended": true
                    },
                    {
                      "auto_renew": true,
                      "duration": 1,
                      "duration_unit": "hours",
                      "fee_percentage": 1.1,
                      "key": "3_days",
                      "recommended": true
                    }
                  ],
                  "economic_intelligence_previous_period": {
                    "ended_at": "ended_at",
                    "fee_percentage": 1.1
                  },
                  "failed_payment_emails": true,
                  "feedback_options": [
                    {
                      "category": "too_expensive",
                      "id": "id",
                      "label": "label"
                    },
                    {
                      "category": "too_expensive",
                      "id": "id",
                      "label": "label"
                    }
                  ],
                  "handwritten_cards_payment_method": {
                    "card_brand": "card_brand",
                    "exp_month": 1,
                    "exp_year": 1,
                    "icon_url": "icon_url",
                    "id": "id",
                    "last4": "last4",
                    "title": "title",
                    "type": "platform_balance"
                  },
                  "invoice_reminder_emails": true,
                  "merchant_of_record": "whop",
                  "off_session_payment_rules": true,
                  "pos_receipt": {
                    "footer_message": "footer_message",
                    "header_message": "header_message",
                    "logo": {
                      "file_id": "file_id",
                      "file_url": "file_url",
                      "size": "small",
                      "style": "shaded"
                    },
                    "paper_width": "mm58",
                    "print_after_sales": true,
                    "qr_codes": [
                      {
                        "label": "label",
                        "type": "reviews",
                        "value": "value"
                      },
                      {
                        "label": "label",
                        "type": "reviews",
                        "value": "value"
                      }
                    ],
                    "return_policy": "return_policy",
                    "show_address": true
                  },
                  "preferred_settlement_currency": "usd",
                  "preferred_settlement_currency_changeable_at": "preferred_settlement_currency_changeable_at",
                  "renewal_reminder_emails": true,
                  "review_request_emails": true,
                  "subaccount_notifications": true,
                  "subaccount_team_view_only": true,
                  "subscription_failure_behavior": "cancel"
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = RetrievePreferencesResponse(
            adsAgreement: RetrievePreferencesResponseAdsAgreement(
                acceptedAt: Nullable<String>.value("accepted_at"),
                agreementVersion: Nullable<String>.value("agreement_version"),
                printedName: Nullable<String>.value("printed_name"),
                status: RetrievePreferencesResponseAdsAgreementStatus.notRequired
            ),
            adsCertifications: [
                RetrievePreferencesResponseAdsCertificationsItem(
                    businessName: Nullable<String>.value("business_name"),
                    businessType: Nullable<RetrievePreferencesResponseAdsCertificationsItemBusinessType>.value(RetrievePreferencesResponseAdsCertificationsItemBusinessType.onlinePharmacy),
                    certificationType: RetrievePreferencesResponseAdsCertificationsItemCertificationType.prescriptionDrugAds,
                    countries: [
                        "countries",
                        "countries"
                    ],
                    denialReason: Nullable<String>.value("denial_reason"),
                    requestId: Nullable<String>.value("request_id"),
                    status: RetrievePreferencesResponseAdsCertificationsItemStatus.notStarted,
                    url: Nullable<String>.value("url")
                ),
                RetrievePreferencesResponseAdsCertificationsItem(
                    businessName: Nullable<String>.value("business_name"),
                    businessType: Nullable<RetrievePreferencesResponseAdsCertificationsItemBusinessType>.value(RetrievePreferencesResponseAdsCertificationsItemBusinessType.onlinePharmacy),
                    certificationType: RetrievePreferencesResponseAdsCertificationsItemCertificationType.prescriptionDrugAds,
                    countries: [
                        "countries",
                        "countries"
                    ],
                    denialReason: Nullable<String>.value("denial_reason"),
                    requestId: Nullable<String>.value("request_id"),
                    status: RetrievePreferencesResponseAdsCertificationsItemStatus.notStarted,
                    url: Nullable<String>.value("url")
                )
            ],
            adsPaymentMethods: Nullable<RetrievePreferencesResponseAdsPaymentMethods>.value(RetrievePreferencesResponseAdsPaymentMethods(
                backup: Nullable<RetrievePreferencesResponseAdsPaymentMethodsBackup>.value(RetrievePreferencesResponseAdsPaymentMethodsBackup(
                    cardBrand: Optional(Nullable<String>.value("card_brand")),
                    expMonth: Optional(Nullable<Int>.value(1)),
                    expYear: Optional(Nullable<Int>.value(1)),
                    iconUrl: Optional(Nullable<String>.value("icon_url")),
                    id: "id",
                    last4: Optional(Nullable<String>.value("last4")),
                    title: Optional(Nullable<String>.value("title")),
                    type: RetrievePreferencesResponseAdsPaymentMethodsBackupType.platformBalance
                )),
                primary: Nullable<RetrievePreferencesResponseAdsPaymentMethodsPrimary>.value(RetrievePreferencesResponseAdsPaymentMethodsPrimary(
                    cardBrand: Optional(Nullable<String>.value("card_brand")),
                    expMonth: Optional(Nullable<Int>.value(1)),
                    expYear: Optional(Nullable<Int>.value(1)),
                    iconUrl: Optional(Nullable<String>.value("icon_url")),
                    id: "id",
                    last4: Optional(Nullable<String>.value("last4")),
                    title: Optional(Nullable<String>.value("title")),
                    type: RetrievePreferencesResponseAdsPaymentMethodsPrimaryType.platformBalance
                ))
            )),
            adsReportingCurrency: "ads_reporting_currency",
            adsSchedulingTimezone: "ads_scheduling_timezone",
            adsTripleWhaleIntegration: RetrievePreferencesResponseAdsTripleWhaleIntegration(
                maskedApiKey: Nullable<String>.value("masked_api_key"),
                shopDomain: Nullable<String>.value("shop_domain"),
                status: RetrievePreferencesResponseAdsTripleWhaleIntegrationStatus.connected
            ),
            affiliateProgram: AccountAffiliateProgram(
                applicationQuestions: [
                    AccountAffiliateProgramQuestion(
                        fieldType: AccountAffiliateProgramQuestionFieldType.text,
                        id: "id",
                        name: "name",
                        order: 1.1,
                        placeholder: Nullable<String>.value("placeholder"),
                        required: true
                    ),
                    AccountAffiliateProgramQuestion(
                        fieldType: AccountAffiliateProgramQuestionFieldType.text,
                        id: "id",
                        name: "name",
                        order: 1.1,
                        placeholder: Nullable<String>.value("placeholder"),
                        required: true
                    )
                ],
                applicationRequired: true,
                featuredProductId: Nullable<String>.value("featured_product_id"),
                instructions: Nullable<String>.value("instructions")
            ),
            allowDisabledCardBrandsOnRebills: true,
            appleIapFeePayer: RetrievePreferencesResponseAppleIapFeePayer.buyer,
            cancellationEmails: true,
            cardApplicationImageAccountId: Nullable<String>.value("card_application_image_account_id"),
            cardApplicationImageUrl: Nullable<String>.value("card_application_image_url"),
            cardPresentEnabled: true,
            cardSurcharge: CardSurchargePreferences(
                enabled: true,
                maximumPercentage: Nullable<Double>.value(1.1),
                percentage: Nullable<Double>.value(1.1)
            ),
            cardsAutoTopUp: true,
            cardsNotifications: true,
            coversSubaccountNegativeBalances: Nullable<Bool>.value(true),
            customerTracking: Nullable<CustomerTrackingPreferences>.value(CustomerTrackingPreferences(
                accentColor: "accent_color",
                enabled: true,
                showBusinessName: true,
                showLogo: true,
                supportEmail: Nullable<String>.value("support_email"),
                supportUrl: Nullable<String>.value("support_url")
            )),
            disputeAlertAutoRefundLocked: true,
            disputeAlertAutoRefundMinimumUsd: 1,
            disputeAlertAutoRefundThresholdUsd: 1,
            disputeFighterEnabled: true,
            disputeInsurance: Nullable<AccountDisputeInsurance>.value(AccountDisputeInsurance(
                enrolled: true,
                status: Nullable<AccountDisputeInsuranceStatus>.value(AccountDisputeInsuranceStatus.calibrating)
            )),
            economicIntelligence: true,
            economicIntelligenceAutoRenew: true,
            economicIntelligenceEndsAt: Nullable<String>.value("economic_intelligence_ends_at"),
            economicIntelligenceFeePercentage: Nullable<Double>.value(1.1),
            economicIntelligenceFirstRenewalAt: Nullable<String>.value("economic_intelligence_first_renewal_at"),
            economicIntelligenceOffers: [
                RetrievePreferencesResponseEconomicIntelligenceOffersItem(
                    autoRenew: true,
                    duration: 1,
                    durationUnit: RetrievePreferencesResponseEconomicIntelligenceOffersItemDurationUnit.hours,
                    feePercentage: 1.1,
                    key: RetrievePreferencesResponseEconomicIntelligenceOffersItemKey.threeDays,
                    recommended: true
                ),
                RetrievePreferencesResponseEconomicIntelligenceOffersItem(
                    autoRenew: true,
                    duration: 1,
                    durationUnit: RetrievePreferencesResponseEconomicIntelligenceOffersItemDurationUnit.hours,
                    feePercentage: 1.1,
                    key: RetrievePreferencesResponseEconomicIntelligenceOffersItemKey.threeDays,
                    recommended: true
                )
            ],
            economicIntelligencePreviousPeriod: Nullable<RetrievePreferencesResponseEconomicIntelligencePreviousPeriod>.value(RetrievePreferencesResponseEconomicIntelligencePreviousPeriod(
                endedAt: "ended_at",
                feePercentage: 1.1
            )),
            failedPaymentEmails: true,
            feedbackOptions: [
                RetrievePreferencesResponseFeedbackOptionsItem(
                    category: RetrievePreferencesResponseFeedbackOptionsItemCategory.tooExpensive,
                    id: "id",
                    label: "label"
                ),
                RetrievePreferencesResponseFeedbackOptionsItem(
                    category: RetrievePreferencesResponseFeedbackOptionsItemCategory.tooExpensive,
                    id: "id",
                    label: "label"
                )
            ],
            handwrittenCardsPaymentMethod: Nullable<RetrievePreferencesResponseHandwrittenCardsPaymentMethod>.value(RetrievePreferencesResponseHandwrittenCardsPaymentMethod(
                cardBrand: Optional(Nullable<String>.value("card_brand")),
                expMonth: Optional(Nullable<Int>.value(1)),
                expYear: Optional(Nullable<Int>.value(1)),
                iconUrl: Optional(Nullable<String>.value("icon_url")),
                id: "id",
                last4: Optional(Nullable<String>.value("last4")),
                title: Optional(Nullable<String>.value("title")),
                type: RetrievePreferencesResponseHandwrittenCardsPaymentMethodType.platformBalance
            )),
            invoiceReminderEmails: true,
            merchantOfRecord: Nullable<RetrievePreferencesResponseMerchantOfRecord>.value(RetrievePreferencesResponseMerchantOfRecord.whop),
            offSessionPaymentRules: true,
            posReceipt: PosReceiptPreferences(
                footerMessage: "footer_message",
                headerMessage: "header_message",
                logo: Nullable<PosReceiptLogo>.value(PosReceiptLogo(
                    fileId: Nullable<String>.value("file_id"),
                    fileUrl: Nullable<String>.value("file_url"),
                    size: PosReceiptLogoSize.small,
                    style: PosReceiptLogoStyle.shaded
                )),
                paperWidth: Nullable<PosReceiptPreferencesPaperWidth>.value(PosReceiptPreferencesPaperWidth.mm58),
                printAfterSales: true,
                qrCodes: [
                    PosReceiptQrCode(
                        label: "label",
                        type: PosReceiptQrCodeType.reviews,
                        value: "value"
                    ),
                    PosReceiptQrCode(
                        label: "label",
                        type: PosReceiptQrCodeType.reviews,
                        value: "value"
                    )
                ],
                returnPolicy: "return_policy",
                showAddress: true
            ),
            preferredSettlementCurrency: Nullable<RetrievePreferencesResponsePreferredSettlementCurrency>.value(RetrievePreferencesResponsePreferredSettlementCurrency.usd),
            preferredSettlementCurrencyChangeableAt: Nullable<String>.value("preferred_settlement_currency_changeable_at"),
            renewalReminderEmails: true,
            reviewRequestEmails: true,
            subaccountNotifications: Nullable<Bool>.value(true),
            subaccountTeamViewOnly: Nullable<Bool>.value(true),
            subscriptionFailureBehavior: RetrievePreferencesResponseSubscriptionFailureBehavior.cancel
        )
        let response = try await client.accounts.preferences.retrieve(
            accountId: "account_id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func update1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "ads_agreement": {
                    "accepted_at": "2026-01-01T12:00:00.000Z",
                    "agreement_version": "2026-01-01",
                    "printed_name": "Marcus Webb",
                    "status": "not_required"
                  },
                  "ads_certifications": [
                    {
                      "business_name": "business_name",
                      "business_type": "online_pharmacy",
                      "certification_type": "prescription_drug_ads",
                      "countries": [
                        "countries"
                      ],
                      "denial_reason": "denial_reason",
                      "request_id": "inrq_xxxxxxxxxxxxxx",
                      "status": "not_started",
                      "url": "url"
                    }
                  ],
                  "ads_payment_methods": {
                    "backup": {
                      "card_brand": "visa",
                      "exp_month": 10,
                      "exp_year": 2031,
                      "icon_url": "https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx",
                      "id": "ldgr_xxxxxxxxxxxxxx",
                      "last4": "4242",
                      "title": "Shine Time Auto Detailing",
                      "type": "platform_balance"
                    },
                    "primary": {
                      "card_brand": "visa",
                      "exp_month": 10,
                      "exp_year": 2031,
                      "icon_url": "https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx",
                      "id": "ldgr_xxxxxxxxxxxxxx",
                      "last4": "4242",
                      "title": "Shine Time Auto Detailing",
                      "type": "platform_balance"
                    }
                  },
                  "ads_reporting_currency": "usd",
                  "ads_scheduling_timezone": "America/New_York",
                  "ads_triple_whale_integration": {
                    "masked_api_key": "tw_live_********",
                    "shop_domain": "shinetime.myshopify.com",
                    "status": "connected"
                  },
                  "affiliate_program": {
                    "application_questions": [
                      {
                        "field_type": "text",
                        "id": "field_xxxxxxxxxxxxxx",
                        "name": "Where do you post?",
                        "order": 0,
                        "placeholder": null,
                        "required": true
                      }
                    ],
                    "application_required": true,
                    "featured_product_id": "prod_xxxxxxxxxxxxxx",
                    "instructions": "Share your link on your socials."
                  },
                  "allow_disabled_card_brands_on_rebills": false,
                  "apple_iap_fee_payer": "buyer",
                  "cancellation_emails": true,
                  "card_application_image_account_id": "card_application_image_account_id",
                  "card_application_image_url": "card_application_image_url",
                  "card_present_enabled": false,
                  "card_surcharge": {
                    "enabled": true,
                    "maximum_percentage": 2,
                    "percentage": 2
                  },
                  "cards_auto_top_up": false,
                  "cards_notifications": true,
                  "covers_subaccount_negative_balances": false,
                  "customer_tracking": {
                    "accent_color": "accent_color",
                    "enabled": true,
                    "show_business_name": true,
                    "show_logo": true,
                    "support_email": "support_email",
                    "support_url": "support_url"
                  },
                  "dispute_alert_auto_refund_locked": false,
                  "dispute_alert_auto_refund_minimum_usd": 500,
                  "dispute_alert_auto_refund_threshold_usd": 500,
                  "dispute_fighter_enabled": false,
                  "dispute_insurance": {
                    "enrolled": true,
                    "status": "calibrating"
                  },
                  "economic_intelligence": false,
                  "economic_intelligence_auto_renew": false,
                  "economic_intelligence_ends_at": "2026-01-01T12:00:00.000Z",
                  "economic_intelligence_fee_percentage": 1.5,
                  "economic_intelligence_first_renewal_at": "economic_intelligence_first_renewal_at",
                  "economic_intelligence_offers": [
                    {
                      "auto_renew": true,
                      "duration": 3,
                      "duration_unit": "hours",
                      "fee_percentage": 3,
                      "key": "3_days",
                      "recommended": true
                    }
                  ],
                  "economic_intelligence_previous_period": {
                    "ended_at": "ended_at",
                    "fee_percentage": 1.1
                  },
                  "failed_payment_emails": true,
                  "feedback_options": [
                    {
                      "category": "too_expensive",
                      "id": "fo_xxxxxxxxxxxxxx",
                      "label": "The detail missed spots"
                    }
                  ],
                  "handwritten_cards_payment_method": {
                    "card_brand": "visa",
                    "exp_month": 10,
                    "exp_year": 2031,
                    "icon_url": "https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx",
                    "id": "ldgr_xxxxxxxxxxxxxx",
                    "last4": "4242",
                    "title": "Shine Time Auto Detailing",
                    "type": "platform_balance"
                  },
                  "invoice_reminder_emails": true,
                  "merchant_of_record": "whop",
                  "off_session_payment_rules": false,
                  "pos_receipt": {
                    "footer_message": "",
                    "header_message": "",
                    "logo": {
                      "file_id": "file_id",
                      "file_url": "file_url",
                      "size": "small",
                      "style": "shaded"
                    },
                    "paper_width": "mm58",
                    "print_after_sales": false,
                    "qr_codes": [
                      {
                        "label": "label",
                        "type": "reviews",
                        "value": "value"
                      }
                    ],
                    "return_policy": "",
                    "show_address": false
                  },
                  "preferred_settlement_currency": "usd",
                  "preferred_settlement_currency_changeable_at": "2026-01-01T12:00:00.000Z",
                  "renewal_reminder_emails": true,
                  "review_request_emails": true,
                  "subaccount_notifications": true,
                  "subaccount_team_view_only": false,
                  "subscription_failure_behavior": "cancel"
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = UpdatePreferencesResponse(
            adsAgreement: UpdatePreferencesResponseAdsAgreement(
                acceptedAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
                agreementVersion: Nullable<String>.value("2026-01-01"),
                printedName: Nullable<String>.value("Marcus Webb"),
                status: UpdatePreferencesResponseAdsAgreementStatus.notRequired
            ),
            adsCertifications: [
                UpdatePreferencesResponseAdsCertificationsItem(
                    businessName: Nullable<String>.value("business_name"),
                    businessType: Nullable<UpdatePreferencesResponseAdsCertificationsItemBusinessType>.value(UpdatePreferencesResponseAdsCertificationsItemBusinessType.onlinePharmacy),
                    certificationType: UpdatePreferencesResponseAdsCertificationsItemCertificationType.prescriptionDrugAds,
                    countries: [
                        "countries"
                    ],
                    denialReason: Nullable<String>.value("denial_reason"),
                    requestId: Nullable<String>.value("inrq_xxxxxxxxxxxxxx"),
                    status: UpdatePreferencesResponseAdsCertificationsItemStatus.notStarted,
                    url: Nullable<String>.value("url")
                )
            ],
            adsPaymentMethods: Nullable<UpdatePreferencesResponseAdsPaymentMethods>.value(UpdatePreferencesResponseAdsPaymentMethods(
                backup: Nullable<UpdatePreferencesResponseAdsPaymentMethodsBackup>.value(UpdatePreferencesResponseAdsPaymentMethodsBackup(
                    cardBrand: Optional(Nullable<String>.value("visa")),
                    expMonth: Optional(Nullable<Int>.value(10)),
                    expYear: Optional(Nullable<Int>.value(2031)),
                    iconUrl: Optional(Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx")),
                    id: "ldgr_xxxxxxxxxxxxxx",
                    last4: Optional(Nullable<String>.value("4242")),
                    title: Optional(Nullable<String>.value("Shine Time Auto Detailing")),
                    type: UpdatePreferencesResponseAdsPaymentMethodsBackupType.platformBalance
                )),
                primary: Nullable<UpdatePreferencesResponseAdsPaymentMethodsPrimary>.value(UpdatePreferencesResponseAdsPaymentMethodsPrimary(
                    cardBrand: Optional(Nullable<String>.value("visa")),
                    expMonth: Optional(Nullable<Int>.value(10)),
                    expYear: Optional(Nullable<Int>.value(2031)),
                    iconUrl: Optional(Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx")),
                    id: "ldgr_xxxxxxxxxxxxxx",
                    last4: Optional(Nullable<String>.value("4242")),
                    title: Optional(Nullable<String>.value("Shine Time Auto Detailing")),
                    type: UpdatePreferencesResponseAdsPaymentMethodsPrimaryType.platformBalance
                ))
            )),
            adsReportingCurrency: "usd",
            adsSchedulingTimezone: "America/New_York",
            adsTripleWhaleIntegration: UpdatePreferencesResponseAdsTripleWhaleIntegration(
                maskedApiKey: Nullable<String>.value("tw_live_********"),
                shopDomain: Nullable<String>.value("shinetime.myshopify.com"),
                status: UpdatePreferencesResponseAdsTripleWhaleIntegrationStatus.connected
            ),
            affiliateProgram: AccountAffiliateProgram(
                applicationQuestions: [
                    AccountAffiliateProgramQuestion(
                        fieldType: AccountAffiliateProgramQuestionFieldType.text,
                        id: "field_xxxxxxxxxxxxxx",
                        name: "Where do you post?",
                        order: 0,
                        placeholder: .null,
                        required: true
                    )
                ],
                applicationRequired: true,
                featuredProductId: Nullable<String>.value("prod_xxxxxxxxxxxxxx"),
                instructions: Nullable<String>.value("Share your link on your socials.")
            ),
            allowDisabledCardBrandsOnRebills: false,
            appleIapFeePayer: UpdatePreferencesResponseAppleIapFeePayer.buyer,
            cancellationEmails: true,
            cardApplicationImageAccountId: Nullable<String>.value("card_application_image_account_id"),
            cardApplicationImageUrl: Nullable<String>.value("card_application_image_url"),
            cardPresentEnabled: false,
            cardSurcharge: CardSurchargePreferences(
                enabled: true,
                maximumPercentage: Nullable<Double>.value(2),
                percentage: Nullable<Double>.value(2)
            ),
            cardsAutoTopUp: false,
            cardsNotifications: true,
            coversSubaccountNegativeBalances: Nullable<Bool>.value(false),
            customerTracking: Nullable<CustomerTrackingPreferences>.value(CustomerTrackingPreferences(
                accentColor: "accent_color",
                enabled: true,
                showBusinessName: true,
                showLogo: true,
                supportEmail: Nullable<String>.value("support_email"),
                supportUrl: Nullable<String>.value("support_url")
            )),
            disputeAlertAutoRefundLocked: false,
            disputeAlertAutoRefundMinimumUsd: 500,
            disputeAlertAutoRefundThresholdUsd: 500,
            disputeFighterEnabled: false,
            disputeInsurance: Nullable<AccountDisputeInsurance>.value(AccountDisputeInsurance(
                enrolled: true,
                status: Nullable<AccountDisputeInsuranceStatus>.value(AccountDisputeInsuranceStatus.calibrating)
            )),
            economicIntelligence: false,
            economicIntelligenceAutoRenew: false,
            economicIntelligenceEndsAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            economicIntelligenceFeePercentage: Nullable<Double>.value(1.5),
            economicIntelligenceFirstRenewalAt: Nullable<String>.value("economic_intelligence_first_renewal_at"),
            economicIntelligenceOffers: [
                UpdatePreferencesResponseEconomicIntelligenceOffersItem(
                    autoRenew: true,
                    duration: 3,
                    durationUnit: UpdatePreferencesResponseEconomicIntelligenceOffersItemDurationUnit.hours,
                    feePercentage: 3,
                    key: UpdatePreferencesResponseEconomicIntelligenceOffersItemKey.threeDays,
                    recommended: true
                )
            ],
            economicIntelligencePreviousPeriod: Nullable<UpdatePreferencesResponseEconomicIntelligencePreviousPeriod>.value(UpdatePreferencesResponseEconomicIntelligencePreviousPeriod(
                endedAt: "ended_at",
                feePercentage: 1.1
            )),
            failedPaymentEmails: true,
            feedbackOptions: [
                UpdatePreferencesResponseFeedbackOptionsItem(
                    category: UpdatePreferencesResponseFeedbackOptionsItemCategory.tooExpensive,
                    id: "fo_xxxxxxxxxxxxxx",
                    label: "The detail missed spots"
                )
            ],
            handwrittenCardsPaymentMethod: Nullable<UpdatePreferencesResponseHandwrittenCardsPaymentMethod>.value(UpdatePreferencesResponseHandwrittenCardsPaymentMethod(
                cardBrand: Optional(Nullable<String>.value("visa")),
                expMonth: Optional(Nullable<Int>.value(10)),
                expYear: Optional(Nullable<Int>.value(2031)),
                iconUrl: Optional(Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx")),
                id: "ldgr_xxxxxxxxxxxxxx",
                last4: Optional(Nullable<String>.value("4242")),
                title: Optional(Nullable<String>.value("Shine Time Auto Detailing")),
                type: UpdatePreferencesResponseHandwrittenCardsPaymentMethodType.platformBalance
            )),
            invoiceReminderEmails: true,
            merchantOfRecord: Nullable<UpdatePreferencesResponseMerchantOfRecord>.value(UpdatePreferencesResponseMerchantOfRecord.whop),
            offSessionPaymentRules: false,
            posReceipt: PosReceiptPreferences(
                footerMessage: "",
                headerMessage: "",
                logo: Nullable<PosReceiptLogo>.value(PosReceiptLogo(
                    fileId: Nullable<String>.value("file_id"),
                    fileUrl: Nullable<String>.value("file_url"),
                    size: PosReceiptLogoSize.small,
                    style: PosReceiptLogoStyle.shaded
                )),
                paperWidth: Nullable<PosReceiptPreferencesPaperWidth>.value(PosReceiptPreferencesPaperWidth.mm58),
                printAfterSales: false,
                qrCodes: [
                    PosReceiptQrCode(
                        label: "label",
                        type: PosReceiptQrCodeType.reviews,
                        value: "value"
                    )
                ],
                returnPolicy: "",
                showAddress: false
            ),
            preferredSettlementCurrency: Nullable<UpdatePreferencesResponsePreferredSettlementCurrency>.value(UpdatePreferencesResponsePreferredSettlementCurrency.usd),
            preferredSettlementCurrencyChangeableAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            renewalReminderEmails: true,
            reviewRequestEmails: true,
            subaccountNotifications: Nullable<Bool>.value(true),
            subaccountTeamViewOnly: Nullable<Bool>.value(false),
            subscriptionFailureBehavior: UpdatePreferencesResponseSubscriptionFailureBehavior.cancel
        )
        let response = try await client.accounts.preferences.update(
            accountId: "account_id",
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func update2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "ads_agreement": {
                    "accepted_at": "accepted_at",
                    "agreement_version": "agreement_version",
                    "printed_name": "printed_name",
                    "status": "not_required"
                  },
                  "ads_certifications": [
                    {
                      "business_name": "business_name",
                      "business_type": "online_pharmacy",
                      "certification_type": "prescription_drug_ads",
                      "countries": [
                        "countries",
                        "countries"
                      ],
                      "denial_reason": "denial_reason",
                      "request_id": "request_id",
                      "status": "not_started",
                      "url": "url"
                    },
                    {
                      "business_name": "business_name",
                      "business_type": "online_pharmacy",
                      "certification_type": "prescription_drug_ads",
                      "countries": [
                        "countries",
                        "countries"
                      ],
                      "denial_reason": "denial_reason",
                      "request_id": "request_id",
                      "status": "not_started",
                      "url": "url"
                    }
                  ],
                  "ads_payment_methods": {
                    "backup": {
                      "card_brand": "card_brand",
                      "exp_month": 1,
                      "exp_year": 1,
                      "icon_url": "icon_url",
                      "id": "id",
                      "last4": "last4",
                      "title": "title",
                      "type": "platform_balance"
                    },
                    "primary": {
                      "card_brand": "card_brand",
                      "exp_month": 1,
                      "exp_year": 1,
                      "icon_url": "icon_url",
                      "id": "id",
                      "last4": "last4",
                      "title": "title",
                      "type": "platform_balance"
                    }
                  },
                  "ads_reporting_currency": "ads_reporting_currency",
                  "ads_scheduling_timezone": "ads_scheduling_timezone",
                  "ads_triple_whale_integration": {
                    "masked_api_key": "masked_api_key",
                    "shop_domain": "shop_domain",
                    "status": "connected"
                  },
                  "affiliate_program": {
                    "application_questions": [
                      {
                        "field_type": "text",
                        "id": "id",
                        "name": "name",
                        "order": 1.1,
                        "placeholder": "placeholder",
                        "required": true
                      },
                      {
                        "field_type": "text",
                        "id": "id",
                        "name": "name",
                        "order": 1.1,
                        "placeholder": "placeholder",
                        "required": true
                      }
                    ],
                    "application_required": true,
                    "featured_product_id": "featured_product_id",
                    "instructions": "instructions"
                  },
                  "allow_disabled_card_brands_on_rebills": true,
                  "apple_iap_fee_payer": "buyer",
                  "cancellation_emails": true,
                  "card_application_image_account_id": "card_application_image_account_id",
                  "card_application_image_url": "card_application_image_url",
                  "card_present_enabled": true,
                  "card_surcharge": {
                    "enabled": true,
                    "maximum_percentage": 1.1,
                    "percentage": 1.1
                  },
                  "cards_auto_top_up": true,
                  "cards_notifications": true,
                  "covers_subaccount_negative_balances": true,
                  "customer_tracking": {
                    "accent_color": "accent_color",
                    "enabled": true,
                    "show_business_name": true,
                    "show_logo": true,
                    "support_email": "support_email",
                    "support_url": "support_url"
                  },
                  "dispute_alert_auto_refund_locked": true,
                  "dispute_alert_auto_refund_minimum_usd": 1,
                  "dispute_alert_auto_refund_threshold_usd": 1,
                  "dispute_fighter_enabled": true,
                  "dispute_insurance": {
                    "enrolled": true,
                    "status": "calibrating"
                  },
                  "economic_intelligence": true,
                  "economic_intelligence_auto_renew": true,
                  "economic_intelligence_ends_at": "economic_intelligence_ends_at",
                  "economic_intelligence_fee_percentage": 1.1,
                  "economic_intelligence_first_renewal_at": "economic_intelligence_first_renewal_at",
                  "economic_intelligence_offers": [
                    {
                      "auto_renew": true,
                      "duration": 1,
                      "duration_unit": "hours",
                      "fee_percentage": 1.1,
                      "key": "3_days",
                      "recommended": true
                    },
                    {
                      "auto_renew": true,
                      "duration": 1,
                      "duration_unit": "hours",
                      "fee_percentage": 1.1,
                      "key": "3_days",
                      "recommended": true
                    }
                  ],
                  "economic_intelligence_previous_period": {
                    "ended_at": "ended_at",
                    "fee_percentage": 1.1
                  },
                  "failed_payment_emails": true,
                  "feedback_options": [
                    {
                      "category": "too_expensive",
                      "id": "id",
                      "label": "label"
                    },
                    {
                      "category": "too_expensive",
                      "id": "id",
                      "label": "label"
                    }
                  ],
                  "handwritten_cards_payment_method": {
                    "card_brand": "card_brand",
                    "exp_month": 1,
                    "exp_year": 1,
                    "icon_url": "icon_url",
                    "id": "id",
                    "last4": "last4",
                    "title": "title",
                    "type": "platform_balance"
                  },
                  "invoice_reminder_emails": true,
                  "merchant_of_record": "whop",
                  "off_session_payment_rules": true,
                  "pos_receipt": {
                    "footer_message": "footer_message",
                    "header_message": "header_message",
                    "logo": {
                      "file_id": "file_id",
                      "file_url": "file_url",
                      "size": "small",
                      "style": "shaded"
                    },
                    "paper_width": "mm58",
                    "print_after_sales": true,
                    "qr_codes": [
                      {
                        "label": "label",
                        "type": "reviews",
                        "value": "value"
                      },
                      {
                        "label": "label",
                        "type": "reviews",
                        "value": "value"
                      }
                    ],
                    "return_policy": "return_policy",
                    "show_address": true
                  },
                  "preferred_settlement_currency": "usd",
                  "preferred_settlement_currency_changeable_at": "preferred_settlement_currency_changeable_at",
                  "renewal_reminder_emails": true,
                  "review_request_emails": true,
                  "subaccount_notifications": true,
                  "subaccount_team_view_only": true,
                  "subscription_failure_behavior": "cancel"
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = UpdatePreferencesResponse(
            adsAgreement: UpdatePreferencesResponseAdsAgreement(
                acceptedAt: Nullable<String>.value("accepted_at"),
                agreementVersion: Nullable<String>.value("agreement_version"),
                printedName: Nullable<String>.value("printed_name"),
                status: UpdatePreferencesResponseAdsAgreementStatus.notRequired
            ),
            adsCertifications: [
                UpdatePreferencesResponseAdsCertificationsItem(
                    businessName: Nullable<String>.value("business_name"),
                    businessType: Nullable<UpdatePreferencesResponseAdsCertificationsItemBusinessType>.value(UpdatePreferencesResponseAdsCertificationsItemBusinessType.onlinePharmacy),
                    certificationType: UpdatePreferencesResponseAdsCertificationsItemCertificationType.prescriptionDrugAds,
                    countries: [
                        "countries",
                        "countries"
                    ],
                    denialReason: Nullable<String>.value("denial_reason"),
                    requestId: Nullable<String>.value("request_id"),
                    status: UpdatePreferencesResponseAdsCertificationsItemStatus.notStarted,
                    url: Nullable<String>.value("url")
                ),
                UpdatePreferencesResponseAdsCertificationsItem(
                    businessName: Nullable<String>.value("business_name"),
                    businessType: Nullable<UpdatePreferencesResponseAdsCertificationsItemBusinessType>.value(UpdatePreferencesResponseAdsCertificationsItemBusinessType.onlinePharmacy),
                    certificationType: UpdatePreferencesResponseAdsCertificationsItemCertificationType.prescriptionDrugAds,
                    countries: [
                        "countries",
                        "countries"
                    ],
                    denialReason: Nullable<String>.value("denial_reason"),
                    requestId: Nullable<String>.value("request_id"),
                    status: UpdatePreferencesResponseAdsCertificationsItemStatus.notStarted,
                    url: Nullable<String>.value("url")
                )
            ],
            adsPaymentMethods: Nullable<UpdatePreferencesResponseAdsPaymentMethods>.value(UpdatePreferencesResponseAdsPaymentMethods(
                backup: Nullable<UpdatePreferencesResponseAdsPaymentMethodsBackup>.value(UpdatePreferencesResponseAdsPaymentMethodsBackup(
                    cardBrand: Optional(Nullable<String>.value("card_brand")),
                    expMonth: Optional(Nullable<Int>.value(1)),
                    expYear: Optional(Nullable<Int>.value(1)),
                    iconUrl: Optional(Nullable<String>.value("icon_url")),
                    id: "id",
                    last4: Optional(Nullable<String>.value("last4")),
                    title: Optional(Nullable<String>.value("title")),
                    type: UpdatePreferencesResponseAdsPaymentMethodsBackupType.platformBalance
                )),
                primary: Nullable<UpdatePreferencesResponseAdsPaymentMethodsPrimary>.value(UpdatePreferencesResponseAdsPaymentMethodsPrimary(
                    cardBrand: Optional(Nullable<String>.value("card_brand")),
                    expMonth: Optional(Nullable<Int>.value(1)),
                    expYear: Optional(Nullable<Int>.value(1)),
                    iconUrl: Optional(Nullable<String>.value("icon_url")),
                    id: "id",
                    last4: Optional(Nullable<String>.value("last4")),
                    title: Optional(Nullable<String>.value("title")),
                    type: UpdatePreferencesResponseAdsPaymentMethodsPrimaryType.platformBalance
                ))
            )),
            adsReportingCurrency: "ads_reporting_currency",
            adsSchedulingTimezone: "ads_scheduling_timezone",
            adsTripleWhaleIntegration: UpdatePreferencesResponseAdsTripleWhaleIntegration(
                maskedApiKey: Nullable<String>.value("masked_api_key"),
                shopDomain: Nullable<String>.value("shop_domain"),
                status: UpdatePreferencesResponseAdsTripleWhaleIntegrationStatus.connected
            ),
            affiliateProgram: AccountAffiliateProgram(
                applicationQuestions: [
                    AccountAffiliateProgramQuestion(
                        fieldType: AccountAffiliateProgramQuestionFieldType.text,
                        id: "id",
                        name: "name",
                        order: 1.1,
                        placeholder: Nullable<String>.value("placeholder"),
                        required: true
                    ),
                    AccountAffiliateProgramQuestion(
                        fieldType: AccountAffiliateProgramQuestionFieldType.text,
                        id: "id",
                        name: "name",
                        order: 1.1,
                        placeholder: Nullable<String>.value("placeholder"),
                        required: true
                    )
                ],
                applicationRequired: true,
                featuredProductId: Nullable<String>.value("featured_product_id"),
                instructions: Nullable<String>.value("instructions")
            ),
            allowDisabledCardBrandsOnRebills: true,
            appleIapFeePayer: UpdatePreferencesResponseAppleIapFeePayer.buyer,
            cancellationEmails: true,
            cardApplicationImageAccountId: Nullable<String>.value("card_application_image_account_id"),
            cardApplicationImageUrl: Nullable<String>.value("card_application_image_url"),
            cardPresentEnabled: true,
            cardSurcharge: CardSurchargePreferences(
                enabled: true,
                maximumPercentage: Nullable<Double>.value(1.1),
                percentage: Nullable<Double>.value(1.1)
            ),
            cardsAutoTopUp: true,
            cardsNotifications: true,
            coversSubaccountNegativeBalances: Nullable<Bool>.value(true),
            customerTracking: Nullable<CustomerTrackingPreferences>.value(CustomerTrackingPreferences(
                accentColor: "accent_color",
                enabled: true,
                showBusinessName: true,
                showLogo: true,
                supportEmail: Nullable<String>.value("support_email"),
                supportUrl: Nullable<String>.value("support_url")
            )),
            disputeAlertAutoRefundLocked: true,
            disputeAlertAutoRefundMinimumUsd: 1,
            disputeAlertAutoRefundThresholdUsd: 1,
            disputeFighterEnabled: true,
            disputeInsurance: Nullable<AccountDisputeInsurance>.value(AccountDisputeInsurance(
                enrolled: true,
                status: Nullable<AccountDisputeInsuranceStatus>.value(AccountDisputeInsuranceStatus.calibrating)
            )),
            economicIntelligence: true,
            economicIntelligenceAutoRenew: true,
            economicIntelligenceEndsAt: Nullable<String>.value("economic_intelligence_ends_at"),
            economicIntelligenceFeePercentage: Nullable<Double>.value(1.1),
            economicIntelligenceFirstRenewalAt: Nullable<String>.value("economic_intelligence_first_renewal_at"),
            economicIntelligenceOffers: [
                UpdatePreferencesResponseEconomicIntelligenceOffersItem(
                    autoRenew: true,
                    duration: 1,
                    durationUnit: UpdatePreferencesResponseEconomicIntelligenceOffersItemDurationUnit.hours,
                    feePercentage: 1.1,
                    key: UpdatePreferencesResponseEconomicIntelligenceOffersItemKey.threeDays,
                    recommended: true
                ),
                UpdatePreferencesResponseEconomicIntelligenceOffersItem(
                    autoRenew: true,
                    duration: 1,
                    durationUnit: UpdatePreferencesResponseEconomicIntelligenceOffersItemDurationUnit.hours,
                    feePercentage: 1.1,
                    key: UpdatePreferencesResponseEconomicIntelligenceOffersItemKey.threeDays,
                    recommended: true
                )
            ],
            economicIntelligencePreviousPeriod: Nullable<UpdatePreferencesResponseEconomicIntelligencePreviousPeriod>.value(UpdatePreferencesResponseEconomicIntelligencePreviousPeriod(
                endedAt: "ended_at",
                feePercentage: 1.1
            )),
            failedPaymentEmails: true,
            feedbackOptions: [
                UpdatePreferencesResponseFeedbackOptionsItem(
                    category: UpdatePreferencesResponseFeedbackOptionsItemCategory.tooExpensive,
                    id: "id",
                    label: "label"
                ),
                UpdatePreferencesResponseFeedbackOptionsItem(
                    category: UpdatePreferencesResponseFeedbackOptionsItemCategory.tooExpensive,
                    id: "id",
                    label: "label"
                )
            ],
            handwrittenCardsPaymentMethod: Nullable<UpdatePreferencesResponseHandwrittenCardsPaymentMethod>.value(UpdatePreferencesResponseHandwrittenCardsPaymentMethod(
                cardBrand: Optional(Nullable<String>.value("card_brand")),
                expMonth: Optional(Nullable<Int>.value(1)),
                expYear: Optional(Nullable<Int>.value(1)),
                iconUrl: Optional(Nullable<String>.value("icon_url")),
                id: "id",
                last4: Optional(Nullable<String>.value("last4")),
                title: Optional(Nullable<String>.value("title")),
                type: UpdatePreferencesResponseHandwrittenCardsPaymentMethodType.platformBalance
            )),
            invoiceReminderEmails: true,
            merchantOfRecord: Nullable<UpdatePreferencesResponseMerchantOfRecord>.value(UpdatePreferencesResponseMerchantOfRecord.whop),
            offSessionPaymentRules: true,
            posReceipt: PosReceiptPreferences(
                footerMessage: "footer_message",
                headerMessage: "header_message",
                logo: Nullable<PosReceiptLogo>.value(PosReceiptLogo(
                    fileId: Nullable<String>.value("file_id"),
                    fileUrl: Nullable<String>.value("file_url"),
                    size: PosReceiptLogoSize.small,
                    style: PosReceiptLogoStyle.shaded
                )),
                paperWidth: Nullable<PosReceiptPreferencesPaperWidth>.value(PosReceiptPreferencesPaperWidth.mm58),
                printAfterSales: true,
                qrCodes: [
                    PosReceiptQrCode(
                        label: "label",
                        type: PosReceiptQrCodeType.reviews,
                        value: "value"
                    ),
                    PosReceiptQrCode(
                        label: "label",
                        type: PosReceiptQrCodeType.reviews,
                        value: "value"
                    )
                ],
                returnPolicy: "return_policy",
                showAddress: true
            ),
            preferredSettlementCurrency: Nullable<UpdatePreferencesResponsePreferredSettlementCurrency>.value(UpdatePreferencesResponsePreferredSettlementCurrency.usd),
            preferredSettlementCurrencyChangeableAt: Nullable<String>.value("preferred_settlement_currency_changeable_at"),
            renewalReminderEmails: true,
            reviewRequestEmails: true,
            subaccountNotifications: Nullable<Bool>.value(true),
            subaccountTeamViewOnly: Nullable<Bool>.value(true),
            subscriptionFailureBehavior: UpdatePreferencesResponseSubscriptionFailureBehavior.cancel
        )
        let response = try await client.accounts.preferences.update(
            accountId: "account_id",
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }
}
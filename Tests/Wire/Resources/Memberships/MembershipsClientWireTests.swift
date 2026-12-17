import Foundation
import Testing
import WhopSDK

@Suite("MembershipsClient Wire Tests") struct MembershipsClientWireTests {
    @Test func list1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "data": [
                    {
                      "account": {
                        "banner_image_url": null,
                        "id": "biz_xxxxxxxxxxxxxx",
                        "logo_url": "https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx",
                        "route": "shine-time-auto-detailing",
                        "title": "Shine Time Auto Detailing"
                      },
                      "affiliate": {
                        "applies_to_payments": "first_payment",
                        "commission_amount": {
                          "amount": "-1234.56",
                          "currency": "usd",
                          "decimals": 2,
                          "display_decimals": 2
                        },
                        "commission_percentage": null,
                        "commission_source": "custom",
                        "commission_type": "flat_fee",
                        "enabled": true,
                        "id": "id",
                        "user_id": "user_id"
                      },
                      "billing_period_days": 30,
                      "cancel_at_period_end": false,
                      "cancel_discount": {
                        "code": "code",
                        "discounted_payments": null,
                        "discounted_renewal_price": {
                          "amount": "-1234.56",
                          "currency": "usd",
                          "decimals": 2,
                          "display_decimals": 2
                        },
                        "percentage": null,
                        "promo_code_id": "promo_code_id",
                        "renewal_price": {
                          "amount": "-1234.56",
                          "currency": "usd",
                          "decimals": 2,
                          "display_decimals": 2
                        }
                      },
                      "cancel_option": "too_expensive",
                      "canceled_at": "2026-01-01T12:00:00.000Z",
                      "cancellation_reason": "Too expensive",
                      "cancels_at": "cancels_at",
                      "collection_method": "charge_automatically",
                      "created_at": "2026-01-01T12:00:00.000Z",
                      "current_period_end": "2026-01-01T12:00:00.000Z",
                      "current_period_start": "2026-01-01T12:00:00.000Z",
                      "expires_at": "2026-01-01T12:00:00.000Z",
                      "external_accounts": [
                        {
                          "external_id": "7012345678",
                          "platform": "discord",
                          "username": "telegram_username1"
                        }
                      ],
                      "feedback_option": {
                        "label": "The wash club costs more than I can spend"
                      },
                      "id": "mem_xxxxxxxxxxxxxx",
                      "initial_price": {
                        "amount": "-1234.56",
                        "currency": "usd",
                        "decimals": 2,
                        "display_decimals": 2
                      },
                      "latest_variant_change": {
                        "created_at": "2026-01-01T12:00:00.000Z",
                        "payment_id": "pay_xxxxxxxxxxxxxx",
                        "status": "pending",
                        "variant_id": "plan_xxxxxxxxxxxxxx"
                      },
                      "license_key": "WHOP-XXXX-XXXX-XXXX",
                      "manage_url": "https://whop.com/billing/manage/mber_xxxxxxxxxxxxxx",
                      "member": {
                        "access_level": "no_access",
                        "last_accessed_at": "2026-01-01T12:00:00.000Z",
                        "position": 1767268800000
                      },
                      "member_id": "mber_xxxxxxxxxxxxxx",
                      "metadata": {
                        "seat": "1"
                      },
                      "most_recent_action": "canceled_on",
                      "most_recent_action_at": "2026-01-01T12:00:00.000Z",
                      "phone_number": "+xxxxxxxxxxx",
                      "product": {
                        "id": "prod_xxxxxxxxxxxxxx",
                        "logo_url": "https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx",
                        "title": "Ceramic Coating Package"
                      },
                      "product_id": "prod_xxxxxxxxxxxxxx",
                      "promo_code_id": "promo_xxxxxxxxxxxxxx",
                      "renewal_price": {
                        "amount": "-1234.56",
                        "currency": "usd",
                        "decimals": 2,
                        "display_decimals": 2
                      },
                      "scheduled_variant_id": "scheduled_variant_id",
                      "split_pay_current_payments": 1,
                      "split_pay_required_payments": 1,
                      "status": "trialing",
                      "top_up_eligible": false,
                      "updated_at": "2026-01-01T12:00:00.000Z",
                      "user_id": "user_xxxxxxxxxxxxxx",
                      "variant_id": "plan_xxxxxxxxxxxxxx"
                    }
                  ],
                  "page_info": {
                    "end_cursor": "end_cursor",
                    "has_next_page": false,
                    "has_previous_page": false,
                    "start_cursor": "WyJjdXJzb3IiLDFd",
                    "total_count": 1,
                    "total_count_capped": true
                  }
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = ListMembershipsResponse(
            data: [
                Membership(
                    account: StorefrontAccount(
                        bannerImageUrl: .null,
                        id: "biz_xxxxxxxxxxxxxx",
                        logoUrl: Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"),
                        route: "shine-time-auto-detailing",
                        title: "Shine Time Auto Detailing"
                    ),
                    affiliate: Nullable<MembershipAffiliate>.value(MembershipAffiliate(
                        appliesToPayments: MembershipAffiliateAppliesToPayments.firstPayment,
                        commissionAmount: Nullable<Money>.value(Money(
                            amount: "-1234.56",
                            currency: "usd",
                            decimals: 2,
                            displayDecimals: 2
                        )),
                        commissionPercentage: .null,
                        commissionSource: MembershipAffiliateCommissionSource.custom,
                        commissionType: MembershipAffiliateCommissionType.flatFee,
                        enabled: true,
                        id: "id",
                        userId: "user_id"
                    )),
                    billingPeriodDays: Nullable<Int>.value(30),
                    cancelAtPeriodEnd: false,
                    cancelDiscount: Nullable<MembershipCancelDiscount>.value(MembershipCancelDiscount(
                        code: "code",
                        discountedPayments: .null,
                        discountedRenewalPrice: Money(
                            amount: "-1234.56",
                            currency: "usd",
                            decimals: 2,
                            displayDecimals: 2
                        ),
                        percentage: .null,
                        promoCodeId: "promo_code_id",
                        renewalPrice: Money(
                            amount: "-1234.56",
                            currency: "usd",
                            decimals: 2,
                            displayDecimals: 2
                        )
                    )),
                    cancelOption: Nullable<MembershipCancelOption>.value(MembershipCancelOption.tooExpensive),
                    canceledAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
                    cancellationReason: Nullable<String>.value("Too expensive"),
                    cancelsAt: Nullable<String>.value("cancels_at"),
                    collectionMethod: Nullable<MembershipCollectionMethod>.value(MembershipCollectionMethod.chargeAutomatically),
                    createdAt: "2026-01-01T12:00:00.000Z",
                    currentPeriodEnd: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
                    currentPeriodStart: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
                    expiresAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
                    externalAccounts: Nullable<[MembershipExternalAccount]>.value([
                        MembershipExternalAccount(
                            externalId: "7012345678",
                            platform: MembershipExternalAccountPlatform.discord,
                            username: Nullable<String>.value("telegram_username1")
                        )
                    ]),
                    feedbackOption: Nullable<MembershipFeedbackOption>.value(MembershipFeedbackOption(
                        label: "The wash club costs more than I can spend"
                    )),
                    id: "mem_xxxxxxxxxxxxxx",
                    initialPrice: Money(
                        amount: "-1234.56",
                        currency: "usd",
                        decimals: 2,
                        displayDecimals: 2
                    ),
                    latestVariantChange: Nullable<LatestMembershipVariantChange>.value(LatestMembershipVariantChange(
                        createdAt: "2026-01-01T12:00:00.000Z",
                        paymentId: "pay_xxxxxxxxxxxxxx",
                        status: LatestMembershipVariantChangeStatus.pending,
                        variantId: "plan_xxxxxxxxxxxxxx"
                    )),
                    licenseKey: Nullable<String>.value("WHOP-XXXX-XXXX-XXXX"),
                    manageUrl: Nullable<String>.value("https://whop.com/billing/manage/mber_xxxxxxxxxxxxxx"),
                    member: Nullable<MembershipMember>.value(MembershipMember(
                        accessLevel: MembershipMemberAccessLevel.noAccess,
                        lastAccessedAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
                        position: Nullable<Double>.value(1767268800000)
                    )),
                    memberId: Nullable<String>.value("mber_xxxxxxxxxxxxxx"),
                    metadata: [
                        "seat": JSONValue.string("1")
                    ],
                    mostRecentAction: Nullable<MembershipMostRecentAction>.value(MembershipMostRecentAction.canceledOn),
                    mostRecentActionAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
                    phoneNumber: Nullable<String>.value("+xxxxxxxxxxx"),
                    product: MembershipProduct(
                        id: "prod_xxxxxxxxxxxxxx",
                        logoUrl: Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"),
                        title: "Ceramic Coating Package"
                    ),
                    productId: "prod_xxxxxxxxxxxxxx",
                    promoCodeId: Nullable<String>.value("promo_xxxxxxxxxxxxxx"),
                    renewalPrice: Nullable<Money>.value(Money(
                        amount: "-1234.56",
                        currency: "usd",
                        decimals: 2,
                        displayDecimals: 2
                    )),
                    scheduledVariantId: Nullable<String>.value("scheduled_variant_id"),
                    splitPayCurrentPayments: Nullable<Int>.value(1),
                    splitPayRequiredPayments: Nullable<Int>.value(1),
                    status: MembershipStatus.trialing,
                    topUpEligible: false,
                    updatedAt: "2026-01-01T12:00:00.000Z",
                    userId: Nullable<String>.value("user_xxxxxxxxxxxxxx"),
                    variantId: "plan_xxxxxxxxxxxxxx"
                )
            ],
            pageInfo: ListMembershipsResponsePageInfo(
                endCursor: Nullable<String>.value("end_cursor"),
                hasNextPage: false,
                hasPreviousPage: false,
                startCursor: Nullable<String>.value("WyJjdXJzb3IiLDFd"),
                totalCount: Nullable<Int>.value(1),
                totalCountCapped: true
            )
        )
        let response = try await client.memberships.list(
            externalAccount: "discord_123456789012345678",
            productIds: [
                "prod_xxxxxxxxxxxxx"
            ],
            variantIds: [
                "plan_xxxxxxxxxxxxx"
            ],
            promoCodeIds: [
                "promo_xxxxxxxxxxxxxx"
            ],
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func list2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "data": [
                    {
                      "account": {
                        "banner_image_url": "banner_image_url",
                        "id": "id",
                        "logo_url": "logo_url",
                        "route": "route",
                        "title": "title"
                      },
                      "affiliate": {
                        "applies_to_payments": "first_payment",
                        "commission_amount": {
                          "amount": "amount",
                          "currency": "currency",
                          "decimals": 1,
                          "display_decimals": 1
                        },
                        "commission_percentage": 1.1,
                        "commission_source": "custom",
                        "commission_type": "flat_fee",
                        "enabled": true,
                        "id": "id",
                        "user_id": "user_id"
                      },
                      "billing_period_days": 1,
                      "cancel_at_period_end": true,
                      "cancel_discount": {
                        "code": "code",
                        "discounted_payments": 1,
                        "discounted_renewal_price": {
                          "amount": "amount",
                          "currency": "currency",
                          "decimals": 1,
                          "display_decimals": 1
                        },
                        "percentage": 1,
                        "promo_code_id": "promo_code_id",
                        "renewal_price": {
                          "amount": "amount",
                          "currency": "currency",
                          "decimals": 1,
                          "display_decimals": 1
                        }
                      },
                      "cancel_option": "too_expensive",
                      "canceled_at": "canceled_at",
                      "cancellation_reason": "cancellation_reason",
                      "cancels_at": "cancels_at",
                      "collection_method": "charge_automatically",
                      "created_at": "created_at",
                      "current_period_end": "current_period_end",
                      "current_period_start": "current_period_start",
                      "expires_at": "expires_at",
                      "external_accounts": [
                        {
                          "external_id": "external_id",
                          "platform": "discord",
                          "username": "username"
                        },
                        {
                          "external_id": "external_id",
                          "platform": "discord",
                          "username": "username"
                        }
                      ],
                      "feedback_option": {
                        "label": "label"
                      },
                      "id": "id",
                      "initial_price": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "latest_variant_change": {
                        "created_at": "created_at",
                        "payment_id": "payment_id",
                        "status": "pending",
                        "variant_id": "variant_id"
                      },
                      "license_key": "license_key",
                      "manage_url": "manage_url",
                      "member": {
                        "access_level": "no_access",
                        "last_accessed_at": "last_accessed_at",
                        "position": 1.1
                      },
                      "member_id": "member_id",
                      "metadata": {
                        "metadata": {
                          "key": "value"
                        }
                      },
                      "most_recent_action": "canceled_on",
                      "most_recent_action_at": "most_recent_action_at",
                      "phone_number": "phone_number",
                      "product": {
                        "id": "id",
                        "logo_url": "logo_url",
                        "title": "title"
                      },
                      "product_id": "product_id",
                      "promo_code_id": "promo_code_id",
                      "renewal_price": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "scheduled_variant_id": "scheduled_variant_id",
                      "split_pay_current_payments": 1,
                      "split_pay_required_payments": 1,
                      "status": "trialing",
                      "top_up_eligible": true,
                      "updated_at": "updated_at",
                      "user_id": "user_id",
                      "variant_id": "variant_id"
                    },
                    {
                      "account": {
                        "banner_image_url": "banner_image_url",
                        "id": "id",
                        "logo_url": "logo_url",
                        "route": "route",
                        "title": "title"
                      },
                      "affiliate": {
                        "applies_to_payments": "first_payment",
                        "commission_amount": {
                          "amount": "amount",
                          "currency": "currency",
                          "decimals": 1,
                          "display_decimals": 1
                        },
                        "commission_percentage": 1.1,
                        "commission_source": "custom",
                        "commission_type": "flat_fee",
                        "enabled": true,
                        "id": "id",
                        "user_id": "user_id"
                      },
                      "billing_period_days": 1,
                      "cancel_at_period_end": true,
                      "cancel_discount": {
                        "code": "code",
                        "discounted_payments": 1,
                        "discounted_renewal_price": {
                          "amount": "amount",
                          "currency": "currency",
                          "decimals": 1,
                          "display_decimals": 1
                        },
                        "percentage": 1,
                        "promo_code_id": "promo_code_id",
                        "renewal_price": {
                          "amount": "amount",
                          "currency": "currency",
                          "decimals": 1,
                          "display_decimals": 1
                        }
                      },
                      "cancel_option": "too_expensive",
                      "canceled_at": "canceled_at",
                      "cancellation_reason": "cancellation_reason",
                      "cancels_at": "cancels_at",
                      "collection_method": "charge_automatically",
                      "created_at": "created_at",
                      "current_period_end": "current_period_end",
                      "current_period_start": "current_period_start",
                      "expires_at": "expires_at",
                      "external_accounts": [
                        {
                          "external_id": "external_id",
                          "platform": "discord",
                          "username": "username"
                        },
                        {
                          "external_id": "external_id",
                          "platform": "discord",
                          "username": "username"
                        }
                      ],
                      "feedback_option": {
                        "label": "label"
                      },
                      "id": "id",
                      "initial_price": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "latest_variant_change": {
                        "created_at": "created_at",
                        "payment_id": "payment_id",
                        "status": "pending",
                        "variant_id": "variant_id"
                      },
                      "license_key": "license_key",
                      "manage_url": "manage_url",
                      "member": {
                        "access_level": "no_access",
                        "last_accessed_at": "last_accessed_at",
                        "position": 1.1
                      },
                      "member_id": "member_id",
                      "metadata": {
                        "metadata": {
                          "key": "value"
                        }
                      },
                      "most_recent_action": "canceled_on",
                      "most_recent_action_at": "most_recent_action_at",
                      "phone_number": "phone_number",
                      "product": {
                        "id": "id",
                        "logo_url": "logo_url",
                        "title": "title"
                      },
                      "product_id": "product_id",
                      "promo_code_id": "promo_code_id",
                      "renewal_price": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "scheduled_variant_id": "scheduled_variant_id",
                      "split_pay_current_payments": 1,
                      "split_pay_required_payments": 1,
                      "status": "trialing",
                      "top_up_eligible": true,
                      "updated_at": "updated_at",
                      "user_id": "user_id",
                      "variant_id": "variant_id"
                    }
                  ],
                  "page_info": {
                    "end_cursor": "end_cursor",
                    "has_next_page": true,
                    "has_previous_page": true,
                    "start_cursor": "start_cursor",
                    "total_count": 1,
                    "total_count_capped": true
                  }
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = ListMembershipsResponse(
            data: [
                Membership(
                    account: StorefrontAccount(
                        bannerImageUrl: Nullable<String>.value("banner_image_url"),
                        id: "id",
                        logoUrl: Nullable<String>.value("logo_url"),
                        route: "route",
                        title: "title"
                    ),
                    affiliate: Nullable<MembershipAffiliate>.value(MembershipAffiliate(
                        appliesToPayments: MembershipAffiliateAppliesToPayments.firstPayment,
                        commissionAmount: Nullable<Money>.value(Money(
                            amount: "amount",
                            currency: "currency",
                            decimals: 1,
                            displayDecimals: 1
                        )),
                        commissionPercentage: Nullable<Double>.value(1.1),
                        commissionSource: MembershipAffiliateCommissionSource.custom,
                        commissionType: MembershipAffiliateCommissionType.flatFee,
                        enabled: true,
                        id: "id",
                        userId: "user_id"
                    )),
                    billingPeriodDays: Nullable<Int>.value(1),
                    cancelAtPeriodEnd: true,
                    cancelDiscount: Nullable<MembershipCancelDiscount>.value(MembershipCancelDiscount(
                        code: "code",
                        discountedPayments: Nullable<Int>.value(1),
                        discountedRenewalPrice: Money(
                            amount: "amount",
                            currency: "currency",
                            decimals: 1,
                            displayDecimals: 1
                        ),
                        percentage: Nullable<Int>.value(1),
                        promoCodeId: "promo_code_id",
                        renewalPrice: Money(
                            amount: "amount",
                            currency: "currency",
                            decimals: 1,
                            displayDecimals: 1
                        )
                    )),
                    cancelOption: Nullable<MembershipCancelOption>.value(MembershipCancelOption.tooExpensive),
                    canceledAt: Nullable<String>.value("canceled_at"),
                    cancellationReason: Nullable<String>.value("cancellation_reason"),
                    cancelsAt: Nullable<String>.value("cancels_at"),
                    collectionMethod: Nullable<MembershipCollectionMethod>.value(MembershipCollectionMethod.chargeAutomatically),
                    createdAt: "created_at",
                    currentPeriodEnd: Nullable<String>.value("current_period_end"),
                    currentPeriodStart: Nullable<String>.value("current_period_start"),
                    expiresAt: Nullable<String>.value("expires_at"),
                    externalAccounts: Nullable<[MembershipExternalAccount]>.value([
                        MembershipExternalAccount(
                            externalId: "external_id",
                            platform: MembershipExternalAccountPlatform.discord,
                            username: Nullable<String>.value("username")
                        ),
                        MembershipExternalAccount(
                            externalId: "external_id",
                            platform: MembershipExternalAccountPlatform.discord,
                            username: Nullable<String>.value("username")
                        )
                    ]),
                    feedbackOption: Nullable<MembershipFeedbackOption>.value(MembershipFeedbackOption(
                        label: "label"
                    )),
                    id: "id",
                    initialPrice: Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    ),
                    latestVariantChange: Nullable<LatestMembershipVariantChange>.value(LatestMembershipVariantChange(
                        createdAt: "created_at",
                        paymentId: "payment_id",
                        status: LatestMembershipVariantChangeStatus.pending,
                        variantId: "variant_id"
                    )),
                    licenseKey: Nullable<String>.value("license_key"),
                    manageUrl: Nullable<String>.value("manage_url"),
                    member: Nullable<MembershipMember>.value(MembershipMember(
                        accessLevel: MembershipMemberAccessLevel.noAccess,
                        lastAccessedAt: Nullable<String>.value("last_accessed_at"),
                        position: Nullable<Double>.value(1.1)
                    )),
                    memberId: Nullable<String>.value("member_id"),
                    metadata: [
                        "metadata": JSONValue.object(
                            [
                                "key": JSONValue.string("value")
                            ]
                        )
                    ],
                    mostRecentAction: Nullable<MembershipMostRecentAction>.value(MembershipMostRecentAction.canceledOn),
                    mostRecentActionAt: Nullable<String>.value("most_recent_action_at"),
                    phoneNumber: Nullable<String>.value("phone_number"),
                    product: MembershipProduct(
                        id: "id",
                        logoUrl: Nullable<String>.value("logo_url"),
                        title: "title"
                    ),
                    productId: "product_id",
                    promoCodeId: Nullable<String>.value("promo_code_id"),
                    renewalPrice: Nullable<Money>.value(Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    )),
                    scheduledVariantId: Nullable<String>.value("scheduled_variant_id"),
                    splitPayCurrentPayments: Nullable<Int>.value(1),
                    splitPayRequiredPayments: Nullable<Int>.value(1),
                    status: MembershipStatus.trialing,
                    topUpEligible: true,
                    updatedAt: "updated_at",
                    userId: Nullable<String>.value("user_id"),
                    variantId: "variant_id"
                ),
                Membership(
                    account: StorefrontAccount(
                        bannerImageUrl: Nullable<String>.value("banner_image_url"),
                        id: "id",
                        logoUrl: Nullable<String>.value("logo_url"),
                        route: "route",
                        title: "title"
                    ),
                    affiliate: Nullable<MembershipAffiliate>.value(MembershipAffiliate(
                        appliesToPayments: MembershipAffiliateAppliesToPayments.firstPayment,
                        commissionAmount: Nullable<Money>.value(Money(
                            amount: "amount",
                            currency: "currency",
                            decimals: 1,
                            displayDecimals: 1
                        )),
                        commissionPercentage: Nullable<Double>.value(1.1),
                        commissionSource: MembershipAffiliateCommissionSource.custom,
                        commissionType: MembershipAffiliateCommissionType.flatFee,
                        enabled: true,
                        id: "id",
                        userId: "user_id"
                    )),
                    billingPeriodDays: Nullable<Int>.value(1),
                    cancelAtPeriodEnd: true,
                    cancelDiscount: Nullable<MembershipCancelDiscount>.value(MembershipCancelDiscount(
                        code: "code",
                        discountedPayments: Nullable<Int>.value(1),
                        discountedRenewalPrice: Money(
                            amount: "amount",
                            currency: "currency",
                            decimals: 1,
                            displayDecimals: 1
                        ),
                        percentage: Nullable<Int>.value(1),
                        promoCodeId: "promo_code_id",
                        renewalPrice: Money(
                            amount: "amount",
                            currency: "currency",
                            decimals: 1,
                            displayDecimals: 1
                        )
                    )),
                    cancelOption: Nullable<MembershipCancelOption>.value(MembershipCancelOption.tooExpensive),
                    canceledAt: Nullable<String>.value("canceled_at"),
                    cancellationReason: Nullable<String>.value("cancellation_reason"),
                    cancelsAt: Nullable<String>.value("cancels_at"),
                    collectionMethod: Nullable<MembershipCollectionMethod>.value(MembershipCollectionMethod.chargeAutomatically),
                    createdAt: "created_at",
                    currentPeriodEnd: Nullable<String>.value("current_period_end"),
                    currentPeriodStart: Nullable<String>.value("current_period_start"),
                    expiresAt: Nullable<String>.value("expires_at"),
                    externalAccounts: Nullable<[MembershipExternalAccount]>.value([
                        MembershipExternalAccount(
                            externalId: "external_id",
                            platform: MembershipExternalAccountPlatform.discord,
                            username: Nullable<String>.value("username")
                        ),
                        MembershipExternalAccount(
                            externalId: "external_id",
                            platform: MembershipExternalAccountPlatform.discord,
                            username: Nullable<String>.value("username")
                        )
                    ]),
                    feedbackOption: Nullable<MembershipFeedbackOption>.value(MembershipFeedbackOption(
                        label: "label"
                    )),
                    id: "id",
                    initialPrice: Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    ),
                    latestVariantChange: Nullable<LatestMembershipVariantChange>.value(LatestMembershipVariantChange(
                        createdAt: "created_at",
                        paymentId: "payment_id",
                        status: LatestMembershipVariantChangeStatus.pending,
                        variantId: "variant_id"
                    )),
                    licenseKey: Nullable<String>.value("license_key"),
                    manageUrl: Nullable<String>.value("manage_url"),
                    member: Nullable<MembershipMember>.value(MembershipMember(
                        accessLevel: MembershipMemberAccessLevel.noAccess,
                        lastAccessedAt: Nullable<String>.value("last_accessed_at"),
                        position: Nullable<Double>.value(1.1)
                    )),
                    memberId: Nullable<String>.value("member_id"),
                    metadata: [
                        "metadata": JSONValue.object(
                            [
                                "key": JSONValue.string("value")
                            ]
                        )
                    ],
                    mostRecentAction: Nullable<MembershipMostRecentAction>.value(MembershipMostRecentAction.canceledOn),
                    mostRecentActionAt: Nullable<String>.value("most_recent_action_at"),
                    phoneNumber: Nullable<String>.value("phone_number"),
                    product: MembershipProduct(
                        id: "id",
                        logoUrl: Nullable<String>.value("logo_url"),
                        title: "title"
                    ),
                    productId: "product_id",
                    promoCodeId: Nullable<String>.value("promo_code_id"),
                    renewalPrice: Nullable<Money>.value(Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    )),
                    scheduledVariantId: Nullable<String>.value("scheduled_variant_id"),
                    splitPayCurrentPayments: Nullable<Int>.value(1),
                    splitPayRequiredPayments: Nullable<Int>.value(1),
                    status: MembershipStatus.trialing,
                    topUpEligible: true,
                    updatedAt: "updated_at",
                    userId: Nullable<String>.value("user_id"),
                    variantId: "variant_id"
                )
            ],
            pageInfo: ListMembershipsResponsePageInfo(
                endCursor: Nullable<String>.value("end_cursor"),
                hasNextPage: true,
                hasPreviousPage: true,
                startCursor: Nullable<String>.value("start_cursor"),
                totalCount: Nullable<Int>.value(1),
                totalCountCapped: true
            )
        )
        let response = try await client.memberships.list(requestOptions: RequestOptions(additionalHeaders: stub.headers))
        try #require(response == expectedResponse)
    }

    @Test func create1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "account": {
                    "banner_image_url": "banner_image_url",
                    "id": "biz_xxxxxxxxxxxxxx",
                    "logo_url": "https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx",
                    "route": "shine-time-auto-detailing",
                    "title": "Shine Time Auto Detailing"
                  },
                  "affiliate": {
                    "applies_to_payments": "first_payment",
                    "commission_amount": {
                      "amount": "-1234.56",
                      "currency": "usd",
                      "decimals": 2,
                      "display_decimals": 2
                    },
                    "commission_percentage": 1.1,
                    "commission_source": "custom",
                    "commission_type": "flat_fee",
                    "enabled": true,
                    "id": "id",
                    "user_id": "user_id"
                  },
                  "billing_period_days": 30,
                  "cancel_at_period_end": false,
                  "cancel_discount": {
                    "code": "code",
                    "discounted_payments": 1,
                    "discounted_renewal_price": {
                      "amount": "-1234.56",
                      "currency": "usd",
                      "decimals": 2,
                      "display_decimals": 2
                    },
                    "percentage": 1,
                    "promo_code_id": "promo_code_id",
                    "renewal_price": {
                      "amount": "-1234.56",
                      "currency": "usd",
                      "decimals": 2,
                      "display_decimals": 2
                    }
                  },
                  "cancel_option": "too_expensive",
                  "canceled_at": "2026-01-01T12:00:00.000Z",
                  "cancellation_reason": "Too expensive",
                  "cancels_at": "cancels_at",
                  "collection_method": "charge_automatically",
                  "created_at": "2026-01-01T12:00:00.000Z",
                  "current_period_end": "2026-01-01T12:00:00.000Z",
                  "current_period_start": "2026-01-01T12:00:00.000Z",
                  "expires_at": "2026-01-01T12:00:00.000Z",
                  "external_accounts": [
                    {
                      "external_id": "7012345678",
                      "platform": "discord",
                      "username": "telegram_username1"
                    }
                  ],
                  "feedback_option": {
                    "label": "The wash club costs more than I can spend"
                  },
                  "id": "mem_xxxxxxxxxxxxxx",
                  "initial_price": {
                    "amount": "-1234.56",
                    "currency": "usd",
                    "decimals": 2,
                    "display_decimals": 2
                  },
                  "latest_variant_change": {
                    "created_at": "2026-01-01T12:00:00.000Z",
                    "payment_id": "pay_xxxxxxxxxxxxxx",
                    "status": "pending",
                    "variant_id": "plan_xxxxxxxxxxxxxx"
                  },
                  "license_key": "WHOP-XXXX-XXXX-XXXX",
                  "manage_url": "https://whop.com/billing/manage/mber_xxxxxxxxxxxxxx",
                  "member": {
                    "access_level": "no_access",
                    "last_accessed_at": "2026-01-01T12:00:00.000Z",
                    "position": 1767268800000
                  },
                  "member_id": "mber_xxxxxxxxxxxxxx",
                  "metadata": {
                    "seat": "1"
                  },
                  "most_recent_action": "canceled_on",
                  "most_recent_action_at": "2026-01-01T12:00:00.000Z",
                  "phone_number": "+xxxxxxxxxxx",
                  "product": {
                    "id": "prod_xxxxxxxxxxxxxx",
                    "logo_url": "https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx",
                    "title": "Ceramic Coating Package"
                  },
                  "product_id": "prod_xxxxxxxxxxxxxx",
                  "promo_code_id": "promo_xxxxxxxxxxxxxx",
                  "renewal_price": {
                    "amount": "-1234.56",
                    "currency": "usd",
                    "decimals": 2,
                    "display_decimals": 2
                  },
                  "scheduled_variant_id": "scheduled_variant_id",
                  "split_pay_current_payments": 1,
                  "split_pay_required_payments": 1,
                  "status": "trialing",
                  "top_up_eligible": false,
                  "updated_at": "2026-01-01T12:00:00.000Z",
                  "user_id": "user_xxxxxxxxxxxxxx",
                  "variant_id": "plan_xxxxxxxxxxxxxx"
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = Membership(
            account: StorefrontAccount(
                bannerImageUrl: Nullable<String>.value("banner_image_url"),
                id: "biz_xxxxxxxxxxxxxx",
                logoUrl: Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"),
                route: "shine-time-auto-detailing",
                title: "Shine Time Auto Detailing"
            ),
            affiliate: Nullable<MembershipAffiliate>.value(MembershipAffiliate(
                appliesToPayments: MembershipAffiliateAppliesToPayments.firstPayment,
                commissionAmount: Nullable<Money>.value(Money(
                    amount: "-1234.56",
                    currency: "usd",
                    decimals: 2,
                    displayDecimals: 2
                )),
                commissionPercentage: Nullable<Double>.value(1.1),
                commissionSource: MembershipAffiliateCommissionSource.custom,
                commissionType: MembershipAffiliateCommissionType.flatFee,
                enabled: true,
                id: "id",
                userId: "user_id"
            )),
            billingPeriodDays: Nullable<Int>.value(30),
            cancelAtPeriodEnd: false,
            cancelDiscount: Nullable<MembershipCancelDiscount>.value(MembershipCancelDiscount(
                code: "code",
                discountedPayments: Nullable<Int>.value(1),
                discountedRenewalPrice: Money(
                    amount: "-1234.56",
                    currency: "usd",
                    decimals: 2,
                    displayDecimals: 2
                ),
                percentage: Nullable<Int>.value(1),
                promoCodeId: "promo_code_id",
                renewalPrice: Money(
                    amount: "-1234.56",
                    currency: "usd",
                    decimals: 2,
                    displayDecimals: 2
                )
            )),
            cancelOption: Nullable<MembershipCancelOption>.value(MembershipCancelOption.tooExpensive),
            canceledAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            cancellationReason: Nullable<String>.value("Too expensive"),
            cancelsAt: Nullable<String>.value("cancels_at"),
            collectionMethod: Nullable<MembershipCollectionMethod>.value(MembershipCollectionMethod.chargeAutomatically),
            createdAt: "2026-01-01T12:00:00.000Z",
            currentPeriodEnd: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            currentPeriodStart: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            expiresAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            externalAccounts: Nullable<[MembershipExternalAccount]>.value([
                MembershipExternalAccount(
                    externalId: "7012345678",
                    platform: MembershipExternalAccountPlatform.discord,
                    username: Nullable<String>.value("telegram_username1")
                )
            ]),
            feedbackOption: Nullable<MembershipFeedbackOption>.value(MembershipFeedbackOption(
                label: "The wash club costs more than I can spend"
            )),
            id: "mem_xxxxxxxxxxxxxx",
            initialPrice: Money(
                amount: "-1234.56",
                currency: "usd",
                decimals: 2,
                displayDecimals: 2
            ),
            latestVariantChange: Nullable<LatestMembershipVariantChange>.value(LatestMembershipVariantChange(
                createdAt: "2026-01-01T12:00:00.000Z",
                paymentId: "pay_xxxxxxxxxxxxxx",
                status: LatestMembershipVariantChangeStatus.pending,
                variantId: "plan_xxxxxxxxxxxxxx"
            )),
            licenseKey: Nullable<String>.value("WHOP-XXXX-XXXX-XXXX"),
            manageUrl: Nullable<String>.value("https://whop.com/billing/manage/mber_xxxxxxxxxxxxxx"),
            member: Nullable<MembershipMember>.value(MembershipMember(
                accessLevel: MembershipMemberAccessLevel.noAccess,
                lastAccessedAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
                position: Nullable<Double>.value(1767268800000)
            )),
            memberId: Nullable<String>.value("mber_xxxxxxxxxxxxxx"),
            metadata: [
                "seat": JSONValue.string("1")
            ],
            mostRecentAction: Nullable<MembershipMostRecentAction>.value(MembershipMostRecentAction.canceledOn),
            mostRecentActionAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            phoneNumber: Nullable<String>.value("+xxxxxxxxxxx"),
            product: MembershipProduct(
                id: "prod_xxxxxxxxxxxxxx",
                logoUrl: Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"),
                title: "Ceramic Coating Package"
            ),
            productId: "prod_xxxxxxxxxxxxxx",
            promoCodeId: Nullable<String>.value("promo_xxxxxxxxxxxxxx"),
            renewalPrice: Nullable<Money>.value(Money(
                amount: "-1234.56",
                currency: "usd",
                decimals: 2,
                displayDecimals: 2
            )),
            scheduledVariantId: Nullable<String>.value("scheduled_variant_id"),
            splitPayCurrentPayments: Nullable<Int>.value(1),
            splitPayRequiredPayments: Nullable<Int>.value(1),
            status: MembershipStatus.trialing,
            topUpEligible: false,
            updatedAt: "2026-01-01T12:00:00.000Z",
            userId: Nullable<String>.value("user_xxxxxxxxxxxxxx"),
            variantId: "plan_xxxxxxxxxxxxxx"
        )
        let response = try await client.memberships.create(
            request: .init(
                userId: "user_xxxxxxxxxxxxxx",
                variantId: "plan_xxxxxxxxxxxxxx"
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func create2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "account": {
                    "banner_image_url": "banner_image_url",
                    "id": "id",
                    "logo_url": "logo_url",
                    "route": "route",
                    "title": "title"
                  },
                  "affiliate": {
                    "applies_to_payments": "first_payment",
                    "commission_amount": {
                      "amount": "amount",
                      "currency": "currency",
                      "decimals": 1,
                      "display_decimals": 1
                    },
                    "commission_percentage": 1.1,
                    "commission_source": "custom",
                    "commission_type": "flat_fee",
                    "enabled": true,
                    "id": "id",
                    "user_id": "user_id"
                  },
                  "billing_period_days": 1,
                  "cancel_at_period_end": true,
                  "cancel_discount": {
                    "code": "code",
                    "discounted_payments": 1,
                    "discounted_renewal_price": {
                      "amount": "amount",
                      "currency": "currency",
                      "decimals": 1,
                      "display_decimals": 1
                    },
                    "percentage": 1,
                    "promo_code_id": "promo_code_id",
                    "renewal_price": {
                      "amount": "amount",
                      "currency": "currency",
                      "decimals": 1,
                      "display_decimals": 1
                    }
                  },
                  "cancel_option": "too_expensive",
                  "canceled_at": "canceled_at",
                  "cancellation_reason": "cancellation_reason",
                  "cancels_at": "cancels_at",
                  "collection_method": "charge_automatically",
                  "created_at": "created_at",
                  "current_period_end": "current_period_end",
                  "current_period_start": "current_period_start",
                  "expires_at": "expires_at",
                  "external_accounts": [
                    {
                      "external_id": "external_id",
                      "platform": "discord",
                      "username": "username"
                    },
                    {
                      "external_id": "external_id",
                      "platform": "discord",
                      "username": "username"
                    }
                  ],
                  "feedback_option": {
                    "label": "label"
                  },
                  "id": "id",
                  "initial_price": {
                    "amount": "amount",
                    "currency": "currency",
                    "decimals": 1,
                    "display_decimals": 1
                  },
                  "latest_variant_change": {
                    "created_at": "created_at",
                    "payment_id": "payment_id",
                    "status": "pending",
                    "variant_id": "variant_id"
                  },
                  "license_key": "license_key",
                  "manage_url": "manage_url",
                  "member": {
                    "access_level": "no_access",
                    "last_accessed_at": "last_accessed_at",
                    "position": 1.1
                  },
                  "member_id": "member_id",
                  "metadata": {
                    "metadata": {
                      "key": "value"
                    }
                  },
                  "most_recent_action": "canceled_on",
                  "most_recent_action_at": "most_recent_action_at",
                  "phone_number": "phone_number",
                  "product": {
                    "id": "id",
                    "logo_url": "logo_url",
                    "title": "title"
                  },
                  "product_id": "product_id",
                  "promo_code_id": "promo_code_id",
                  "renewal_price": {
                    "amount": "amount",
                    "currency": "currency",
                    "decimals": 1,
                    "display_decimals": 1
                  },
                  "scheduled_variant_id": "scheduled_variant_id",
                  "split_pay_current_payments": 1,
                  "split_pay_required_payments": 1,
                  "status": "trialing",
                  "top_up_eligible": true,
                  "updated_at": "updated_at",
                  "user_id": "user_id",
                  "variant_id": "variant_id"
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = Membership(
            account: StorefrontAccount(
                bannerImageUrl: Nullable<String>.value("banner_image_url"),
                id: "id",
                logoUrl: Nullable<String>.value("logo_url"),
                route: "route",
                title: "title"
            ),
            affiliate: Nullable<MembershipAffiliate>.value(MembershipAffiliate(
                appliesToPayments: MembershipAffiliateAppliesToPayments.firstPayment,
                commissionAmount: Nullable<Money>.value(Money(
                    amount: "amount",
                    currency: "currency",
                    decimals: 1,
                    displayDecimals: 1
                )),
                commissionPercentage: Nullable<Double>.value(1.1),
                commissionSource: MembershipAffiliateCommissionSource.custom,
                commissionType: MembershipAffiliateCommissionType.flatFee,
                enabled: true,
                id: "id",
                userId: "user_id"
            )),
            billingPeriodDays: Nullable<Int>.value(1),
            cancelAtPeriodEnd: true,
            cancelDiscount: Nullable<MembershipCancelDiscount>.value(MembershipCancelDiscount(
                code: "code",
                discountedPayments: Nullable<Int>.value(1),
                discountedRenewalPrice: Money(
                    amount: "amount",
                    currency: "currency",
                    decimals: 1,
                    displayDecimals: 1
                ),
                percentage: Nullable<Int>.value(1),
                promoCodeId: "promo_code_id",
                renewalPrice: Money(
                    amount: "amount",
                    currency: "currency",
                    decimals: 1,
                    displayDecimals: 1
                )
            )),
            cancelOption: Nullable<MembershipCancelOption>.value(MembershipCancelOption.tooExpensive),
            canceledAt: Nullable<String>.value("canceled_at"),
            cancellationReason: Nullable<String>.value("cancellation_reason"),
            cancelsAt: Nullable<String>.value("cancels_at"),
            collectionMethod: Nullable<MembershipCollectionMethod>.value(MembershipCollectionMethod.chargeAutomatically),
            createdAt: "created_at",
            currentPeriodEnd: Nullable<String>.value("current_period_end"),
            currentPeriodStart: Nullable<String>.value("current_period_start"),
            expiresAt: Nullable<String>.value("expires_at"),
            externalAccounts: Nullable<[MembershipExternalAccount]>.value([
                MembershipExternalAccount(
                    externalId: "external_id",
                    platform: MembershipExternalAccountPlatform.discord,
                    username: Nullable<String>.value("username")
                ),
                MembershipExternalAccount(
                    externalId: "external_id",
                    platform: MembershipExternalAccountPlatform.discord,
                    username: Nullable<String>.value("username")
                )
            ]),
            feedbackOption: Nullable<MembershipFeedbackOption>.value(MembershipFeedbackOption(
                label: "label"
            )),
            id: "id",
            initialPrice: Money(
                amount: "amount",
                currency: "currency",
                decimals: 1,
                displayDecimals: 1
            ),
            latestVariantChange: Nullable<LatestMembershipVariantChange>.value(LatestMembershipVariantChange(
                createdAt: "created_at",
                paymentId: "payment_id",
                status: LatestMembershipVariantChangeStatus.pending,
                variantId: "variant_id"
            )),
            licenseKey: Nullable<String>.value("license_key"),
            manageUrl: Nullable<String>.value("manage_url"),
            member: Nullable<MembershipMember>.value(MembershipMember(
                accessLevel: MembershipMemberAccessLevel.noAccess,
                lastAccessedAt: Nullable<String>.value("last_accessed_at"),
                position: Nullable<Double>.value(1.1)
            )),
            memberId: Nullable<String>.value("member_id"),
            metadata: [
                "metadata": JSONValue.object(
                    [
                        "key": JSONValue.string("value")
                    ]
                )
            ],
            mostRecentAction: Nullable<MembershipMostRecentAction>.value(MembershipMostRecentAction.canceledOn),
            mostRecentActionAt: Nullable<String>.value("most_recent_action_at"),
            phoneNumber: Nullable<String>.value("phone_number"),
            product: MembershipProduct(
                id: "id",
                logoUrl: Nullable<String>.value("logo_url"),
                title: "title"
            ),
            productId: "product_id",
            promoCodeId: Nullable<String>.value("promo_code_id"),
            renewalPrice: Nullable<Money>.value(Money(
                amount: "amount",
                currency: "currency",
                decimals: 1,
                displayDecimals: 1
            )),
            scheduledVariantId: Nullable<String>.value("scheduled_variant_id"),
            splitPayCurrentPayments: Nullable<Int>.value(1),
            splitPayRequiredPayments: Nullable<Int>.value(1),
            status: MembershipStatus.trialing,
            topUpEligible: true,
            updatedAt: "updated_at",
            userId: Nullable<String>.value("user_id"),
            variantId: "variant_id"
        )
        let response = try await client.memberships.create(
            request: .init(
                userId: "user_id",
                variantId: "variant_id"
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func invite1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "invitation_sent": true
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = InviteMembershipsResponse(
            invitationSent: true
        )
        let response = try await client.memberships.invite(
            request: .init(variantId: "plan_xxxxxxxxxxxxxx"),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func invite2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "invitation_sent": true
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = InviteMembershipsResponse(
            invitationSent: true
        )
        let response = try await client.memberships.invite(
            request: .init(variantId: "variant_id"),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func retrieve1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "account": {
                    "banner_image_url": "banner_image_url",
                    "id": "biz_xxxxxxxxxxxxxx",
                    "logo_url": "https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx",
                    "route": "shine-time-auto-detailing",
                    "title": "Shine Time Auto Detailing"
                  },
                  "affiliate": {
                    "applies_to_payments": "first_payment",
                    "commission_amount": {
                      "amount": "-1234.56",
                      "currency": "usd",
                      "decimals": 2,
                      "display_decimals": 2
                    },
                    "commission_percentage": 1.1,
                    "commission_source": "custom",
                    "commission_type": "flat_fee",
                    "enabled": true,
                    "id": "id",
                    "user_id": "user_id"
                  },
                  "billing_period_days": 30,
                  "cancel_at_period_end": false,
                  "cancel_discount": {
                    "code": "code",
                    "discounted_payments": 1,
                    "discounted_renewal_price": {
                      "amount": "-1234.56",
                      "currency": "usd",
                      "decimals": 2,
                      "display_decimals": 2
                    },
                    "percentage": 1,
                    "promo_code_id": "promo_code_id",
                    "renewal_price": {
                      "amount": "-1234.56",
                      "currency": "usd",
                      "decimals": 2,
                      "display_decimals": 2
                    }
                  },
                  "cancel_option": "too_expensive",
                  "canceled_at": "2026-01-01T12:00:00.000Z",
                  "cancellation_reason": "Too expensive",
                  "cancels_at": "cancels_at",
                  "collection_method": "charge_automatically",
                  "created_at": "2026-01-01T12:00:00.000Z",
                  "current_period_end": "2026-01-01T12:00:00.000Z",
                  "current_period_start": "2026-01-01T12:00:00.000Z",
                  "expires_at": "2026-01-01T12:00:00.000Z",
                  "external_accounts": [
                    {
                      "external_id": "7012345678",
                      "platform": "discord",
                      "username": "telegram_username1"
                    }
                  ],
                  "feedback_option": {
                    "label": "The wash club costs more than I can spend"
                  },
                  "id": "mem_xxxxxxxxxxxxxx",
                  "initial_price": {
                    "amount": "-1234.56",
                    "currency": "usd",
                    "decimals": 2,
                    "display_decimals": 2
                  },
                  "latest_variant_change": {
                    "created_at": "2026-01-01T12:00:00.000Z",
                    "payment_id": "pay_xxxxxxxxxxxxxx",
                    "status": "pending",
                    "variant_id": "plan_xxxxxxxxxxxxxx"
                  },
                  "license_key": "WHOP-XXXX-XXXX-XXXX",
                  "manage_url": "https://whop.com/billing/manage/mber_xxxxxxxxxxxxxx",
                  "member": {
                    "access_level": "no_access",
                    "last_accessed_at": "2026-01-01T12:00:00.000Z",
                    "position": 1767268800000
                  },
                  "member_id": "mber_xxxxxxxxxxxxxx",
                  "metadata": {
                    "seat": "1"
                  },
                  "most_recent_action": "canceled_on",
                  "most_recent_action_at": "2026-01-01T12:00:00.000Z",
                  "phone_number": "+xxxxxxxxxxx",
                  "product": {
                    "id": "prod_xxxxxxxxxxxxxx",
                    "logo_url": "https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx",
                    "title": "Ceramic Coating Package"
                  },
                  "product_id": "prod_xxxxxxxxxxxxxx",
                  "promo_code_id": "promo_xxxxxxxxxxxxxx",
                  "renewal_price": {
                    "amount": "-1234.56",
                    "currency": "usd",
                    "decimals": 2,
                    "display_decimals": 2
                  },
                  "scheduled_variant_id": "scheduled_variant_id",
                  "split_pay_current_payments": 1,
                  "split_pay_required_payments": 1,
                  "status": "trialing",
                  "top_up_eligible": false,
                  "updated_at": "2026-01-01T12:00:00.000Z",
                  "user_id": "user_xxxxxxxxxxxxxx",
                  "variant_id": "plan_xxxxxxxxxxxxxx"
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = Membership(
            account: StorefrontAccount(
                bannerImageUrl: Nullable<String>.value("banner_image_url"),
                id: "biz_xxxxxxxxxxxxxx",
                logoUrl: Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"),
                route: "shine-time-auto-detailing",
                title: "Shine Time Auto Detailing"
            ),
            affiliate: Nullable<MembershipAffiliate>.value(MembershipAffiliate(
                appliesToPayments: MembershipAffiliateAppliesToPayments.firstPayment,
                commissionAmount: Nullable<Money>.value(Money(
                    amount: "-1234.56",
                    currency: "usd",
                    decimals: 2,
                    displayDecimals: 2
                )),
                commissionPercentage: Nullable<Double>.value(1.1),
                commissionSource: MembershipAffiliateCommissionSource.custom,
                commissionType: MembershipAffiliateCommissionType.flatFee,
                enabled: true,
                id: "id",
                userId: "user_id"
            )),
            billingPeriodDays: Nullable<Int>.value(30),
            cancelAtPeriodEnd: false,
            cancelDiscount: Nullable<MembershipCancelDiscount>.value(MembershipCancelDiscount(
                code: "code",
                discountedPayments: Nullable<Int>.value(1),
                discountedRenewalPrice: Money(
                    amount: "-1234.56",
                    currency: "usd",
                    decimals: 2,
                    displayDecimals: 2
                ),
                percentage: Nullable<Int>.value(1),
                promoCodeId: "promo_code_id",
                renewalPrice: Money(
                    amount: "-1234.56",
                    currency: "usd",
                    decimals: 2,
                    displayDecimals: 2
                )
            )),
            cancelOption: Nullable<MembershipCancelOption>.value(MembershipCancelOption.tooExpensive),
            canceledAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            cancellationReason: Nullable<String>.value("Too expensive"),
            cancelsAt: Nullable<String>.value("cancels_at"),
            collectionMethod: Nullable<MembershipCollectionMethod>.value(MembershipCollectionMethod.chargeAutomatically),
            createdAt: "2026-01-01T12:00:00.000Z",
            currentPeriodEnd: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            currentPeriodStart: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            expiresAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            externalAccounts: Nullable<[MembershipExternalAccount]>.value([
                MembershipExternalAccount(
                    externalId: "7012345678",
                    platform: MembershipExternalAccountPlatform.discord,
                    username: Nullable<String>.value("telegram_username1")
                )
            ]),
            feedbackOption: Nullable<MembershipFeedbackOption>.value(MembershipFeedbackOption(
                label: "The wash club costs more than I can spend"
            )),
            id: "mem_xxxxxxxxxxxxxx",
            initialPrice: Money(
                amount: "-1234.56",
                currency: "usd",
                decimals: 2,
                displayDecimals: 2
            ),
            latestVariantChange: Nullable<LatestMembershipVariantChange>.value(LatestMembershipVariantChange(
                createdAt: "2026-01-01T12:00:00.000Z",
                paymentId: "pay_xxxxxxxxxxxxxx",
                status: LatestMembershipVariantChangeStatus.pending,
                variantId: "plan_xxxxxxxxxxxxxx"
            )),
            licenseKey: Nullable<String>.value("WHOP-XXXX-XXXX-XXXX"),
            manageUrl: Nullable<String>.value("https://whop.com/billing/manage/mber_xxxxxxxxxxxxxx"),
            member: Nullable<MembershipMember>.value(MembershipMember(
                accessLevel: MembershipMemberAccessLevel.noAccess,
                lastAccessedAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
                position: Nullable<Double>.value(1767268800000)
            )),
            memberId: Nullable<String>.value("mber_xxxxxxxxxxxxxx"),
            metadata: [
                "seat": JSONValue.string("1")
            ],
            mostRecentAction: Nullable<MembershipMostRecentAction>.value(MembershipMostRecentAction.canceledOn),
            mostRecentActionAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            phoneNumber: Nullable<String>.value("+xxxxxxxxxxx"),
            product: MembershipProduct(
                id: "prod_xxxxxxxxxxxxxx",
                logoUrl: Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"),
                title: "Ceramic Coating Package"
            ),
            productId: "prod_xxxxxxxxxxxxxx",
            promoCodeId: Nullable<String>.value("promo_xxxxxxxxxxxxxx"),
            renewalPrice: Nullable<Money>.value(Money(
                amount: "-1234.56",
                currency: "usd",
                decimals: 2,
                displayDecimals: 2
            )),
            scheduledVariantId: Nullable<String>.value("scheduled_variant_id"),
            splitPayCurrentPayments: Nullable<Int>.value(1),
            splitPayRequiredPayments: Nullable<Int>.value(1),
            status: MembershipStatus.trialing,
            topUpEligible: false,
            updatedAt: "2026-01-01T12:00:00.000Z",
            userId: Nullable<String>.value("user_xxxxxxxxxxxxxx"),
            variantId: "plan_xxxxxxxxxxxxxx"
        )
        let response = try await client.memberships.retrieve(
            id: "id",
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
                  "account": {
                    "banner_image_url": "banner_image_url",
                    "id": "id",
                    "logo_url": "logo_url",
                    "route": "route",
                    "title": "title"
                  },
                  "affiliate": {
                    "applies_to_payments": "first_payment",
                    "commission_amount": {
                      "amount": "amount",
                      "currency": "currency",
                      "decimals": 1,
                      "display_decimals": 1
                    },
                    "commission_percentage": 1.1,
                    "commission_source": "custom",
                    "commission_type": "flat_fee",
                    "enabled": true,
                    "id": "id",
                    "user_id": "user_id"
                  },
                  "billing_period_days": 1,
                  "cancel_at_period_end": true,
                  "cancel_discount": {
                    "code": "code",
                    "discounted_payments": 1,
                    "discounted_renewal_price": {
                      "amount": "amount",
                      "currency": "currency",
                      "decimals": 1,
                      "display_decimals": 1
                    },
                    "percentage": 1,
                    "promo_code_id": "promo_code_id",
                    "renewal_price": {
                      "amount": "amount",
                      "currency": "currency",
                      "decimals": 1,
                      "display_decimals": 1
                    }
                  },
                  "cancel_option": "too_expensive",
                  "canceled_at": "canceled_at",
                  "cancellation_reason": "cancellation_reason",
                  "cancels_at": "cancels_at",
                  "collection_method": "charge_automatically",
                  "created_at": "created_at",
                  "current_period_end": "current_period_end",
                  "current_period_start": "current_period_start",
                  "expires_at": "expires_at",
                  "external_accounts": [
                    {
                      "external_id": "external_id",
                      "platform": "discord",
                      "username": "username"
                    },
                    {
                      "external_id": "external_id",
                      "platform": "discord",
                      "username": "username"
                    }
                  ],
                  "feedback_option": {
                    "label": "label"
                  },
                  "id": "id",
                  "initial_price": {
                    "amount": "amount",
                    "currency": "currency",
                    "decimals": 1,
                    "display_decimals": 1
                  },
                  "latest_variant_change": {
                    "created_at": "created_at",
                    "payment_id": "payment_id",
                    "status": "pending",
                    "variant_id": "variant_id"
                  },
                  "license_key": "license_key",
                  "manage_url": "manage_url",
                  "member": {
                    "access_level": "no_access",
                    "last_accessed_at": "last_accessed_at",
                    "position": 1.1
                  },
                  "member_id": "member_id",
                  "metadata": {
                    "metadata": {
                      "key": "value"
                    }
                  },
                  "most_recent_action": "canceled_on",
                  "most_recent_action_at": "most_recent_action_at",
                  "phone_number": "phone_number",
                  "product": {
                    "id": "id",
                    "logo_url": "logo_url",
                    "title": "title"
                  },
                  "product_id": "product_id",
                  "promo_code_id": "promo_code_id",
                  "renewal_price": {
                    "amount": "amount",
                    "currency": "currency",
                    "decimals": 1,
                    "display_decimals": 1
                  },
                  "scheduled_variant_id": "scheduled_variant_id",
                  "split_pay_current_payments": 1,
                  "split_pay_required_payments": 1,
                  "status": "trialing",
                  "top_up_eligible": true,
                  "updated_at": "updated_at",
                  "user_id": "user_id",
                  "variant_id": "variant_id"
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = Membership(
            account: StorefrontAccount(
                bannerImageUrl: Nullable<String>.value("banner_image_url"),
                id: "id",
                logoUrl: Nullable<String>.value("logo_url"),
                route: "route",
                title: "title"
            ),
            affiliate: Nullable<MembershipAffiliate>.value(MembershipAffiliate(
                appliesToPayments: MembershipAffiliateAppliesToPayments.firstPayment,
                commissionAmount: Nullable<Money>.value(Money(
                    amount: "amount",
                    currency: "currency",
                    decimals: 1,
                    displayDecimals: 1
                )),
                commissionPercentage: Nullable<Double>.value(1.1),
                commissionSource: MembershipAffiliateCommissionSource.custom,
                commissionType: MembershipAffiliateCommissionType.flatFee,
                enabled: true,
                id: "id",
                userId: "user_id"
            )),
            billingPeriodDays: Nullable<Int>.value(1),
            cancelAtPeriodEnd: true,
            cancelDiscount: Nullable<MembershipCancelDiscount>.value(MembershipCancelDiscount(
                code: "code",
                discountedPayments: Nullable<Int>.value(1),
                discountedRenewalPrice: Money(
                    amount: "amount",
                    currency: "currency",
                    decimals: 1,
                    displayDecimals: 1
                ),
                percentage: Nullable<Int>.value(1),
                promoCodeId: "promo_code_id",
                renewalPrice: Money(
                    amount: "amount",
                    currency: "currency",
                    decimals: 1,
                    displayDecimals: 1
                )
            )),
            cancelOption: Nullable<MembershipCancelOption>.value(MembershipCancelOption.tooExpensive),
            canceledAt: Nullable<String>.value("canceled_at"),
            cancellationReason: Nullable<String>.value("cancellation_reason"),
            cancelsAt: Nullable<String>.value("cancels_at"),
            collectionMethod: Nullable<MembershipCollectionMethod>.value(MembershipCollectionMethod.chargeAutomatically),
            createdAt: "created_at",
            currentPeriodEnd: Nullable<String>.value("current_period_end"),
            currentPeriodStart: Nullable<String>.value("current_period_start"),
            expiresAt: Nullable<String>.value("expires_at"),
            externalAccounts: Nullable<[MembershipExternalAccount]>.value([
                MembershipExternalAccount(
                    externalId: "external_id",
                    platform: MembershipExternalAccountPlatform.discord,
                    username: Nullable<String>.value("username")
                ),
                MembershipExternalAccount(
                    externalId: "external_id",
                    platform: MembershipExternalAccountPlatform.discord,
                    username: Nullable<String>.value("username")
                )
            ]),
            feedbackOption: Nullable<MembershipFeedbackOption>.value(MembershipFeedbackOption(
                label: "label"
            )),
            id: "id",
            initialPrice: Money(
                amount: "amount",
                currency: "currency",
                decimals: 1,
                displayDecimals: 1
            ),
            latestVariantChange: Nullable<LatestMembershipVariantChange>.value(LatestMembershipVariantChange(
                createdAt: "created_at",
                paymentId: "payment_id",
                status: LatestMembershipVariantChangeStatus.pending,
                variantId: "variant_id"
            )),
            licenseKey: Nullable<String>.value("license_key"),
            manageUrl: Nullable<String>.value("manage_url"),
            member: Nullable<MembershipMember>.value(MembershipMember(
                accessLevel: MembershipMemberAccessLevel.noAccess,
                lastAccessedAt: Nullable<String>.value("last_accessed_at"),
                position: Nullable<Double>.value(1.1)
            )),
            memberId: Nullable<String>.value("member_id"),
            metadata: [
                "metadata": JSONValue.object(
                    [
                        "key": JSONValue.string("value")
                    ]
                )
            ],
            mostRecentAction: Nullable<MembershipMostRecentAction>.value(MembershipMostRecentAction.canceledOn),
            mostRecentActionAt: Nullable<String>.value("most_recent_action_at"),
            phoneNumber: Nullable<String>.value("phone_number"),
            product: MembershipProduct(
                id: "id",
                logoUrl: Nullable<String>.value("logo_url"),
                title: "title"
            ),
            productId: "product_id",
            promoCodeId: Nullable<String>.value("promo_code_id"),
            renewalPrice: Nullable<Money>.value(Money(
                amount: "amount",
                currency: "currency",
                decimals: 1,
                displayDecimals: 1
            )),
            scheduledVariantId: Nullable<String>.value("scheduled_variant_id"),
            splitPayCurrentPayments: Nullable<Int>.value(1),
            splitPayRequiredPayments: Nullable<Int>.value(1),
            status: MembershipStatus.trialing,
            topUpEligible: true,
            updatedAt: "updated_at",
            userId: Nullable<String>.value("user_id"),
            variantId: "variant_id"
        )
        let response = try await client.memberships.retrieve(
            id: "id",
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
                  "account": {
                    "banner_image_url": "banner_image_url",
                    "id": "biz_xxxxxxxxxxxxxx",
                    "logo_url": "https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx",
                    "route": "shine-time-auto-detailing",
                    "title": "Shine Time Auto Detailing"
                  },
                  "affiliate": {
                    "applies_to_payments": "first_payment",
                    "commission_amount": {
                      "amount": "-1234.56",
                      "currency": "usd",
                      "decimals": 2,
                      "display_decimals": 2
                    },
                    "commission_percentage": 1.1,
                    "commission_source": "custom",
                    "commission_type": "flat_fee",
                    "enabled": true,
                    "id": "id",
                    "user_id": "user_id"
                  },
                  "billing_period_days": 30,
                  "cancel_at_period_end": false,
                  "cancel_discount": {
                    "code": "code",
                    "discounted_payments": 1,
                    "discounted_renewal_price": {
                      "amount": "-1234.56",
                      "currency": "usd",
                      "decimals": 2,
                      "display_decimals": 2
                    },
                    "percentage": 1,
                    "promo_code_id": "promo_code_id",
                    "renewal_price": {
                      "amount": "-1234.56",
                      "currency": "usd",
                      "decimals": 2,
                      "display_decimals": 2
                    }
                  },
                  "cancel_option": "too_expensive",
                  "canceled_at": "2026-01-01T12:00:00.000Z",
                  "cancellation_reason": "Too expensive",
                  "cancels_at": "cancels_at",
                  "collection_method": "charge_automatically",
                  "created_at": "2026-01-01T12:00:00.000Z",
                  "current_period_end": "2026-01-01T12:00:00.000Z",
                  "current_period_start": "2026-01-01T12:00:00.000Z",
                  "expires_at": "2026-01-01T12:00:00.000Z",
                  "external_accounts": [
                    {
                      "external_id": "7012345678",
                      "platform": "discord",
                      "username": "telegram_username1"
                    }
                  ],
                  "feedback_option": {
                    "label": "The wash club costs more than I can spend"
                  },
                  "id": "mem_xxxxxxxxxxxxxx",
                  "initial_price": {
                    "amount": "-1234.56",
                    "currency": "usd",
                    "decimals": 2,
                    "display_decimals": 2
                  },
                  "latest_variant_change": {
                    "created_at": "2026-01-01T12:00:00.000Z",
                    "payment_id": "pay_xxxxxxxxxxxxxx",
                    "status": "pending",
                    "variant_id": "plan_xxxxxxxxxxxxxx"
                  },
                  "license_key": "WHOP-XXXX-XXXX-XXXX",
                  "manage_url": "https://whop.com/billing/manage/mber_xxxxxxxxxxxxxx",
                  "member": {
                    "access_level": "no_access",
                    "last_accessed_at": "2026-01-01T12:00:00.000Z",
                    "position": 1767268800000
                  },
                  "member_id": "mber_xxxxxxxxxxxxxx",
                  "metadata": {
                    "seat": "1"
                  },
                  "most_recent_action": "canceled_on",
                  "most_recent_action_at": "2026-01-01T12:00:00.000Z",
                  "phone_number": "+xxxxxxxxxxx",
                  "product": {
                    "id": "prod_xxxxxxxxxxxxxx",
                    "logo_url": "https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx",
                    "title": "Ceramic Coating Package"
                  },
                  "product_id": "prod_xxxxxxxxxxxxxx",
                  "promo_code_id": "promo_xxxxxxxxxxxxxx",
                  "renewal_price": {
                    "amount": "-1234.56",
                    "currency": "usd",
                    "decimals": 2,
                    "display_decimals": 2
                  },
                  "scheduled_variant_id": "scheduled_variant_id",
                  "split_pay_current_payments": 1,
                  "split_pay_required_payments": 1,
                  "status": "trialing",
                  "top_up_eligible": false,
                  "updated_at": "2026-01-01T12:00:00.000Z",
                  "user_id": "user_xxxxxxxxxxxxxx",
                  "variant_id": "plan_xxxxxxxxxxxxxx"
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = Membership(
            account: StorefrontAccount(
                bannerImageUrl: Nullable<String>.value("banner_image_url"),
                id: "biz_xxxxxxxxxxxxxx",
                logoUrl: Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"),
                route: "shine-time-auto-detailing",
                title: "Shine Time Auto Detailing"
            ),
            affiliate: Nullable<MembershipAffiliate>.value(MembershipAffiliate(
                appliesToPayments: MembershipAffiliateAppliesToPayments.firstPayment,
                commissionAmount: Nullable<Money>.value(Money(
                    amount: "-1234.56",
                    currency: "usd",
                    decimals: 2,
                    displayDecimals: 2
                )),
                commissionPercentage: Nullable<Double>.value(1.1),
                commissionSource: MembershipAffiliateCommissionSource.custom,
                commissionType: MembershipAffiliateCommissionType.flatFee,
                enabled: true,
                id: "id",
                userId: "user_id"
            )),
            billingPeriodDays: Nullable<Int>.value(30),
            cancelAtPeriodEnd: false,
            cancelDiscount: Nullable<MembershipCancelDiscount>.value(MembershipCancelDiscount(
                code: "code",
                discountedPayments: Nullable<Int>.value(1),
                discountedRenewalPrice: Money(
                    amount: "-1234.56",
                    currency: "usd",
                    decimals: 2,
                    displayDecimals: 2
                ),
                percentage: Nullable<Int>.value(1),
                promoCodeId: "promo_code_id",
                renewalPrice: Money(
                    amount: "-1234.56",
                    currency: "usd",
                    decimals: 2,
                    displayDecimals: 2
                )
            )),
            cancelOption: Nullable<MembershipCancelOption>.value(MembershipCancelOption.tooExpensive),
            canceledAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            cancellationReason: Nullable<String>.value("Too expensive"),
            cancelsAt: Nullable<String>.value("cancels_at"),
            collectionMethod: Nullable<MembershipCollectionMethod>.value(MembershipCollectionMethod.chargeAutomatically),
            createdAt: "2026-01-01T12:00:00.000Z",
            currentPeriodEnd: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            currentPeriodStart: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            expiresAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            externalAccounts: Nullable<[MembershipExternalAccount]>.value([
                MembershipExternalAccount(
                    externalId: "7012345678",
                    platform: MembershipExternalAccountPlatform.discord,
                    username: Nullable<String>.value("telegram_username1")
                )
            ]),
            feedbackOption: Nullable<MembershipFeedbackOption>.value(MembershipFeedbackOption(
                label: "The wash club costs more than I can spend"
            )),
            id: "mem_xxxxxxxxxxxxxx",
            initialPrice: Money(
                amount: "-1234.56",
                currency: "usd",
                decimals: 2,
                displayDecimals: 2
            ),
            latestVariantChange: Nullable<LatestMembershipVariantChange>.value(LatestMembershipVariantChange(
                createdAt: "2026-01-01T12:00:00.000Z",
                paymentId: "pay_xxxxxxxxxxxxxx",
                status: LatestMembershipVariantChangeStatus.pending,
                variantId: "plan_xxxxxxxxxxxxxx"
            )),
            licenseKey: Nullable<String>.value("WHOP-XXXX-XXXX-XXXX"),
            manageUrl: Nullable<String>.value("https://whop.com/billing/manage/mber_xxxxxxxxxxxxxx"),
            member: Nullable<MembershipMember>.value(MembershipMember(
                accessLevel: MembershipMemberAccessLevel.noAccess,
                lastAccessedAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
                position: Nullable<Double>.value(1767268800000)
            )),
            memberId: Nullable<String>.value("mber_xxxxxxxxxxxxxx"),
            metadata: [
                "seat": JSONValue.string("1")
            ],
            mostRecentAction: Nullable<MembershipMostRecentAction>.value(MembershipMostRecentAction.canceledOn),
            mostRecentActionAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            phoneNumber: Nullable<String>.value("+xxxxxxxxxxx"),
            product: MembershipProduct(
                id: "prod_xxxxxxxxxxxxxx",
                logoUrl: Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"),
                title: "Ceramic Coating Package"
            ),
            productId: "prod_xxxxxxxxxxxxxx",
            promoCodeId: Nullable<String>.value("promo_xxxxxxxxxxxxxx"),
            renewalPrice: Nullable<Money>.value(Money(
                amount: "-1234.56",
                currency: "usd",
                decimals: 2,
                displayDecimals: 2
            )),
            scheduledVariantId: Nullable<String>.value("scheduled_variant_id"),
            splitPayCurrentPayments: Nullable<Int>.value(1),
            splitPayRequiredPayments: Nullable<Int>.value(1),
            status: MembershipStatus.trialing,
            topUpEligible: false,
            updatedAt: "2026-01-01T12:00:00.000Z",
            userId: Nullable<String>.value("user_xxxxxxxxxxxxxx"),
            variantId: "plan_xxxxxxxxxxxxxx"
        )
        let response = try await client.memberships.update(
            id: "id",
            request: .init(billingPeriodDays: 45),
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
                  "account": {
                    "banner_image_url": "banner_image_url",
                    "id": "biz_xxxxxxxxxxxxxx",
                    "logo_url": "https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx",
                    "route": "shine-time-auto-detailing",
                    "title": "Shine Time Auto Detailing"
                  },
                  "affiliate": {
                    "applies_to_payments": "first_payment",
                    "commission_amount": {
                      "amount": "-1234.56",
                      "currency": "usd",
                      "decimals": 2,
                      "display_decimals": 2
                    },
                    "commission_percentage": 1.1,
                    "commission_source": "custom",
                    "commission_type": "flat_fee",
                    "enabled": true,
                    "id": "id",
                    "user_id": "user_id"
                  },
                  "billing_period_days": 30,
                  "cancel_at_period_end": false,
                  "cancel_discount": {
                    "code": "code",
                    "discounted_payments": 1,
                    "discounted_renewal_price": {
                      "amount": "-1234.56",
                      "currency": "usd",
                      "decimals": 2,
                      "display_decimals": 2
                    },
                    "percentage": 1,
                    "promo_code_id": "promo_code_id",
                    "renewal_price": {
                      "amount": "-1234.56",
                      "currency": "usd",
                      "decimals": 2,
                      "display_decimals": 2
                    }
                  },
                  "cancel_option": "too_expensive",
                  "canceled_at": "2026-01-01T12:00:00.000Z",
                  "cancellation_reason": "Too expensive",
                  "cancels_at": "cancels_at",
                  "collection_method": "charge_automatically",
                  "created_at": "2026-01-01T12:00:00.000Z",
                  "current_period_end": "2026-01-01T12:00:00.000Z",
                  "current_period_start": "2026-01-01T12:00:00.000Z",
                  "expires_at": "2026-01-01T12:00:00.000Z",
                  "external_accounts": [
                    {
                      "external_id": "7012345678",
                      "platform": "discord",
                      "username": "telegram_username1"
                    }
                  ],
                  "feedback_option": {
                    "label": "The wash club costs more than I can spend"
                  },
                  "id": "mem_xxxxxxxxxxxxxx",
                  "initial_price": {
                    "amount": "-1234.56",
                    "currency": "usd",
                    "decimals": 2,
                    "display_decimals": 2
                  },
                  "latest_variant_change": {
                    "created_at": "2026-01-01T12:00:00.000Z",
                    "payment_id": "pay_xxxxxxxxxxxxxx",
                    "status": "pending",
                    "variant_id": "plan_xxxxxxxxxxxxxx"
                  },
                  "license_key": "WHOP-XXXX-XXXX-XXXX",
                  "manage_url": "https://whop.com/billing/manage/mber_xxxxxxxxxxxxxx",
                  "member": {
                    "access_level": "no_access",
                    "last_accessed_at": "2026-01-01T12:00:00.000Z",
                    "position": 1767268800000
                  },
                  "member_id": "mber_xxxxxxxxxxxxxx",
                  "metadata": {
                    "seat": "1"
                  },
                  "most_recent_action": "canceled_on",
                  "most_recent_action_at": "2026-01-01T12:00:00.000Z",
                  "phone_number": "+xxxxxxxxxxx",
                  "product": {
                    "id": "prod_xxxxxxxxxxxxxx",
                    "logo_url": "https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx",
                    "title": "Ceramic Coating Package"
                  },
                  "product_id": "prod_xxxxxxxxxxxxxx",
                  "promo_code_id": "promo_xxxxxxxxxxxxxx",
                  "renewal_price": {
                    "amount": "-1234.56",
                    "currency": "usd",
                    "decimals": 2,
                    "display_decimals": 2
                  },
                  "scheduled_variant_id": "scheduled_variant_id",
                  "split_pay_current_payments": 1,
                  "split_pay_required_payments": 1,
                  "status": "trialing",
                  "top_up_eligible": false,
                  "updated_at": "2026-01-01T12:00:00.000Z",
                  "user_id": "user_xxxxxxxxxxxxxx",
                  "variant_id": "plan_xxxxxxxxxxxxxx"
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = Membership(
            account: StorefrontAccount(
                bannerImageUrl: Nullable<String>.value("banner_image_url"),
                id: "biz_xxxxxxxxxxxxxx",
                logoUrl: Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"),
                route: "shine-time-auto-detailing",
                title: "Shine Time Auto Detailing"
            ),
            affiliate: Nullable<MembershipAffiliate>.value(MembershipAffiliate(
                appliesToPayments: MembershipAffiliateAppliesToPayments.firstPayment,
                commissionAmount: Nullable<Money>.value(Money(
                    amount: "-1234.56",
                    currency: "usd",
                    decimals: 2,
                    displayDecimals: 2
                )),
                commissionPercentage: Nullable<Double>.value(1.1),
                commissionSource: MembershipAffiliateCommissionSource.custom,
                commissionType: MembershipAffiliateCommissionType.flatFee,
                enabled: true,
                id: "id",
                userId: "user_id"
            )),
            billingPeriodDays: Nullable<Int>.value(30),
            cancelAtPeriodEnd: false,
            cancelDiscount: Nullable<MembershipCancelDiscount>.value(MembershipCancelDiscount(
                code: "code",
                discountedPayments: Nullable<Int>.value(1),
                discountedRenewalPrice: Money(
                    amount: "-1234.56",
                    currency: "usd",
                    decimals: 2,
                    displayDecimals: 2
                ),
                percentage: Nullable<Int>.value(1),
                promoCodeId: "promo_code_id",
                renewalPrice: Money(
                    amount: "-1234.56",
                    currency: "usd",
                    decimals: 2,
                    displayDecimals: 2
                )
            )),
            cancelOption: Nullable<MembershipCancelOption>.value(MembershipCancelOption.tooExpensive),
            canceledAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            cancellationReason: Nullable<String>.value("Too expensive"),
            cancelsAt: Nullable<String>.value("cancels_at"),
            collectionMethod: Nullable<MembershipCollectionMethod>.value(MembershipCollectionMethod.chargeAutomatically),
            createdAt: "2026-01-01T12:00:00.000Z",
            currentPeriodEnd: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            currentPeriodStart: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            expiresAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            externalAccounts: Nullable<[MembershipExternalAccount]>.value([
                MembershipExternalAccount(
                    externalId: "7012345678",
                    platform: MembershipExternalAccountPlatform.discord,
                    username: Nullable<String>.value("telegram_username1")
                )
            ]),
            feedbackOption: Nullable<MembershipFeedbackOption>.value(MembershipFeedbackOption(
                label: "The wash club costs more than I can spend"
            )),
            id: "mem_xxxxxxxxxxxxxx",
            initialPrice: Money(
                amount: "-1234.56",
                currency: "usd",
                decimals: 2,
                displayDecimals: 2
            ),
            latestVariantChange: Nullable<LatestMembershipVariantChange>.value(LatestMembershipVariantChange(
                createdAt: "2026-01-01T12:00:00.000Z",
                paymentId: "pay_xxxxxxxxxxxxxx",
                status: LatestMembershipVariantChangeStatus.pending,
                variantId: "plan_xxxxxxxxxxxxxx"
            )),
            licenseKey: Nullable<String>.value("WHOP-XXXX-XXXX-XXXX"),
            manageUrl: Nullable<String>.value("https://whop.com/billing/manage/mber_xxxxxxxxxxxxxx"),
            member: Nullable<MembershipMember>.value(MembershipMember(
                accessLevel: MembershipMemberAccessLevel.noAccess,
                lastAccessedAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
                position: Nullable<Double>.value(1767268800000)
            )),
            memberId: Nullable<String>.value("mber_xxxxxxxxxxxxxx"),
            metadata: [
                "seat": JSONValue.string("1")
            ],
            mostRecentAction: Nullable<MembershipMostRecentAction>.value(MembershipMostRecentAction.canceledOn),
            mostRecentActionAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            phoneNumber: Nullable<String>.value("+xxxxxxxxxxx"),
            product: MembershipProduct(
                id: "prod_xxxxxxxxxxxxxx",
                logoUrl: Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"),
                title: "Ceramic Coating Package"
            ),
            productId: "prod_xxxxxxxxxxxxxx",
            promoCodeId: Nullable<String>.value("promo_xxxxxxxxxxxxxx"),
            renewalPrice: Nullable<Money>.value(Money(
                amount: "-1234.56",
                currency: "usd",
                decimals: 2,
                displayDecimals: 2
            )),
            scheduledVariantId: Nullable<String>.value("scheduled_variant_id"),
            splitPayCurrentPayments: Nullable<Int>.value(1),
            splitPayRequiredPayments: Nullable<Int>.value(1),
            status: MembershipStatus.trialing,
            topUpEligible: false,
            updatedAt: "2026-01-01T12:00:00.000Z",
            userId: Nullable<String>.value("user_xxxxxxxxxxxxxx"),
            variantId: "plan_xxxxxxxxxxxxxx"
        )
        let response = try await client.memberships.update(
            id: "id",
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func update3() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "account": {
                    "banner_image_url": "banner_image_url",
                    "id": "biz_xxxxxxxxxxxxxx",
                    "logo_url": "https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx",
                    "route": "shine-time-auto-detailing",
                    "title": "Shine Time Auto Detailing"
                  },
                  "affiliate": {
                    "applies_to_payments": "first_payment",
                    "commission_amount": {
                      "amount": "-1234.56",
                      "currency": "usd",
                      "decimals": 2,
                      "display_decimals": 2
                    },
                    "commission_percentage": 1.1,
                    "commission_source": "custom",
                    "commission_type": "flat_fee",
                    "enabled": true,
                    "id": "id",
                    "user_id": "user_id"
                  },
                  "billing_period_days": 30,
                  "cancel_at_period_end": false,
                  "cancel_discount": {
                    "code": "code",
                    "discounted_payments": 1,
                    "discounted_renewal_price": {
                      "amount": "-1234.56",
                      "currency": "usd",
                      "decimals": 2,
                      "display_decimals": 2
                    },
                    "percentage": 1,
                    "promo_code_id": "promo_code_id",
                    "renewal_price": {
                      "amount": "-1234.56",
                      "currency": "usd",
                      "decimals": 2,
                      "display_decimals": 2
                    }
                  },
                  "cancel_option": "too_expensive",
                  "canceled_at": "2026-01-01T12:00:00.000Z",
                  "cancellation_reason": "Too expensive",
                  "cancels_at": "cancels_at",
                  "collection_method": "charge_automatically",
                  "created_at": "2026-01-01T12:00:00.000Z",
                  "current_period_end": "2026-01-01T12:00:00.000Z",
                  "current_period_start": "2026-01-01T12:00:00.000Z",
                  "expires_at": "2026-01-01T12:00:00.000Z",
                  "external_accounts": [
                    {
                      "external_id": "7012345678",
                      "platform": "discord",
                      "username": "telegram_username1"
                    }
                  ],
                  "feedback_option": {
                    "label": "The wash club costs more than I can spend"
                  },
                  "id": "mem_xxxxxxxxxxxxxx",
                  "initial_price": {
                    "amount": "-1234.56",
                    "currency": "usd",
                    "decimals": 2,
                    "display_decimals": 2
                  },
                  "latest_variant_change": {
                    "created_at": "2026-01-01T12:00:00.000Z",
                    "payment_id": "pay_xxxxxxxxxxxxxx",
                    "status": "pending",
                    "variant_id": "plan_xxxxxxxxxxxxxx"
                  },
                  "license_key": "WHOP-XXXX-XXXX-XXXX",
                  "manage_url": "https://whop.com/billing/manage/mber_xxxxxxxxxxxxxx",
                  "member": {
                    "access_level": "no_access",
                    "last_accessed_at": "2026-01-01T12:00:00.000Z",
                    "position": 1767268800000
                  },
                  "member_id": "mber_xxxxxxxxxxxxxx",
                  "metadata": {
                    "seat": "1"
                  },
                  "most_recent_action": "canceled_on",
                  "most_recent_action_at": "2026-01-01T12:00:00.000Z",
                  "phone_number": "+xxxxxxxxxxx",
                  "product": {
                    "id": "prod_xxxxxxxxxxxxxx",
                    "logo_url": "https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx",
                    "title": "Ceramic Coating Package"
                  },
                  "product_id": "prod_xxxxxxxxxxxxxx",
                  "promo_code_id": "promo_xxxxxxxxxxxxxx",
                  "renewal_price": {
                    "amount": "-1234.56",
                    "currency": "usd",
                    "decimals": 2,
                    "display_decimals": 2
                  },
                  "scheduled_variant_id": "scheduled_variant_id",
                  "split_pay_current_payments": 1,
                  "split_pay_required_payments": 1,
                  "status": "trialing",
                  "top_up_eligible": false,
                  "updated_at": "2026-01-01T12:00:00.000Z",
                  "user_id": "user_xxxxxxxxxxxxxx",
                  "variant_id": "plan_xxxxxxxxxxxxxx"
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = Membership(
            account: StorefrontAccount(
                bannerImageUrl: Nullable<String>.value("banner_image_url"),
                id: "biz_xxxxxxxxxxxxxx",
                logoUrl: Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"),
                route: "shine-time-auto-detailing",
                title: "Shine Time Auto Detailing"
            ),
            affiliate: Nullable<MembershipAffiliate>.value(MembershipAffiliate(
                appliesToPayments: MembershipAffiliateAppliesToPayments.firstPayment,
                commissionAmount: Nullable<Money>.value(Money(
                    amount: "-1234.56",
                    currency: "usd",
                    decimals: 2,
                    displayDecimals: 2
                )),
                commissionPercentage: Nullable<Double>.value(1.1),
                commissionSource: MembershipAffiliateCommissionSource.custom,
                commissionType: MembershipAffiliateCommissionType.flatFee,
                enabled: true,
                id: "id",
                userId: "user_id"
            )),
            billingPeriodDays: Nullable<Int>.value(30),
            cancelAtPeriodEnd: false,
            cancelDiscount: Nullable<MembershipCancelDiscount>.value(MembershipCancelDiscount(
                code: "code",
                discountedPayments: Nullable<Int>.value(1),
                discountedRenewalPrice: Money(
                    amount: "-1234.56",
                    currency: "usd",
                    decimals: 2,
                    displayDecimals: 2
                ),
                percentage: Nullable<Int>.value(1),
                promoCodeId: "promo_code_id",
                renewalPrice: Money(
                    amount: "-1234.56",
                    currency: "usd",
                    decimals: 2,
                    displayDecimals: 2
                )
            )),
            cancelOption: Nullable<MembershipCancelOption>.value(MembershipCancelOption.tooExpensive),
            canceledAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            cancellationReason: Nullable<String>.value("Too expensive"),
            cancelsAt: Nullable<String>.value("cancels_at"),
            collectionMethod: Nullable<MembershipCollectionMethod>.value(MembershipCollectionMethod.chargeAutomatically),
            createdAt: "2026-01-01T12:00:00.000Z",
            currentPeriodEnd: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            currentPeriodStart: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            expiresAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            externalAccounts: Nullable<[MembershipExternalAccount]>.value([
                MembershipExternalAccount(
                    externalId: "7012345678",
                    platform: MembershipExternalAccountPlatform.discord,
                    username: Nullable<String>.value("telegram_username1")
                )
            ]),
            feedbackOption: Nullable<MembershipFeedbackOption>.value(MembershipFeedbackOption(
                label: "The wash club costs more than I can spend"
            )),
            id: "mem_xxxxxxxxxxxxxx",
            initialPrice: Money(
                amount: "-1234.56",
                currency: "usd",
                decimals: 2,
                displayDecimals: 2
            ),
            latestVariantChange: Nullable<LatestMembershipVariantChange>.value(LatestMembershipVariantChange(
                createdAt: "2026-01-01T12:00:00.000Z",
                paymentId: "pay_xxxxxxxxxxxxxx",
                status: LatestMembershipVariantChangeStatus.pending,
                variantId: "plan_xxxxxxxxxxxxxx"
            )),
            licenseKey: Nullable<String>.value("WHOP-XXXX-XXXX-XXXX"),
            manageUrl: Nullable<String>.value("https://whop.com/billing/manage/mber_xxxxxxxxxxxxxx"),
            member: Nullable<MembershipMember>.value(MembershipMember(
                accessLevel: MembershipMemberAccessLevel.noAccess,
                lastAccessedAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
                position: Nullable<Double>.value(1767268800000)
            )),
            memberId: Nullable<String>.value("mber_xxxxxxxxxxxxxx"),
            metadata: [
                "seat": JSONValue.string("1")
            ],
            mostRecentAction: Nullable<MembershipMostRecentAction>.value(MembershipMostRecentAction.canceledOn),
            mostRecentActionAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            phoneNumber: Nullable<String>.value("+xxxxxxxxxxx"),
            product: MembershipProduct(
                id: "prod_xxxxxxxxxxxxxx",
                logoUrl: Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"),
                title: "Ceramic Coating Package"
            ),
            productId: "prod_xxxxxxxxxxxxxx",
            promoCodeId: Nullable<String>.value("promo_xxxxxxxxxxxxxx"),
            renewalPrice: Nullable<Money>.value(Money(
                amount: "-1234.56",
                currency: "usd",
                decimals: 2,
                displayDecimals: 2
            )),
            scheduledVariantId: Nullable<String>.value("scheduled_variant_id"),
            splitPayCurrentPayments: Nullable<Int>.value(1),
            splitPayRequiredPayments: Nullable<Int>.value(1),
            status: MembershipStatus.trialing,
            topUpEligible: false,
            updatedAt: "2026-01-01T12:00:00.000Z",
            userId: Nullable<String>.value("user_xxxxxxxxxxxxxx"),
            variantId: "plan_xxxxxxxxxxxxxx"
        )
        let response = try await client.memberships.update(
            id: "id",
            request: .init(currentPeriodEnd: try! Date("2027-01-15T00:00:00Z", strategy: .iso8601)),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func update4() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "account": {
                    "banner_image_url": "banner_image_url",
                    "id": "biz_xxxxxxxxxxxxxx",
                    "logo_url": "https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx",
                    "route": "shine-time-auto-detailing",
                    "title": "Shine Time Auto Detailing"
                  },
                  "affiliate": {
                    "applies_to_payments": "first_payment",
                    "commission_amount": {
                      "amount": "-1234.56",
                      "currency": "usd",
                      "decimals": 2,
                      "display_decimals": 2
                    },
                    "commission_percentage": 1.1,
                    "commission_source": "custom",
                    "commission_type": "flat_fee",
                    "enabled": true,
                    "id": "id",
                    "user_id": "user_id"
                  },
                  "billing_period_days": 30,
                  "cancel_at_period_end": false,
                  "cancel_discount": {
                    "code": "code",
                    "discounted_payments": 1,
                    "discounted_renewal_price": {
                      "amount": "-1234.56",
                      "currency": "usd",
                      "decimals": 2,
                      "display_decimals": 2
                    },
                    "percentage": 1,
                    "promo_code_id": "promo_code_id",
                    "renewal_price": {
                      "amount": "-1234.56",
                      "currency": "usd",
                      "decimals": 2,
                      "display_decimals": 2
                    }
                  },
                  "cancel_option": "too_expensive",
                  "canceled_at": "2026-01-01T12:00:00.000Z",
                  "cancellation_reason": "Too expensive",
                  "cancels_at": "cancels_at",
                  "collection_method": "charge_automatically",
                  "created_at": "2026-01-01T12:00:00.000Z",
                  "current_period_end": "2026-01-01T12:00:00.000Z",
                  "current_period_start": "2026-01-01T12:00:00.000Z",
                  "expires_at": "2026-01-01T12:00:00.000Z",
                  "external_accounts": [
                    {
                      "external_id": "7012345678",
                      "platform": "discord",
                      "username": "telegram_username1"
                    }
                  ],
                  "feedback_option": {
                    "label": "The wash club costs more than I can spend"
                  },
                  "id": "mem_xxxxxxxxxxxxxx",
                  "initial_price": {
                    "amount": "-1234.56",
                    "currency": "usd",
                    "decimals": 2,
                    "display_decimals": 2
                  },
                  "latest_variant_change": {
                    "created_at": "2026-01-01T12:00:00.000Z",
                    "payment_id": "pay_xxxxxxxxxxxxxx",
                    "status": "pending",
                    "variant_id": "plan_xxxxxxxxxxxxxx"
                  },
                  "license_key": "WHOP-XXXX-XXXX-XXXX",
                  "manage_url": "https://whop.com/billing/manage/mber_xxxxxxxxxxxxxx",
                  "member": {
                    "access_level": "no_access",
                    "last_accessed_at": "2026-01-01T12:00:00.000Z",
                    "position": 1767268800000
                  },
                  "member_id": "mber_xxxxxxxxxxxxxx",
                  "metadata": {
                    "seat": "1"
                  },
                  "most_recent_action": "canceled_on",
                  "most_recent_action_at": "2026-01-01T12:00:00.000Z",
                  "phone_number": "+xxxxxxxxxxx",
                  "product": {
                    "id": "prod_xxxxxxxxxxxxxx",
                    "logo_url": "https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx",
                    "title": "Ceramic Coating Package"
                  },
                  "product_id": "prod_xxxxxxxxxxxxxx",
                  "promo_code_id": "promo_xxxxxxxxxxxxxx",
                  "renewal_price": {
                    "amount": "-1234.56",
                    "currency": "usd",
                    "decimals": 2,
                    "display_decimals": 2
                  },
                  "scheduled_variant_id": "scheduled_variant_id",
                  "split_pay_current_payments": 1,
                  "split_pay_required_payments": 1,
                  "status": "trialing",
                  "top_up_eligible": false,
                  "updated_at": "2026-01-01T12:00:00.000Z",
                  "user_id": "user_xxxxxxxxxxxxxx",
                  "variant_id": "plan_xxxxxxxxxxxxxx"
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = Membership(
            account: StorefrontAccount(
                bannerImageUrl: Nullable<String>.value("banner_image_url"),
                id: "biz_xxxxxxxxxxxxxx",
                logoUrl: Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"),
                route: "shine-time-auto-detailing",
                title: "Shine Time Auto Detailing"
            ),
            affiliate: Nullable<MembershipAffiliate>.value(MembershipAffiliate(
                appliesToPayments: MembershipAffiliateAppliesToPayments.firstPayment,
                commissionAmount: Nullable<Money>.value(Money(
                    amount: "-1234.56",
                    currency: "usd",
                    decimals: 2,
                    displayDecimals: 2
                )),
                commissionPercentage: Nullable<Double>.value(1.1),
                commissionSource: MembershipAffiliateCommissionSource.custom,
                commissionType: MembershipAffiliateCommissionType.flatFee,
                enabled: true,
                id: "id",
                userId: "user_id"
            )),
            billingPeriodDays: Nullable<Int>.value(30),
            cancelAtPeriodEnd: false,
            cancelDiscount: Nullable<MembershipCancelDiscount>.value(MembershipCancelDiscount(
                code: "code",
                discountedPayments: Nullable<Int>.value(1),
                discountedRenewalPrice: Money(
                    amount: "-1234.56",
                    currency: "usd",
                    decimals: 2,
                    displayDecimals: 2
                ),
                percentage: Nullable<Int>.value(1),
                promoCodeId: "promo_code_id",
                renewalPrice: Money(
                    amount: "-1234.56",
                    currency: "usd",
                    decimals: 2,
                    displayDecimals: 2
                )
            )),
            cancelOption: Nullable<MembershipCancelOption>.value(MembershipCancelOption.tooExpensive),
            canceledAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            cancellationReason: Nullable<String>.value("Too expensive"),
            cancelsAt: Nullable<String>.value("cancels_at"),
            collectionMethod: Nullable<MembershipCollectionMethod>.value(MembershipCollectionMethod.chargeAutomatically),
            createdAt: "2026-01-01T12:00:00.000Z",
            currentPeriodEnd: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            currentPeriodStart: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            expiresAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            externalAccounts: Nullable<[MembershipExternalAccount]>.value([
                MembershipExternalAccount(
                    externalId: "7012345678",
                    platform: MembershipExternalAccountPlatform.discord,
                    username: Nullable<String>.value("telegram_username1")
                )
            ]),
            feedbackOption: Nullable<MembershipFeedbackOption>.value(MembershipFeedbackOption(
                label: "The wash club costs more than I can spend"
            )),
            id: "mem_xxxxxxxxxxxxxx",
            initialPrice: Money(
                amount: "-1234.56",
                currency: "usd",
                decimals: 2,
                displayDecimals: 2
            ),
            latestVariantChange: Nullable<LatestMembershipVariantChange>.value(LatestMembershipVariantChange(
                createdAt: "2026-01-01T12:00:00.000Z",
                paymentId: "pay_xxxxxxxxxxxxxx",
                status: LatestMembershipVariantChangeStatus.pending,
                variantId: "plan_xxxxxxxxxxxxxx"
            )),
            licenseKey: Nullable<String>.value("WHOP-XXXX-XXXX-XXXX"),
            manageUrl: Nullable<String>.value("https://whop.com/billing/manage/mber_xxxxxxxxxxxxxx"),
            member: Nullable<MembershipMember>.value(MembershipMember(
                accessLevel: MembershipMemberAccessLevel.noAccess,
                lastAccessedAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
                position: Nullable<Double>.value(1767268800000)
            )),
            memberId: Nullable<String>.value("mber_xxxxxxxxxxxxxx"),
            metadata: [
                "seat": JSONValue.string("1")
            ],
            mostRecentAction: Nullable<MembershipMostRecentAction>.value(MembershipMostRecentAction.canceledOn),
            mostRecentActionAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            phoneNumber: Nullable<String>.value("+xxxxxxxxxxx"),
            product: MembershipProduct(
                id: "prod_xxxxxxxxxxxxxx",
                logoUrl: Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"),
                title: "Ceramic Coating Package"
            ),
            productId: "prod_xxxxxxxxxxxxxx",
            promoCodeId: Nullable<String>.value("promo_xxxxxxxxxxxxxx"),
            renewalPrice: Nullable<Money>.value(Money(
                amount: "-1234.56",
                currency: "usd",
                decimals: 2,
                displayDecimals: 2
            )),
            scheduledVariantId: Nullable<String>.value("scheduled_variant_id"),
            splitPayCurrentPayments: Nullable<Int>.value(1),
            splitPayRequiredPayments: Nullable<Int>.value(1),
            status: MembershipStatus.trialing,
            topUpEligible: false,
            updatedAt: "2026-01-01T12:00:00.000Z",
            userId: Nullable<String>.value("user_xxxxxxxxxxxxxx"),
            variantId: "plan_xxxxxxxxxxxxxx"
        )
        let response = try await client.memberships.update(
            id: "id",
            request: .init(renewalPrice: 19.99),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func update5() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "account": {
                    "banner_image_url": "banner_image_url",
                    "id": "biz_xxxxxxxxxxxxxx",
                    "logo_url": "https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx",
                    "route": "shine-time-auto-detailing",
                    "title": "Shine Time Auto Detailing"
                  },
                  "affiliate": {
                    "applies_to_payments": "first_payment",
                    "commission_amount": {
                      "amount": "-1234.56",
                      "currency": "usd",
                      "decimals": 2,
                      "display_decimals": 2
                    },
                    "commission_percentage": 1.1,
                    "commission_source": "custom",
                    "commission_type": "flat_fee",
                    "enabled": true,
                    "id": "id",
                    "user_id": "user_id"
                  },
                  "billing_period_days": 30,
                  "cancel_at_period_end": false,
                  "cancel_discount": {
                    "code": "code",
                    "discounted_payments": 1,
                    "discounted_renewal_price": {
                      "amount": "-1234.56",
                      "currency": "usd",
                      "decimals": 2,
                      "display_decimals": 2
                    },
                    "percentage": 1,
                    "promo_code_id": "promo_code_id",
                    "renewal_price": {
                      "amount": "-1234.56",
                      "currency": "usd",
                      "decimals": 2,
                      "display_decimals": 2
                    }
                  },
                  "cancel_option": "too_expensive",
                  "canceled_at": "2026-01-01T12:00:00.000Z",
                  "cancellation_reason": "Too expensive",
                  "cancels_at": "cancels_at",
                  "collection_method": "charge_automatically",
                  "created_at": "2026-01-01T12:00:00.000Z",
                  "current_period_end": "2026-01-01T12:00:00.000Z",
                  "current_period_start": "2026-01-01T12:00:00.000Z",
                  "expires_at": "2026-01-01T12:00:00.000Z",
                  "external_accounts": [
                    {
                      "external_id": "7012345678",
                      "platform": "discord",
                      "username": "telegram_username1"
                    }
                  ],
                  "feedback_option": {
                    "label": "The wash club costs more than I can spend"
                  },
                  "id": "mem_xxxxxxxxxxxxxx",
                  "initial_price": {
                    "amount": "-1234.56",
                    "currency": "usd",
                    "decimals": 2,
                    "display_decimals": 2
                  },
                  "latest_variant_change": {
                    "created_at": "2026-01-01T12:00:00.000Z",
                    "payment_id": "pay_xxxxxxxxxxxxxx",
                    "status": "pending",
                    "variant_id": "plan_xxxxxxxxxxxxxx"
                  },
                  "license_key": "WHOP-XXXX-XXXX-XXXX",
                  "manage_url": "https://whop.com/billing/manage/mber_xxxxxxxxxxxxxx",
                  "member": {
                    "access_level": "no_access",
                    "last_accessed_at": "2026-01-01T12:00:00.000Z",
                    "position": 1767268800000
                  },
                  "member_id": "mber_xxxxxxxxxxxxxx",
                  "metadata": {
                    "seat": "1"
                  },
                  "most_recent_action": "canceled_on",
                  "most_recent_action_at": "2026-01-01T12:00:00.000Z",
                  "phone_number": "+xxxxxxxxxxx",
                  "product": {
                    "id": "prod_xxxxxxxxxxxxxx",
                    "logo_url": "https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx",
                    "title": "Ceramic Coating Package"
                  },
                  "product_id": "prod_xxxxxxxxxxxxxx",
                  "promo_code_id": "promo_xxxxxxxxxxxxxx",
                  "renewal_price": {
                    "amount": "-1234.56",
                    "currency": "usd",
                    "decimals": 2,
                    "display_decimals": 2
                  },
                  "scheduled_variant_id": "scheduled_variant_id",
                  "split_pay_current_payments": 1,
                  "split_pay_required_payments": 1,
                  "status": "trialing",
                  "top_up_eligible": false,
                  "updated_at": "2026-01-01T12:00:00.000Z",
                  "user_id": "user_xxxxxxxxxxxxxx",
                  "variant_id": "plan_xxxxxxxxxxxxxx"
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = Membership(
            account: StorefrontAccount(
                bannerImageUrl: Nullable<String>.value("banner_image_url"),
                id: "biz_xxxxxxxxxxxxxx",
                logoUrl: Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"),
                route: "shine-time-auto-detailing",
                title: "Shine Time Auto Detailing"
            ),
            affiliate: Nullable<MembershipAffiliate>.value(MembershipAffiliate(
                appliesToPayments: MembershipAffiliateAppliesToPayments.firstPayment,
                commissionAmount: Nullable<Money>.value(Money(
                    amount: "-1234.56",
                    currency: "usd",
                    decimals: 2,
                    displayDecimals: 2
                )),
                commissionPercentage: Nullable<Double>.value(1.1),
                commissionSource: MembershipAffiliateCommissionSource.custom,
                commissionType: MembershipAffiliateCommissionType.flatFee,
                enabled: true,
                id: "id",
                userId: "user_id"
            )),
            billingPeriodDays: Nullable<Int>.value(30),
            cancelAtPeriodEnd: false,
            cancelDiscount: Nullable<MembershipCancelDiscount>.value(MembershipCancelDiscount(
                code: "code",
                discountedPayments: Nullable<Int>.value(1),
                discountedRenewalPrice: Money(
                    amount: "-1234.56",
                    currency: "usd",
                    decimals: 2,
                    displayDecimals: 2
                ),
                percentage: Nullable<Int>.value(1),
                promoCodeId: "promo_code_id",
                renewalPrice: Money(
                    amount: "-1234.56",
                    currency: "usd",
                    decimals: 2,
                    displayDecimals: 2
                )
            )),
            cancelOption: Nullable<MembershipCancelOption>.value(MembershipCancelOption.tooExpensive),
            canceledAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            cancellationReason: Nullable<String>.value("Too expensive"),
            cancelsAt: Nullable<String>.value("cancels_at"),
            collectionMethod: Nullable<MembershipCollectionMethod>.value(MembershipCollectionMethod.chargeAutomatically),
            createdAt: "2026-01-01T12:00:00.000Z",
            currentPeriodEnd: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            currentPeriodStart: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            expiresAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            externalAccounts: Nullable<[MembershipExternalAccount]>.value([
                MembershipExternalAccount(
                    externalId: "7012345678",
                    platform: MembershipExternalAccountPlatform.discord,
                    username: Nullable<String>.value("telegram_username1")
                )
            ]),
            feedbackOption: Nullable<MembershipFeedbackOption>.value(MembershipFeedbackOption(
                label: "The wash club costs more than I can spend"
            )),
            id: "mem_xxxxxxxxxxxxxx",
            initialPrice: Money(
                amount: "-1234.56",
                currency: "usd",
                decimals: 2,
                displayDecimals: 2
            ),
            latestVariantChange: Nullable<LatestMembershipVariantChange>.value(LatestMembershipVariantChange(
                createdAt: "2026-01-01T12:00:00.000Z",
                paymentId: "pay_xxxxxxxxxxxxxx",
                status: LatestMembershipVariantChangeStatus.pending,
                variantId: "plan_xxxxxxxxxxxxxx"
            )),
            licenseKey: Nullable<String>.value("WHOP-XXXX-XXXX-XXXX"),
            manageUrl: Nullable<String>.value("https://whop.com/billing/manage/mber_xxxxxxxxxxxxxx"),
            member: Nullable<MembershipMember>.value(MembershipMember(
                accessLevel: MembershipMemberAccessLevel.noAccess,
                lastAccessedAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
                position: Nullable<Double>.value(1767268800000)
            )),
            memberId: Nullable<String>.value("mber_xxxxxxxxxxxxxx"),
            metadata: [
                "seat": JSONValue.string("1")
            ],
            mostRecentAction: Nullable<MembershipMostRecentAction>.value(MembershipMostRecentAction.canceledOn),
            mostRecentActionAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            phoneNumber: Nullable<String>.value("+xxxxxxxxxxx"),
            product: MembershipProduct(
                id: "prod_xxxxxxxxxxxxxx",
                logoUrl: Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"),
                title: "Ceramic Coating Package"
            ),
            productId: "prod_xxxxxxxxxxxxxx",
            promoCodeId: Nullable<String>.value("promo_xxxxxxxxxxxxxx"),
            renewalPrice: Nullable<Money>.value(Money(
                amount: "-1234.56",
                currency: "usd",
                decimals: 2,
                displayDecimals: 2
            )),
            scheduledVariantId: Nullable<String>.value("scheduled_variant_id"),
            splitPayCurrentPayments: Nullable<Int>.value(1),
            splitPayRequiredPayments: Nullable<Int>.value(1),
            status: MembershipStatus.trialing,
            topUpEligible: false,
            updatedAt: "2026-01-01T12:00:00.000Z",
            userId: Nullable<String>.value("user_xxxxxxxxxxxxxx"),
            variantId: "plan_xxxxxxxxxxxxxx"
        )
        let response = try await client.memberships.update(
            id: "id",
            request: .init(scheduledVariantId: .value("plan_xxxxxxxxxxxxxx")),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func update6() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "account": {
                    "banner_image_url": "banner_image_url",
                    "id": "id",
                    "logo_url": "logo_url",
                    "route": "route",
                    "title": "title"
                  },
                  "affiliate": {
                    "applies_to_payments": "first_payment",
                    "commission_amount": {
                      "amount": "amount",
                      "currency": "currency",
                      "decimals": 1,
                      "display_decimals": 1
                    },
                    "commission_percentage": 1.1,
                    "commission_source": "custom",
                    "commission_type": "flat_fee",
                    "enabled": true,
                    "id": "id",
                    "user_id": "user_id"
                  },
                  "billing_period_days": 1,
                  "cancel_at_period_end": true,
                  "cancel_discount": {
                    "code": "code",
                    "discounted_payments": 1,
                    "discounted_renewal_price": {
                      "amount": "amount",
                      "currency": "currency",
                      "decimals": 1,
                      "display_decimals": 1
                    },
                    "percentage": 1,
                    "promo_code_id": "promo_code_id",
                    "renewal_price": {
                      "amount": "amount",
                      "currency": "currency",
                      "decimals": 1,
                      "display_decimals": 1
                    }
                  },
                  "cancel_option": "too_expensive",
                  "canceled_at": "canceled_at",
                  "cancellation_reason": "cancellation_reason",
                  "cancels_at": "cancels_at",
                  "collection_method": "charge_automatically",
                  "created_at": "created_at",
                  "current_period_end": "current_period_end",
                  "current_period_start": "current_period_start",
                  "expires_at": "expires_at",
                  "external_accounts": [
                    {
                      "external_id": "external_id",
                      "platform": "discord",
                      "username": "username"
                    },
                    {
                      "external_id": "external_id",
                      "platform": "discord",
                      "username": "username"
                    }
                  ],
                  "feedback_option": {
                    "label": "label"
                  },
                  "id": "id",
                  "initial_price": {
                    "amount": "amount",
                    "currency": "currency",
                    "decimals": 1,
                    "display_decimals": 1
                  },
                  "latest_variant_change": {
                    "created_at": "created_at",
                    "payment_id": "payment_id",
                    "status": "pending",
                    "variant_id": "variant_id"
                  },
                  "license_key": "license_key",
                  "manage_url": "manage_url",
                  "member": {
                    "access_level": "no_access",
                    "last_accessed_at": "last_accessed_at",
                    "position": 1.1
                  },
                  "member_id": "member_id",
                  "metadata": {
                    "metadata": {
                      "key": "value"
                    }
                  },
                  "most_recent_action": "canceled_on",
                  "most_recent_action_at": "most_recent_action_at",
                  "phone_number": "phone_number",
                  "product": {
                    "id": "id",
                    "logo_url": "logo_url",
                    "title": "title"
                  },
                  "product_id": "product_id",
                  "promo_code_id": "promo_code_id",
                  "renewal_price": {
                    "amount": "amount",
                    "currency": "currency",
                    "decimals": 1,
                    "display_decimals": 1
                  },
                  "scheduled_variant_id": "scheduled_variant_id",
                  "split_pay_current_payments": 1,
                  "split_pay_required_payments": 1,
                  "status": "trialing",
                  "top_up_eligible": true,
                  "updated_at": "updated_at",
                  "user_id": "user_id",
                  "variant_id": "variant_id"
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = Membership(
            account: StorefrontAccount(
                bannerImageUrl: Nullable<String>.value("banner_image_url"),
                id: "id",
                logoUrl: Nullable<String>.value("logo_url"),
                route: "route",
                title: "title"
            ),
            affiliate: Nullable<MembershipAffiliate>.value(MembershipAffiliate(
                appliesToPayments: MembershipAffiliateAppliesToPayments.firstPayment,
                commissionAmount: Nullable<Money>.value(Money(
                    amount: "amount",
                    currency: "currency",
                    decimals: 1,
                    displayDecimals: 1
                )),
                commissionPercentage: Nullable<Double>.value(1.1),
                commissionSource: MembershipAffiliateCommissionSource.custom,
                commissionType: MembershipAffiliateCommissionType.flatFee,
                enabled: true,
                id: "id",
                userId: "user_id"
            )),
            billingPeriodDays: Nullable<Int>.value(1),
            cancelAtPeriodEnd: true,
            cancelDiscount: Nullable<MembershipCancelDiscount>.value(MembershipCancelDiscount(
                code: "code",
                discountedPayments: Nullable<Int>.value(1),
                discountedRenewalPrice: Money(
                    amount: "amount",
                    currency: "currency",
                    decimals: 1,
                    displayDecimals: 1
                ),
                percentage: Nullable<Int>.value(1),
                promoCodeId: "promo_code_id",
                renewalPrice: Money(
                    amount: "amount",
                    currency: "currency",
                    decimals: 1,
                    displayDecimals: 1
                )
            )),
            cancelOption: Nullable<MembershipCancelOption>.value(MembershipCancelOption.tooExpensive),
            canceledAt: Nullable<String>.value("canceled_at"),
            cancellationReason: Nullable<String>.value("cancellation_reason"),
            cancelsAt: Nullable<String>.value("cancels_at"),
            collectionMethod: Nullable<MembershipCollectionMethod>.value(MembershipCollectionMethod.chargeAutomatically),
            createdAt: "created_at",
            currentPeriodEnd: Nullable<String>.value("current_period_end"),
            currentPeriodStart: Nullable<String>.value("current_period_start"),
            expiresAt: Nullable<String>.value("expires_at"),
            externalAccounts: Nullable<[MembershipExternalAccount]>.value([
                MembershipExternalAccount(
                    externalId: "external_id",
                    platform: MembershipExternalAccountPlatform.discord,
                    username: Nullable<String>.value("username")
                ),
                MembershipExternalAccount(
                    externalId: "external_id",
                    platform: MembershipExternalAccountPlatform.discord,
                    username: Nullable<String>.value("username")
                )
            ]),
            feedbackOption: Nullable<MembershipFeedbackOption>.value(MembershipFeedbackOption(
                label: "label"
            )),
            id: "id",
            initialPrice: Money(
                amount: "amount",
                currency: "currency",
                decimals: 1,
                displayDecimals: 1
            ),
            latestVariantChange: Nullable<LatestMembershipVariantChange>.value(LatestMembershipVariantChange(
                createdAt: "created_at",
                paymentId: "payment_id",
                status: LatestMembershipVariantChangeStatus.pending,
                variantId: "variant_id"
            )),
            licenseKey: Nullable<String>.value("license_key"),
            manageUrl: Nullable<String>.value("manage_url"),
            member: Nullable<MembershipMember>.value(MembershipMember(
                accessLevel: MembershipMemberAccessLevel.noAccess,
                lastAccessedAt: Nullable<String>.value("last_accessed_at"),
                position: Nullable<Double>.value(1.1)
            )),
            memberId: Nullable<String>.value("member_id"),
            metadata: [
                "metadata": JSONValue.object(
                    [
                        "key": JSONValue.string("value")
                    ]
                )
            ],
            mostRecentAction: Nullable<MembershipMostRecentAction>.value(MembershipMostRecentAction.canceledOn),
            mostRecentActionAt: Nullable<String>.value("most_recent_action_at"),
            phoneNumber: Nullable<String>.value("phone_number"),
            product: MembershipProduct(
                id: "id",
                logoUrl: Nullable<String>.value("logo_url"),
                title: "title"
            ),
            productId: "product_id",
            promoCodeId: Nullable<String>.value("promo_code_id"),
            renewalPrice: Nullable<Money>.value(Money(
                amount: "amount",
                currency: "currency",
                decimals: 1,
                displayDecimals: 1
            )),
            scheduledVariantId: Nullable<String>.value("scheduled_variant_id"),
            splitPayCurrentPayments: Nullable<Int>.value(1),
            splitPayRequiredPayments: Nullable<Int>.value(1),
            status: MembershipStatus.trialing,
            topUpEligible: true,
            updatedAt: "updated_at",
            userId: Nullable<String>.value("user_id"),
            variantId: "variant_id"
        )
        let response = try await client.memberships.update(
            id: "id",
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func applyPromoCode1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "account": {
                    "banner_image_url": "banner_image_url",
                    "id": "biz_xxxxxxxxxxxxxx",
                    "logo_url": "https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx",
                    "route": "shine-time-auto-detailing",
                    "title": "Shine Time Auto Detailing"
                  },
                  "affiliate": {
                    "applies_to_payments": "first_payment",
                    "commission_amount": {
                      "amount": "-1234.56",
                      "currency": "usd",
                      "decimals": 2,
                      "display_decimals": 2
                    },
                    "commission_percentage": 1.1,
                    "commission_source": "custom",
                    "commission_type": "flat_fee",
                    "enabled": true,
                    "id": "id",
                    "user_id": "user_id"
                  },
                  "billing_period_days": 30,
                  "cancel_at_period_end": false,
                  "cancel_discount": {
                    "code": "code",
                    "discounted_payments": 1,
                    "discounted_renewal_price": {
                      "amount": "-1234.56",
                      "currency": "usd",
                      "decimals": 2,
                      "display_decimals": 2
                    },
                    "percentage": 1,
                    "promo_code_id": "promo_code_id",
                    "renewal_price": {
                      "amount": "-1234.56",
                      "currency": "usd",
                      "decimals": 2,
                      "display_decimals": 2
                    }
                  },
                  "cancel_option": "too_expensive",
                  "canceled_at": "2026-01-01T12:00:00.000Z",
                  "cancellation_reason": "Too expensive",
                  "cancels_at": "cancels_at",
                  "collection_method": "charge_automatically",
                  "created_at": "2026-01-01T12:00:00.000Z",
                  "current_period_end": "2026-01-01T12:00:00.000Z",
                  "current_period_start": "2026-01-01T12:00:00.000Z",
                  "expires_at": "2026-01-01T12:00:00.000Z",
                  "external_accounts": [
                    {
                      "external_id": "7012345678",
                      "platform": "discord",
                      "username": "telegram_username1"
                    }
                  ],
                  "feedback_option": {
                    "label": "The wash club costs more than I can spend"
                  },
                  "id": "mem_xxxxxxxxxxxxxx",
                  "initial_price": {
                    "amount": "-1234.56",
                    "currency": "usd",
                    "decimals": 2,
                    "display_decimals": 2
                  },
                  "latest_variant_change": {
                    "created_at": "2026-01-01T12:00:00.000Z",
                    "payment_id": "pay_xxxxxxxxxxxxxx",
                    "status": "pending",
                    "variant_id": "plan_xxxxxxxxxxxxxx"
                  },
                  "license_key": "WHOP-XXXX-XXXX-XXXX",
                  "manage_url": "https://whop.com/billing/manage/mber_xxxxxxxxxxxxxx",
                  "member": {
                    "access_level": "no_access",
                    "last_accessed_at": "2026-01-01T12:00:00.000Z",
                    "position": 1767268800000
                  },
                  "member_id": "mber_xxxxxxxxxxxxxx",
                  "metadata": {
                    "seat": "1"
                  },
                  "most_recent_action": "canceled_on",
                  "most_recent_action_at": "2026-01-01T12:00:00.000Z",
                  "phone_number": "+xxxxxxxxxxx",
                  "product": {
                    "id": "prod_xxxxxxxxxxxxxx",
                    "logo_url": "https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx",
                    "title": "Ceramic Coating Package"
                  },
                  "product_id": "prod_xxxxxxxxxxxxxx",
                  "promo_code_id": "promo_xxxxxxxxxxxxxx",
                  "renewal_price": {
                    "amount": "-1234.56",
                    "currency": "usd",
                    "decimals": 2,
                    "display_decimals": 2
                  },
                  "scheduled_variant_id": "scheduled_variant_id",
                  "split_pay_current_payments": 1,
                  "split_pay_required_payments": 1,
                  "status": "trialing",
                  "top_up_eligible": false,
                  "updated_at": "2026-01-01T12:00:00.000Z",
                  "user_id": "user_xxxxxxxxxxxxxx",
                  "variant_id": "plan_xxxxxxxxxxxxxx"
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = Membership(
            account: StorefrontAccount(
                bannerImageUrl: Nullable<String>.value("banner_image_url"),
                id: "biz_xxxxxxxxxxxxxx",
                logoUrl: Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"),
                route: "shine-time-auto-detailing",
                title: "Shine Time Auto Detailing"
            ),
            affiliate: Nullable<MembershipAffiliate>.value(MembershipAffiliate(
                appliesToPayments: MembershipAffiliateAppliesToPayments.firstPayment,
                commissionAmount: Nullable<Money>.value(Money(
                    amount: "-1234.56",
                    currency: "usd",
                    decimals: 2,
                    displayDecimals: 2
                )),
                commissionPercentage: Nullable<Double>.value(1.1),
                commissionSource: MembershipAffiliateCommissionSource.custom,
                commissionType: MembershipAffiliateCommissionType.flatFee,
                enabled: true,
                id: "id",
                userId: "user_id"
            )),
            billingPeriodDays: Nullable<Int>.value(30),
            cancelAtPeriodEnd: false,
            cancelDiscount: Nullable<MembershipCancelDiscount>.value(MembershipCancelDiscount(
                code: "code",
                discountedPayments: Nullable<Int>.value(1),
                discountedRenewalPrice: Money(
                    amount: "-1234.56",
                    currency: "usd",
                    decimals: 2,
                    displayDecimals: 2
                ),
                percentage: Nullable<Int>.value(1),
                promoCodeId: "promo_code_id",
                renewalPrice: Money(
                    amount: "-1234.56",
                    currency: "usd",
                    decimals: 2,
                    displayDecimals: 2
                )
            )),
            cancelOption: Nullable<MembershipCancelOption>.value(MembershipCancelOption.tooExpensive),
            canceledAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            cancellationReason: Nullable<String>.value("Too expensive"),
            cancelsAt: Nullable<String>.value("cancels_at"),
            collectionMethod: Nullable<MembershipCollectionMethod>.value(MembershipCollectionMethod.chargeAutomatically),
            createdAt: "2026-01-01T12:00:00.000Z",
            currentPeriodEnd: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            currentPeriodStart: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            expiresAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            externalAccounts: Nullable<[MembershipExternalAccount]>.value([
                MembershipExternalAccount(
                    externalId: "7012345678",
                    platform: MembershipExternalAccountPlatform.discord,
                    username: Nullable<String>.value("telegram_username1")
                )
            ]),
            feedbackOption: Nullable<MembershipFeedbackOption>.value(MembershipFeedbackOption(
                label: "The wash club costs more than I can spend"
            )),
            id: "mem_xxxxxxxxxxxxxx",
            initialPrice: Money(
                amount: "-1234.56",
                currency: "usd",
                decimals: 2,
                displayDecimals: 2
            ),
            latestVariantChange: Nullable<LatestMembershipVariantChange>.value(LatestMembershipVariantChange(
                createdAt: "2026-01-01T12:00:00.000Z",
                paymentId: "pay_xxxxxxxxxxxxxx",
                status: LatestMembershipVariantChangeStatus.pending,
                variantId: "plan_xxxxxxxxxxxxxx"
            )),
            licenseKey: Nullable<String>.value("WHOP-XXXX-XXXX-XXXX"),
            manageUrl: Nullable<String>.value("https://whop.com/billing/manage/mber_xxxxxxxxxxxxxx"),
            member: Nullable<MembershipMember>.value(MembershipMember(
                accessLevel: MembershipMemberAccessLevel.noAccess,
                lastAccessedAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
                position: Nullable<Double>.value(1767268800000)
            )),
            memberId: Nullable<String>.value("mber_xxxxxxxxxxxxxx"),
            metadata: [
                "seat": JSONValue.string("1")
            ],
            mostRecentAction: Nullable<MembershipMostRecentAction>.value(MembershipMostRecentAction.canceledOn),
            mostRecentActionAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            phoneNumber: Nullable<String>.value("+xxxxxxxxxxx"),
            product: MembershipProduct(
                id: "prod_xxxxxxxxxxxxxx",
                logoUrl: Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"),
                title: "Ceramic Coating Package"
            ),
            productId: "prod_xxxxxxxxxxxxxx",
            promoCodeId: Nullable<String>.value("promo_xxxxxxxxxxxxxx"),
            renewalPrice: Nullable<Money>.value(Money(
                amount: "-1234.56",
                currency: "usd",
                decimals: 2,
                displayDecimals: 2
            )),
            scheduledVariantId: Nullable<String>.value("scheduled_variant_id"),
            splitPayCurrentPayments: Nullable<Int>.value(1),
            splitPayRequiredPayments: Nullable<Int>.value(1),
            status: MembershipStatus.trialing,
            topUpEligible: false,
            updatedAt: "2026-01-01T12:00:00.000Z",
            userId: Nullable<String>.value("user_xxxxxxxxxxxxxx"),
            variantId: "plan_xxxxxxxxxxxxxx"
        )
        let response = try await client.memberships.applyPromoCode(
            id: "id",
            request: .init(promoCode: "STAY40"),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func applyPromoCode2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "account": {
                    "banner_image_url": "banner_image_url",
                    "id": "id",
                    "logo_url": "logo_url",
                    "route": "route",
                    "title": "title"
                  },
                  "affiliate": {
                    "applies_to_payments": "first_payment",
                    "commission_amount": {
                      "amount": "amount",
                      "currency": "currency",
                      "decimals": 1,
                      "display_decimals": 1
                    },
                    "commission_percentage": 1.1,
                    "commission_source": "custom",
                    "commission_type": "flat_fee",
                    "enabled": true,
                    "id": "id",
                    "user_id": "user_id"
                  },
                  "billing_period_days": 1,
                  "cancel_at_period_end": true,
                  "cancel_discount": {
                    "code": "code",
                    "discounted_payments": 1,
                    "discounted_renewal_price": {
                      "amount": "amount",
                      "currency": "currency",
                      "decimals": 1,
                      "display_decimals": 1
                    },
                    "percentage": 1,
                    "promo_code_id": "promo_code_id",
                    "renewal_price": {
                      "amount": "amount",
                      "currency": "currency",
                      "decimals": 1,
                      "display_decimals": 1
                    }
                  },
                  "cancel_option": "too_expensive",
                  "canceled_at": "canceled_at",
                  "cancellation_reason": "cancellation_reason",
                  "cancels_at": "cancels_at",
                  "collection_method": "charge_automatically",
                  "created_at": "created_at",
                  "current_period_end": "current_period_end",
                  "current_period_start": "current_period_start",
                  "expires_at": "expires_at",
                  "external_accounts": [
                    {
                      "external_id": "external_id",
                      "platform": "discord",
                      "username": "username"
                    },
                    {
                      "external_id": "external_id",
                      "platform": "discord",
                      "username": "username"
                    }
                  ],
                  "feedback_option": {
                    "label": "label"
                  },
                  "id": "id",
                  "initial_price": {
                    "amount": "amount",
                    "currency": "currency",
                    "decimals": 1,
                    "display_decimals": 1
                  },
                  "latest_variant_change": {
                    "created_at": "created_at",
                    "payment_id": "payment_id",
                    "status": "pending",
                    "variant_id": "variant_id"
                  },
                  "license_key": "license_key",
                  "manage_url": "manage_url",
                  "member": {
                    "access_level": "no_access",
                    "last_accessed_at": "last_accessed_at",
                    "position": 1.1
                  },
                  "member_id": "member_id",
                  "metadata": {
                    "metadata": {
                      "key": "value"
                    }
                  },
                  "most_recent_action": "canceled_on",
                  "most_recent_action_at": "most_recent_action_at",
                  "phone_number": "phone_number",
                  "product": {
                    "id": "id",
                    "logo_url": "logo_url",
                    "title": "title"
                  },
                  "product_id": "product_id",
                  "promo_code_id": "promo_code_id",
                  "renewal_price": {
                    "amount": "amount",
                    "currency": "currency",
                    "decimals": 1,
                    "display_decimals": 1
                  },
                  "scheduled_variant_id": "scheduled_variant_id",
                  "split_pay_current_payments": 1,
                  "split_pay_required_payments": 1,
                  "status": "trialing",
                  "top_up_eligible": true,
                  "updated_at": "updated_at",
                  "user_id": "user_id",
                  "variant_id": "variant_id"
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = Membership(
            account: StorefrontAccount(
                bannerImageUrl: Nullable<String>.value("banner_image_url"),
                id: "id",
                logoUrl: Nullable<String>.value("logo_url"),
                route: "route",
                title: "title"
            ),
            affiliate: Nullable<MembershipAffiliate>.value(MembershipAffiliate(
                appliesToPayments: MembershipAffiliateAppliesToPayments.firstPayment,
                commissionAmount: Nullable<Money>.value(Money(
                    amount: "amount",
                    currency: "currency",
                    decimals: 1,
                    displayDecimals: 1
                )),
                commissionPercentage: Nullable<Double>.value(1.1),
                commissionSource: MembershipAffiliateCommissionSource.custom,
                commissionType: MembershipAffiliateCommissionType.flatFee,
                enabled: true,
                id: "id",
                userId: "user_id"
            )),
            billingPeriodDays: Nullable<Int>.value(1),
            cancelAtPeriodEnd: true,
            cancelDiscount: Nullable<MembershipCancelDiscount>.value(MembershipCancelDiscount(
                code: "code",
                discountedPayments: Nullable<Int>.value(1),
                discountedRenewalPrice: Money(
                    amount: "amount",
                    currency: "currency",
                    decimals: 1,
                    displayDecimals: 1
                ),
                percentage: Nullable<Int>.value(1),
                promoCodeId: "promo_code_id",
                renewalPrice: Money(
                    amount: "amount",
                    currency: "currency",
                    decimals: 1,
                    displayDecimals: 1
                )
            )),
            cancelOption: Nullable<MembershipCancelOption>.value(MembershipCancelOption.tooExpensive),
            canceledAt: Nullable<String>.value("canceled_at"),
            cancellationReason: Nullable<String>.value("cancellation_reason"),
            cancelsAt: Nullable<String>.value("cancels_at"),
            collectionMethod: Nullable<MembershipCollectionMethod>.value(MembershipCollectionMethod.chargeAutomatically),
            createdAt: "created_at",
            currentPeriodEnd: Nullable<String>.value("current_period_end"),
            currentPeriodStart: Nullable<String>.value("current_period_start"),
            expiresAt: Nullable<String>.value("expires_at"),
            externalAccounts: Nullable<[MembershipExternalAccount]>.value([
                MembershipExternalAccount(
                    externalId: "external_id",
                    platform: MembershipExternalAccountPlatform.discord,
                    username: Nullable<String>.value("username")
                ),
                MembershipExternalAccount(
                    externalId: "external_id",
                    platform: MembershipExternalAccountPlatform.discord,
                    username: Nullable<String>.value("username")
                )
            ]),
            feedbackOption: Nullable<MembershipFeedbackOption>.value(MembershipFeedbackOption(
                label: "label"
            )),
            id: "id",
            initialPrice: Money(
                amount: "amount",
                currency: "currency",
                decimals: 1,
                displayDecimals: 1
            ),
            latestVariantChange: Nullable<LatestMembershipVariantChange>.value(LatestMembershipVariantChange(
                createdAt: "created_at",
                paymentId: "payment_id",
                status: LatestMembershipVariantChangeStatus.pending,
                variantId: "variant_id"
            )),
            licenseKey: Nullable<String>.value("license_key"),
            manageUrl: Nullable<String>.value("manage_url"),
            member: Nullable<MembershipMember>.value(MembershipMember(
                accessLevel: MembershipMemberAccessLevel.noAccess,
                lastAccessedAt: Nullable<String>.value("last_accessed_at"),
                position: Nullable<Double>.value(1.1)
            )),
            memberId: Nullable<String>.value("member_id"),
            metadata: [
                "metadata": JSONValue.object(
                    [
                        "key": JSONValue.string("value")
                    ]
                )
            ],
            mostRecentAction: Nullable<MembershipMostRecentAction>.value(MembershipMostRecentAction.canceledOn),
            mostRecentActionAt: Nullable<String>.value("most_recent_action_at"),
            phoneNumber: Nullable<String>.value("phone_number"),
            product: MembershipProduct(
                id: "id",
                logoUrl: Nullable<String>.value("logo_url"),
                title: "title"
            ),
            productId: "product_id",
            promoCodeId: Nullable<String>.value("promo_code_id"),
            renewalPrice: Nullable<Money>.value(Money(
                amount: "amount",
                currency: "currency",
                decimals: 1,
                displayDecimals: 1
            )),
            scheduledVariantId: Nullable<String>.value("scheduled_variant_id"),
            splitPayCurrentPayments: Nullable<Int>.value(1),
            splitPayRequiredPayments: Nullable<Int>.value(1),
            status: MembershipStatus.trialing,
            topUpEligible: true,
            updatedAt: "updated_at",
            userId: Nullable<String>.value("user_id"),
            variantId: "variant_id"
        )
        let response = try await client.memberships.applyPromoCode(
            id: "id",
            request: .init(promoCode: "promo_code"),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func assignAffiliate1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "account": {
                    "banner_image_url": "banner_image_url",
                    "id": "biz_xxxxxxxxxxxxxx",
                    "logo_url": "https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx",
                    "route": "shine-time-auto-detailing",
                    "title": "Shine Time Auto Detailing"
                  },
                  "affiliate": {
                    "applies_to_payments": "first_payment",
                    "commission_amount": {
                      "amount": "-1234.56",
                      "currency": "usd",
                      "decimals": 2,
                      "display_decimals": 2
                    },
                    "commission_percentage": 1.1,
                    "commission_source": "custom",
                    "commission_type": "flat_fee",
                    "enabled": true,
                    "id": "id",
                    "user_id": "user_id"
                  },
                  "billing_period_days": 30,
                  "cancel_at_period_end": false,
                  "cancel_discount": {
                    "code": "code",
                    "discounted_payments": 1,
                    "discounted_renewal_price": {
                      "amount": "-1234.56",
                      "currency": "usd",
                      "decimals": 2,
                      "display_decimals": 2
                    },
                    "percentage": 1,
                    "promo_code_id": "promo_code_id",
                    "renewal_price": {
                      "amount": "-1234.56",
                      "currency": "usd",
                      "decimals": 2,
                      "display_decimals": 2
                    }
                  },
                  "cancel_option": "too_expensive",
                  "canceled_at": "2026-01-01T12:00:00.000Z",
                  "cancellation_reason": "Too expensive",
                  "cancels_at": "cancels_at",
                  "collection_method": "charge_automatically",
                  "created_at": "2026-01-01T12:00:00.000Z",
                  "current_period_end": "2026-01-01T12:00:00.000Z",
                  "current_period_start": "2026-01-01T12:00:00.000Z",
                  "expires_at": "2026-01-01T12:00:00.000Z",
                  "external_accounts": [
                    {
                      "external_id": "7012345678",
                      "platform": "discord",
                      "username": "telegram_username1"
                    }
                  ],
                  "feedback_option": {
                    "label": "The wash club costs more than I can spend"
                  },
                  "id": "mem_xxxxxxxxxxxxxx",
                  "initial_price": {
                    "amount": "-1234.56",
                    "currency": "usd",
                    "decimals": 2,
                    "display_decimals": 2
                  },
                  "latest_variant_change": {
                    "created_at": "2026-01-01T12:00:00.000Z",
                    "payment_id": "pay_xxxxxxxxxxxxxx",
                    "status": "pending",
                    "variant_id": "plan_xxxxxxxxxxxxxx"
                  },
                  "license_key": "WHOP-XXXX-XXXX-XXXX",
                  "manage_url": "https://whop.com/billing/manage/mber_xxxxxxxxxxxxxx",
                  "member": {
                    "access_level": "no_access",
                    "last_accessed_at": "2026-01-01T12:00:00.000Z",
                    "position": 1767268800000
                  },
                  "member_id": "mber_xxxxxxxxxxxxxx",
                  "metadata": {
                    "seat": "1"
                  },
                  "most_recent_action": "canceled_on",
                  "most_recent_action_at": "2026-01-01T12:00:00.000Z",
                  "phone_number": "+xxxxxxxxxxx",
                  "product": {
                    "id": "prod_xxxxxxxxxxxxxx",
                    "logo_url": "https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx",
                    "title": "Ceramic Coating Package"
                  },
                  "product_id": "prod_xxxxxxxxxxxxxx",
                  "promo_code_id": "promo_xxxxxxxxxxxxxx",
                  "renewal_price": {
                    "amount": "-1234.56",
                    "currency": "usd",
                    "decimals": 2,
                    "display_decimals": 2
                  },
                  "scheduled_variant_id": "scheduled_variant_id",
                  "split_pay_current_payments": 1,
                  "split_pay_required_payments": 1,
                  "status": "trialing",
                  "top_up_eligible": false,
                  "updated_at": "2026-01-01T12:00:00.000Z",
                  "user_id": "user_xxxxxxxxxxxxxx",
                  "variant_id": "plan_xxxxxxxxxxxxxx"
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = Membership(
            account: StorefrontAccount(
                bannerImageUrl: Nullable<String>.value("banner_image_url"),
                id: "biz_xxxxxxxxxxxxxx",
                logoUrl: Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"),
                route: "shine-time-auto-detailing",
                title: "Shine Time Auto Detailing"
            ),
            affiliate: Nullable<MembershipAffiliate>.value(MembershipAffiliate(
                appliesToPayments: MembershipAffiliateAppliesToPayments.firstPayment,
                commissionAmount: Nullable<Money>.value(Money(
                    amount: "-1234.56",
                    currency: "usd",
                    decimals: 2,
                    displayDecimals: 2
                )),
                commissionPercentage: Nullable<Double>.value(1.1),
                commissionSource: MembershipAffiliateCommissionSource.custom,
                commissionType: MembershipAffiliateCommissionType.flatFee,
                enabled: true,
                id: "id",
                userId: "user_id"
            )),
            billingPeriodDays: Nullable<Int>.value(30),
            cancelAtPeriodEnd: false,
            cancelDiscount: Nullable<MembershipCancelDiscount>.value(MembershipCancelDiscount(
                code: "code",
                discountedPayments: Nullable<Int>.value(1),
                discountedRenewalPrice: Money(
                    amount: "-1234.56",
                    currency: "usd",
                    decimals: 2,
                    displayDecimals: 2
                ),
                percentage: Nullable<Int>.value(1),
                promoCodeId: "promo_code_id",
                renewalPrice: Money(
                    amount: "-1234.56",
                    currency: "usd",
                    decimals: 2,
                    displayDecimals: 2
                )
            )),
            cancelOption: Nullable<MembershipCancelOption>.value(MembershipCancelOption.tooExpensive),
            canceledAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            cancellationReason: Nullable<String>.value("Too expensive"),
            cancelsAt: Nullable<String>.value("cancels_at"),
            collectionMethod: Nullable<MembershipCollectionMethod>.value(MembershipCollectionMethod.chargeAutomatically),
            createdAt: "2026-01-01T12:00:00.000Z",
            currentPeriodEnd: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            currentPeriodStart: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            expiresAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            externalAccounts: Nullable<[MembershipExternalAccount]>.value([
                MembershipExternalAccount(
                    externalId: "7012345678",
                    platform: MembershipExternalAccountPlatform.discord,
                    username: Nullable<String>.value("telegram_username1")
                )
            ]),
            feedbackOption: Nullable<MembershipFeedbackOption>.value(MembershipFeedbackOption(
                label: "The wash club costs more than I can spend"
            )),
            id: "mem_xxxxxxxxxxxxxx",
            initialPrice: Money(
                amount: "-1234.56",
                currency: "usd",
                decimals: 2,
                displayDecimals: 2
            ),
            latestVariantChange: Nullable<LatestMembershipVariantChange>.value(LatestMembershipVariantChange(
                createdAt: "2026-01-01T12:00:00.000Z",
                paymentId: "pay_xxxxxxxxxxxxxx",
                status: LatestMembershipVariantChangeStatus.pending,
                variantId: "plan_xxxxxxxxxxxxxx"
            )),
            licenseKey: Nullable<String>.value("WHOP-XXXX-XXXX-XXXX"),
            manageUrl: Nullable<String>.value("https://whop.com/billing/manage/mber_xxxxxxxxxxxxxx"),
            member: Nullable<MembershipMember>.value(MembershipMember(
                accessLevel: MembershipMemberAccessLevel.noAccess,
                lastAccessedAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
                position: Nullable<Double>.value(1767268800000)
            )),
            memberId: Nullable<String>.value("mber_xxxxxxxxxxxxxx"),
            metadata: [
                "seat": JSONValue.string("1")
            ],
            mostRecentAction: Nullable<MembershipMostRecentAction>.value(MembershipMostRecentAction.canceledOn),
            mostRecentActionAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            phoneNumber: Nullable<String>.value("+xxxxxxxxxxx"),
            product: MembershipProduct(
                id: "prod_xxxxxxxxxxxxxx",
                logoUrl: Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"),
                title: "Ceramic Coating Package"
            ),
            productId: "prod_xxxxxxxxxxxxxx",
            promoCodeId: Nullable<String>.value("promo_xxxxxxxxxxxxxx"),
            renewalPrice: Nullable<Money>.value(Money(
                amount: "-1234.56",
                currency: "usd",
                decimals: 2,
                displayDecimals: 2
            )),
            scheduledVariantId: Nullable<String>.value("scheduled_variant_id"),
            splitPayCurrentPayments: Nullable<Int>.value(1),
            splitPayRequiredPayments: Nullable<Int>.value(1),
            status: MembershipStatus.trialing,
            topUpEligible: false,
            updatedAt: "2026-01-01T12:00:00.000Z",
            userId: Nullable<String>.value("user_xxxxxxxxxxxxxx"),
            variantId: "plan_xxxxxxxxxxxxxx"
        )
        let response = try await client.memberships.assignAffiliate(
            id: "id",
            request: .init(
                commissionType: .flatFee,
                commissionValue: 5,
                email: "affiliate@example.com"
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func assignAffiliate2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "account": {
                    "banner_image_url": "banner_image_url",
                    "id": "biz_xxxxxxxxxxxxxx",
                    "logo_url": "https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx",
                    "route": "shine-time-auto-detailing",
                    "title": "Shine Time Auto Detailing"
                  },
                  "affiliate": {
                    "applies_to_payments": "first_payment",
                    "commission_amount": {
                      "amount": "-1234.56",
                      "currency": "usd",
                      "decimals": 2,
                      "display_decimals": 2
                    },
                    "commission_percentage": 1.1,
                    "commission_source": "custom",
                    "commission_type": "flat_fee",
                    "enabled": true,
                    "id": "id",
                    "user_id": "user_id"
                  },
                  "billing_period_days": 30,
                  "cancel_at_period_end": false,
                  "cancel_discount": {
                    "code": "code",
                    "discounted_payments": 1,
                    "discounted_renewal_price": {
                      "amount": "-1234.56",
                      "currency": "usd",
                      "decimals": 2,
                      "display_decimals": 2
                    },
                    "percentage": 1,
                    "promo_code_id": "promo_code_id",
                    "renewal_price": {
                      "amount": "-1234.56",
                      "currency": "usd",
                      "decimals": 2,
                      "display_decimals": 2
                    }
                  },
                  "cancel_option": "too_expensive",
                  "canceled_at": "2026-01-01T12:00:00.000Z",
                  "cancellation_reason": "Too expensive",
                  "cancels_at": "cancels_at",
                  "collection_method": "charge_automatically",
                  "created_at": "2026-01-01T12:00:00.000Z",
                  "current_period_end": "2026-01-01T12:00:00.000Z",
                  "current_period_start": "2026-01-01T12:00:00.000Z",
                  "expires_at": "2026-01-01T12:00:00.000Z",
                  "external_accounts": [
                    {
                      "external_id": "7012345678",
                      "platform": "discord",
                      "username": "telegram_username1"
                    }
                  ],
                  "feedback_option": {
                    "label": "The wash club costs more than I can spend"
                  },
                  "id": "mem_xxxxxxxxxxxxxx",
                  "initial_price": {
                    "amount": "-1234.56",
                    "currency": "usd",
                    "decimals": 2,
                    "display_decimals": 2
                  },
                  "latest_variant_change": {
                    "created_at": "2026-01-01T12:00:00.000Z",
                    "payment_id": "pay_xxxxxxxxxxxxxx",
                    "status": "pending",
                    "variant_id": "plan_xxxxxxxxxxxxxx"
                  },
                  "license_key": "WHOP-XXXX-XXXX-XXXX",
                  "manage_url": "https://whop.com/billing/manage/mber_xxxxxxxxxxxxxx",
                  "member": {
                    "access_level": "no_access",
                    "last_accessed_at": "2026-01-01T12:00:00.000Z",
                    "position": 1767268800000
                  },
                  "member_id": "mber_xxxxxxxxxxxxxx",
                  "metadata": {
                    "seat": "1"
                  },
                  "most_recent_action": "canceled_on",
                  "most_recent_action_at": "2026-01-01T12:00:00.000Z",
                  "phone_number": "+xxxxxxxxxxx",
                  "product": {
                    "id": "prod_xxxxxxxxxxxxxx",
                    "logo_url": "https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx",
                    "title": "Ceramic Coating Package"
                  },
                  "product_id": "prod_xxxxxxxxxxxxxx",
                  "promo_code_id": "promo_xxxxxxxxxxxxxx",
                  "renewal_price": {
                    "amount": "-1234.56",
                    "currency": "usd",
                    "decimals": 2,
                    "display_decimals": 2
                  },
                  "scheduled_variant_id": "scheduled_variant_id",
                  "split_pay_current_payments": 1,
                  "split_pay_required_payments": 1,
                  "status": "trialing",
                  "top_up_eligible": false,
                  "updated_at": "2026-01-01T12:00:00.000Z",
                  "user_id": "user_xxxxxxxxxxxxxx",
                  "variant_id": "plan_xxxxxxxxxxxxxx"
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = Membership(
            account: StorefrontAccount(
                bannerImageUrl: Nullable<String>.value("banner_image_url"),
                id: "biz_xxxxxxxxxxxxxx",
                logoUrl: Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"),
                route: "shine-time-auto-detailing",
                title: "Shine Time Auto Detailing"
            ),
            affiliate: Nullable<MembershipAffiliate>.value(MembershipAffiliate(
                appliesToPayments: MembershipAffiliateAppliesToPayments.firstPayment,
                commissionAmount: Nullable<Money>.value(Money(
                    amount: "-1234.56",
                    currency: "usd",
                    decimals: 2,
                    displayDecimals: 2
                )),
                commissionPercentage: Nullable<Double>.value(1.1),
                commissionSource: MembershipAffiliateCommissionSource.custom,
                commissionType: MembershipAffiliateCommissionType.flatFee,
                enabled: true,
                id: "id",
                userId: "user_id"
            )),
            billingPeriodDays: Nullable<Int>.value(30),
            cancelAtPeriodEnd: false,
            cancelDiscount: Nullable<MembershipCancelDiscount>.value(MembershipCancelDiscount(
                code: "code",
                discountedPayments: Nullable<Int>.value(1),
                discountedRenewalPrice: Money(
                    amount: "-1234.56",
                    currency: "usd",
                    decimals: 2,
                    displayDecimals: 2
                ),
                percentage: Nullable<Int>.value(1),
                promoCodeId: "promo_code_id",
                renewalPrice: Money(
                    amount: "-1234.56",
                    currency: "usd",
                    decimals: 2,
                    displayDecimals: 2
                )
            )),
            cancelOption: Nullable<MembershipCancelOption>.value(MembershipCancelOption.tooExpensive),
            canceledAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            cancellationReason: Nullable<String>.value("Too expensive"),
            cancelsAt: Nullable<String>.value("cancels_at"),
            collectionMethod: Nullable<MembershipCollectionMethod>.value(MembershipCollectionMethod.chargeAutomatically),
            createdAt: "2026-01-01T12:00:00.000Z",
            currentPeriodEnd: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            currentPeriodStart: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            expiresAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            externalAccounts: Nullable<[MembershipExternalAccount]>.value([
                MembershipExternalAccount(
                    externalId: "7012345678",
                    platform: MembershipExternalAccountPlatform.discord,
                    username: Nullable<String>.value("telegram_username1")
                )
            ]),
            feedbackOption: Nullable<MembershipFeedbackOption>.value(MembershipFeedbackOption(
                label: "The wash club costs more than I can spend"
            )),
            id: "mem_xxxxxxxxxxxxxx",
            initialPrice: Money(
                amount: "-1234.56",
                currency: "usd",
                decimals: 2,
                displayDecimals: 2
            ),
            latestVariantChange: Nullable<LatestMembershipVariantChange>.value(LatestMembershipVariantChange(
                createdAt: "2026-01-01T12:00:00.000Z",
                paymentId: "pay_xxxxxxxxxxxxxx",
                status: LatestMembershipVariantChangeStatus.pending,
                variantId: "plan_xxxxxxxxxxxxxx"
            )),
            licenseKey: Nullable<String>.value("WHOP-XXXX-XXXX-XXXX"),
            manageUrl: Nullable<String>.value("https://whop.com/billing/manage/mber_xxxxxxxxxxxxxx"),
            member: Nullable<MembershipMember>.value(MembershipMember(
                accessLevel: MembershipMemberAccessLevel.noAccess,
                lastAccessedAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
                position: Nullable<Double>.value(1767268800000)
            )),
            memberId: Nullable<String>.value("mber_xxxxxxxxxxxxxx"),
            metadata: [
                "seat": JSONValue.string("1")
            ],
            mostRecentAction: Nullable<MembershipMostRecentAction>.value(MembershipMostRecentAction.canceledOn),
            mostRecentActionAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            phoneNumber: Nullable<String>.value("+xxxxxxxxxxx"),
            product: MembershipProduct(
                id: "prod_xxxxxxxxxxxxxx",
                logoUrl: Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"),
                title: "Ceramic Coating Package"
            ),
            productId: "prod_xxxxxxxxxxxxxx",
            promoCodeId: Nullable<String>.value("promo_xxxxxxxxxxxxxx"),
            renewalPrice: Nullable<Money>.value(Money(
                amount: "-1234.56",
                currency: "usd",
                decimals: 2,
                displayDecimals: 2
            )),
            scheduledVariantId: Nullable<String>.value("scheduled_variant_id"),
            splitPayCurrentPayments: Nullable<Int>.value(1),
            splitPayRequiredPayments: Nullable<Int>.value(1),
            status: MembershipStatus.trialing,
            topUpEligible: false,
            updatedAt: "2026-01-01T12:00:00.000Z",
            userId: Nullable<String>.value("user_xxxxxxxxxxxxxx"),
            variantId: "plan_xxxxxxxxxxxxxx"
        )
        let response = try await client.memberships.assignAffiliate(
            id: "id",
            request: .init(
                commissionType: .percentage,
                commissionValue: 20,
                userId: "user_xxxxxxxxxxxxx"
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func assignAffiliate3() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "account": {
                    "banner_image_url": "banner_image_url",
                    "id": "id",
                    "logo_url": "logo_url",
                    "route": "route",
                    "title": "title"
                  },
                  "affiliate": {
                    "applies_to_payments": "first_payment",
                    "commission_amount": {
                      "amount": "amount",
                      "currency": "currency",
                      "decimals": 1,
                      "display_decimals": 1
                    },
                    "commission_percentage": 1.1,
                    "commission_source": "custom",
                    "commission_type": "flat_fee",
                    "enabled": true,
                    "id": "id",
                    "user_id": "user_id"
                  },
                  "billing_period_days": 1,
                  "cancel_at_period_end": true,
                  "cancel_discount": {
                    "code": "code",
                    "discounted_payments": 1,
                    "discounted_renewal_price": {
                      "amount": "amount",
                      "currency": "currency",
                      "decimals": 1,
                      "display_decimals": 1
                    },
                    "percentage": 1,
                    "promo_code_id": "promo_code_id",
                    "renewal_price": {
                      "amount": "amount",
                      "currency": "currency",
                      "decimals": 1,
                      "display_decimals": 1
                    }
                  },
                  "cancel_option": "too_expensive",
                  "canceled_at": "canceled_at",
                  "cancellation_reason": "cancellation_reason",
                  "cancels_at": "cancels_at",
                  "collection_method": "charge_automatically",
                  "created_at": "created_at",
                  "current_period_end": "current_period_end",
                  "current_period_start": "current_period_start",
                  "expires_at": "expires_at",
                  "external_accounts": [
                    {
                      "external_id": "external_id",
                      "platform": "discord",
                      "username": "username"
                    },
                    {
                      "external_id": "external_id",
                      "platform": "discord",
                      "username": "username"
                    }
                  ],
                  "feedback_option": {
                    "label": "label"
                  },
                  "id": "id",
                  "initial_price": {
                    "amount": "amount",
                    "currency": "currency",
                    "decimals": 1,
                    "display_decimals": 1
                  },
                  "latest_variant_change": {
                    "created_at": "created_at",
                    "payment_id": "payment_id",
                    "status": "pending",
                    "variant_id": "variant_id"
                  },
                  "license_key": "license_key",
                  "manage_url": "manage_url",
                  "member": {
                    "access_level": "no_access",
                    "last_accessed_at": "last_accessed_at",
                    "position": 1.1
                  },
                  "member_id": "member_id",
                  "metadata": {
                    "metadata": {
                      "key": "value"
                    }
                  },
                  "most_recent_action": "canceled_on",
                  "most_recent_action_at": "most_recent_action_at",
                  "phone_number": "phone_number",
                  "product": {
                    "id": "id",
                    "logo_url": "logo_url",
                    "title": "title"
                  },
                  "product_id": "product_id",
                  "promo_code_id": "promo_code_id",
                  "renewal_price": {
                    "amount": "amount",
                    "currency": "currency",
                    "decimals": 1,
                    "display_decimals": 1
                  },
                  "scheduled_variant_id": "scheduled_variant_id",
                  "split_pay_current_payments": 1,
                  "split_pay_required_payments": 1,
                  "status": "trialing",
                  "top_up_eligible": true,
                  "updated_at": "updated_at",
                  "user_id": "user_id",
                  "variant_id": "variant_id"
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = Membership(
            account: StorefrontAccount(
                bannerImageUrl: Nullable<String>.value("banner_image_url"),
                id: "id",
                logoUrl: Nullable<String>.value("logo_url"),
                route: "route",
                title: "title"
            ),
            affiliate: Nullable<MembershipAffiliate>.value(MembershipAffiliate(
                appliesToPayments: MembershipAffiliateAppliesToPayments.firstPayment,
                commissionAmount: Nullable<Money>.value(Money(
                    amount: "amount",
                    currency: "currency",
                    decimals: 1,
                    displayDecimals: 1
                )),
                commissionPercentage: Nullable<Double>.value(1.1),
                commissionSource: MembershipAffiliateCommissionSource.custom,
                commissionType: MembershipAffiliateCommissionType.flatFee,
                enabled: true,
                id: "id",
                userId: "user_id"
            )),
            billingPeriodDays: Nullable<Int>.value(1),
            cancelAtPeriodEnd: true,
            cancelDiscount: Nullable<MembershipCancelDiscount>.value(MembershipCancelDiscount(
                code: "code",
                discountedPayments: Nullable<Int>.value(1),
                discountedRenewalPrice: Money(
                    amount: "amount",
                    currency: "currency",
                    decimals: 1,
                    displayDecimals: 1
                ),
                percentage: Nullable<Int>.value(1),
                promoCodeId: "promo_code_id",
                renewalPrice: Money(
                    amount: "amount",
                    currency: "currency",
                    decimals: 1,
                    displayDecimals: 1
                )
            )),
            cancelOption: Nullable<MembershipCancelOption>.value(MembershipCancelOption.tooExpensive),
            canceledAt: Nullable<String>.value("canceled_at"),
            cancellationReason: Nullable<String>.value("cancellation_reason"),
            cancelsAt: Nullable<String>.value("cancels_at"),
            collectionMethod: Nullable<MembershipCollectionMethod>.value(MembershipCollectionMethod.chargeAutomatically),
            createdAt: "created_at",
            currentPeriodEnd: Nullable<String>.value("current_period_end"),
            currentPeriodStart: Nullable<String>.value("current_period_start"),
            expiresAt: Nullable<String>.value("expires_at"),
            externalAccounts: Nullable<[MembershipExternalAccount]>.value([
                MembershipExternalAccount(
                    externalId: "external_id",
                    platform: MembershipExternalAccountPlatform.discord,
                    username: Nullable<String>.value("username")
                ),
                MembershipExternalAccount(
                    externalId: "external_id",
                    platform: MembershipExternalAccountPlatform.discord,
                    username: Nullable<String>.value("username")
                )
            ]),
            feedbackOption: Nullable<MembershipFeedbackOption>.value(MembershipFeedbackOption(
                label: "label"
            )),
            id: "id",
            initialPrice: Money(
                amount: "amount",
                currency: "currency",
                decimals: 1,
                displayDecimals: 1
            ),
            latestVariantChange: Nullable<LatestMembershipVariantChange>.value(LatestMembershipVariantChange(
                createdAt: "created_at",
                paymentId: "payment_id",
                status: LatestMembershipVariantChangeStatus.pending,
                variantId: "variant_id"
            )),
            licenseKey: Nullable<String>.value("license_key"),
            manageUrl: Nullable<String>.value("manage_url"),
            member: Nullable<MembershipMember>.value(MembershipMember(
                accessLevel: MembershipMemberAccessLevel.noAccess,
                lastAccessedAt: Nullable<String>.value("last_accessed_at"),
                position: Nullable<Double>.value(1.1)
            )),
            memberId: Nullable<String>.value("member_id"),
            metadata: [
                "metadata": JSONValue.object(
                    [
                        "key": JSONValue.string("value")
                    ]
                )
            ],
            mostRecentAction: Nullable<MembershipMostRecentAction>.value(MembershipMostRecentAction.canceledOn),
            mostRecentActionAt: Nullable<String>.value("most_recent_action_at"),
            phoneNumber: Nullable<String>.value("phone_number"),
            product: MembershipProduct(
                id: "id",
                logoUrl: Nullable<String>.value("logo_url"),
                title: "title"
            ),
            productId: "product_id",
            promoCodeId: Nullable<String>.value("promo_code_id"),
            renewalPrice: Nullable<Money>.value(Money(
                amount: "amount",
                currency: "currency",
                decimals: 1,
                displayDecimals: 1
            )),
            scheduledVariantId: Nullable<String>.value("scheduled_variant_id"),
            splitPayCurrentPayments: Nullable<Int>.value(1),
            splitPayRequiredPayments: Nullable<Int>.value(1),
            status: MembershipStatus.trialing,
            topUpEligible: true,
            updatedAt: "updated_at",
            userId: Nullable<String>.value("user_id"),
            variantId: "variant_id"
        )
        let response = try await client.memberships.assignAffiliate(
            id: "id",
            request: .init(
                commissionType: .flatFee,
                commissionValue: 1.1
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func cancel1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "account": {
                    "banner_image_url": "banner_image_url",
                    "id": "biz_xxxxxxxxxxxxxx",
                    "logo_url": "https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx",
                    "route": "shine-time-auto-detailing",
                    "title": "Shine Time Auto Detailing"
                  },
                  "affiliate": {
                    "applies_to_payments": "first_payment",
                    "commission_amount": {
                      "amount": "-1234.56",
                      "currency": "usd",
                      "decimals": 2,
                      "display_decimals": 2
                    },
                    "commission_percentage": 1.1,
                    "commission_source": "custom",
                    "commission_type": "flat_fee",
                    "enabled": true,
                    "id": "id",
                    "user_id": "user_id"
                  },
                  "billing_period_days": 30,
                  "cancel_at_period_end": false,
                  "cancel_discount": {
                    "code": "code",
                    "discounted_payments": 1,
                    "discounted_renewal_price": {
                      "amount": "-1234.56",
                      "currency": "usd",
                      "decimals": 2,
                      "display_decimals": 2
                    },
                    "percentage": 1,
                    "promo_code_id": "promo_code_id",
                    "renewal_price": {
                      "amount": "-1234.56",
                      "currency": "usd",
                      "decimals": 2,
                      "display_decimals": 2
                    }
                  },
                  "cancel_option": "too_expensive",
                  "canceled_at": "2026-01-01T12:00:00.000Z",
                  "cancellation_reason": "Too expensive",
                  "cancels_at": "cancels_at",
                  "collection_method": "charge_automatically",
                  "created_at": "2026-01-01T12:00:00.000Z",
                  "current_period_end": "2026-01-01T12:00:00.000Z",
                  "current_period_start": "2026-01-01T12:00:00.000Z",
                  "expires_at": "2026-01-01T12:00:00.000Z",
                  "external_accounts": [
                    {
                      "external_id": "7012345678",
                      "platform": "discord",
                      "username": "telegram_username1"
                    }
                  ],
                  "feedback_option": {
                    "label": "The wash club costs more than I can spend"
                  },
                  "id": "mem_xxxxxxxxxxxxxx",
                  "initial_price": {
                    "amount": "-1234.56",
                    "currency": "usd",
                    "decimals": 2,
                    "display_decimals": 2
                  },
                  "latest_variant_change": {
                    "created_at": "2026-01-01T12:00:00.000Z",
                    "payment_id": "pay_xxxxxxxxxxxxxx",
                    "status": "pending",
                    "variant_id": "plan_xxxxxxxxxxxxxx"
                  },
                  "license_key": "WHOP-XXXX-XXXX-XXXX",
                  "manage_url": "https://whop.com/billing/manage/mber_xxxxxxxxxxxxxx",
                  "member": {
                    "access_level": "no_access",
                    "last_accessed_at": "2026-01-01T12:00:00.000Z",
                    "position": 1767268800000
                  },
                  "member_id": "mber_xxxxxxxxxxxxxx",
                  "metadata": {
                    "seat": "1"
                  },
                  "most_recent_action": "canceled_on",
                  "most_recent_action_at": "2026-01-01T12:00:00.000Z",
                  "phone_number": "+xxxxxxxxxxx",
                  "product": {
                    "id": "prod_xxxxxxxxxxxxxx",
                    "logo_url": "https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx",
                    "title": "Ceramic Coating Package"
                  },
                  "product_id": "prod_xxxxxxxxxxxxxx",
                  "promo_code_id": "promo_xxxxxxxxxxxxxx",
                  "renewal_price": {
                    "amount": "-1234.56",
                    "currency": "usd",
                    "decimals": 2,
                    "display_decimals": 2
                  },
                  "scheduled_variant_id": "scheduled_variant_id",
                  "split_pay_current_payments": 1,
                  "split_pay_required_payments": 1,
                  "status": "trialing",
                  "top_up_eligible": false,
                  "updated_at": "2026-01-01T12:00:00.000Z",
                  "user_id": "user_xxxxxxxxxxxxxx",
                  "variant_id": "plan_xxxxxxxxxxxxxx"
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = Membership(
            account: StorefrontAccount(
                bannerImageUrl: Nullable<String>.value("banner_image_url"),
                id: "biz_xxxxxxxxxxxxxx",
                logoUrl: Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"),
                route: "shine-time-auto-detailing",
                title: "Shine Time Auto Detailing"
            ),
            affiliate: Nullable<MembershipAffiliate>.value(MembershipAffiliate(
                appliesToPayments: MembershipAffiliateAppliesToPayments.firstPayment,
                commissionAmount: Nullable<Money>.value(Money(
                    amount: "-1234.56",
                    currency: "usd",
                    decimals: 2,
                    displayDecimals: 2
                )),
                commissionPercentage: Nullable<Double>.value(1.1),
                commissionSource: MembershipAffiliateCommissionSource.custom,
                commissionType: MembershipAffiliateCommissionType.flatFee,
                enabled: true,
                id: "id",
                userId: "user_id"
            )),
            billingPeriodDays: Nullable<Int>.value(30),
            cancelAtPeriodEnd: false,
            cancelDiscount: Nullable<MembershipCancelDiscount>.value(MembershipCancelDiscount(
                code: "code",
                discountedPayments: Nullable<Int>.value(1),
                discountedRenewalPrice: Money(
                    amount: "-1234.56",
                    currency: "usd",
                    decimals: 2,
                    displayDecimals: 2
                ),
                percentage: Nullable<Int>.value(1),
                promoCodeId: "promo_code_id",
                renewalPrice: Money(
                    amount: "-1234.56",
                    currency: "usd",
                    decimals: 2,
                    displayDecimals: 2
                )
            )),
            cancelOption: Nullable<MembershipCancelOption>.value(MembershipCancelOption.tooExpensive),
            canceledAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            cancellationReason: Nullable<String>.value("Too expensive"),
            cancelsAt: Nullable<String>.value("cancels_at"),
            collectionMethod: Nullable<MembershipCollectionMethod>.value(MembershipCollectionMethod.chargeAutomatically),
            createdAt: "2026-01-01T12:00:00.000Z",
            currentPeriodEnd: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            currentPeriodStart: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            expiresAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            externalAccounts: Nullable<[MembershipExternalAccount]>.value([
                MembershipExternalAccount(
                    externalId: "7012345678",
                    platform: MembershipExternalAccountPlatform.discord,
                    username: Nullable<String>.value("telegram_username1")
                )
            ]),
            feedbackOption: Nullable<MembershipFeedbackOption>.value(MembershipFeedbackOption(
                label: "The wash club costs more than I can spend"
            )),
            id: "mem_xxxxxxxxxxxxxx",
            initialPrice: Money(
                amount: "-1234.56",
                currency: "usd",
                decimals: 2,
                displayDecimals: 2
            ),
            latestVariantChange: Nullable<LatestMembershipVariantChange>.value(LatestMembershipVariantChange(
                createdAt: "2026-01-01T12:00:00.000Z",
                paymentId: "pay_xxxxxxxxxxxxxx",
                status: LatestMembershipVariantChangeStatus.pending,
                variantId: "plan_xxxxxxxxxxxxxx"
            )),
            licenseKey: Nullable<String>.value("WHOP-XXXX-XXXX-XXXX"),
            manageUrl: Nullable<String>.value("https://whop.com/billing/manage/mber_xxxxxxxxxxxxxx"),
            member: Nullable<MembershipMember>.value(MembershipMember(
                accessLevel: MembershipMemberAccessLevel.noAccess,
                lastAccessedAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
                position: Nullable<Double>.value(1767268800000)
            )),
            memberId: Nullable<String>.value("mber_xxxxxxxxxxxxxx"),
            metadata: [
                "seat": JSONValue.string("1")
            ],
            mostRecentAction: Nullable<MembershipMostRecentAction>.value(MembershipMostRecentAction.canceledOn),
            mostRecentActionAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            phoneNumber: Nullable<String>.value("+xxxxxxxxxxx"),
            product: MembershipProduct(
                id: "prod_xxxxxxxxxxxxxx",
                logoUrl: Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"),
                title: "Ceramic Coating Package"
            ),
            productId: "prod_xxxxxxxxxxxxxx",
            promoCodeId: Nullable<String>.value("promo_xxxxxxxxxxxxxx"),
            renewalPrice: Nullable<Money>.value(Money(
                amount: "-1234.56",
                currency: "usd",
                decimals: 2,
                displayDecimals: 2
            )),
            scheduledVariantId: Nullable<String>.value("scheduled_variant_id"),
            splitPayCurrentPayments: Nullable<Int>.value(1),
            splitPayRequiredPayments: Nullable<Int>.value(1),
            status: MembershipStatus.trialing,
            topUpEligible: false,
            updatedAt: "2026-01-01T12:00:00.000Z",
            userId: Nullable<String>.value("user_xxxxxxxxxxxxxx"),
            variantId: "plan_xxxxxxxxxxxxxx"
        )
        let response = try await client.memberships.cancel(
            id: "id",
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func cancel2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "account": {
                    "banner_image_url": "banner_image_url",
                    "id": "id",
                    "logo_url": "logo_url",
                    "route": "route",
                    "title": "title"
                  },
                  "affiliate": {
                    "applies_to_payments": "first_payment",
                    "commission_amount": {
                      "amount": "amount",
                      "currency": "currency",
                      "decimals": 1,
                      "display_decimals": 1
                    },
                    "commission_percentage": 1.1,
                    "commission_source": "custom",
                    "commission_type": "flat_fee",
                    "enabled": true,
                    "id": "id",
                    "user_id": "user_id"
                  },
                  "billing_period_days": 1,
                  "cancel_at_period_end": true,
                  "cancel_discount": {
                    "code": "code",
                    "discounted_payments": 1,
                    "discounted_renewal_price": {
                      "amount": "amount",
                      "currency": "currency",
                      "decimals": 1,
                      "display_decimals": 1
                    },
                    "percentage": 1,
                    "promo_code_id": "promo_code_id",
                    "renewal_price": {
                      "amount": "amount",
                      "currency": "currency",
                      "decimals": 1,
                      "display_decimals": 1
                    }
                  },
                  "cancel_option": "too_expensive",
                  "canceled_at": "canceled_at",
                  "cancellation_reason": "cancellation_reason",
                  "cancels_at": "cancels_at",
                  "collection_method": "charge_automatically",
                  "created_at": "created_at",
                  "current_period_end": "current_period_end",
                  "current_period_start": "current_period_start",
                  "expires_at": "expires_at",
                  "external_accounts": [
                    {
                      "external_id": "external_id",
                      "platform": "discord",
                      "username": "username"
                    },
                    {
                      "external_id": "external_id",
                      "platform": "discord",
                      "username": "username"
                    }
                  ],
                  "feedback_option": {
                    "label": "label"
                  },
                  "id": "id",
                  "initial_price": {
                    "amount": "amount",
                    "currency": "currency",
                    "decimals": 1,
                    "display_decimals": 1
                  },
                  "latest_variant_change": {
                    "created_at": "created_at",
                    "payment_id": "payment_id",
                    "status": "pending",
                    "variant_id": "variant_id"
                  },
                  "license_key": "license_key",
                  "manage_url": "manage_url",
                  "member": {
                    "access_level": "no_access",
                    "last_accessed_at": "last_accessed_at",
                    "position": 1.1
                  },
                  "member_id": "member_id",
                  "metadata": {
                    "metadata": {
                      "key": "value"
                    }
                  },
                  "most_recent_action": "canceled_on",
                  "most_recent_action_at": "most_recent_action_at",
                  "phone_number": "phone_number",
                  "product": {
                    "id": "id",
                    "logo_url": "logo_url",
                    "title": "title"
                  },
                  "product_id": "product_id",
                  "promo_code_id": "promo_code_id",
                  "renewal_price": {
                    "amount": "amount",
                    "currency": "currency",
                    "decimals": 1,
                    "display_decimals": 1
                  },
                  "scheduled_variant_id": "scheduled_variant_id",
                  "split_pay_current_payments": 1,
                  "split_pay_required_payments": 1,
                  "status": "trialing",
                  "top_up_eligible": true,
                  "updated_at": "updated_at",
                  "user_id": "user_id",
                  "variant_id": "variant_id"
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = Membership(
            account: StorefrontAccount(
                bannerImageUrl: Nullable<String>.value("banner_image_url"),
                id: "id",
                logoUrl: Nullable<String>.value("logo_url"),
                route: "route",
                title: "title"
            ),
            affiliate: Nullable<MembershipAffiliate>.value(MembershipAffiliate(
                appliesToPayments: MembershipAffiliateAppliesToPayments.firstPayment,
                commissionAmount: Nullable<Money>.value(Money(
                    amount: "amount",
                    currency: "currency",
                    decimals: 1,
                    displayDecimals: 1
                )),
                commissionPercentage: Nullable<Double>.value(1.1),
                commissionSource: MembershipAffiliateCommissionSource.custom,
                commissionType: MembershipAffiliateCommissionType.flatFee,
                enabled: true,
                id: "id",
                userId: "user_id"
            )),
            billingPeriodDays: Nullable<Int>.value(1),
            cancelAtPeriodEnd: true,
            cancelDiscount: Nullable<MembershipCancelDiscount>.value(MembershipCancelDiscount(
                code: "code",
                discountedPayments: Nullable<Int>.value(1),
                discountedRenewalPrice: Money(
                    amount: "amount",
                    currency: "currency",
                    decimals: 1,
                    displayDecimals: 1
                ),
                percentage: Nullable<Int>.value(1),
                promoCodeId: "promo_code_id",
                renewalPrice: Money(
                    amount: "amount",
                    currency: "currency",
                    decimals: 1,
                    displayDecimals: 1
                )
            )),
            cancelOption: Nullable<MembershipCancelOption>.value(MembershipCancelOption.tooExpensive),
            canceledAt: Nullable<String>.value("canceled_at"),
            cancellationReason: Nullable<String>.value("cancellation_reason"),
            cancelsAt: Nullable<String>.value("cancels_at"),
            collectionMethod: Nullable<MembershipCollectionMethod>.value(MembershipCollectionMethod.chargeAutomatically),
            createdAt: "created_at",
            currentPeriodEnd: Nullable<String>.value("current_period_end"),
            currentPeriodStart: Nullable<String>.value("current_period_start"),
            expiresAt: Nullable<String>.value("expires_at"),
            externalAccounts: Nullable<[MembershipExternalAccount]>.value([
                MembershipExternalAccount(
                    externalId: "external_id",
                    platform: MembershipExternalAccountPlatform.discord,
                    username: Nullable<String>.value("username")
                ),
                MembershipExternalAccount(
                    externalId: "external_id",
                    platform: MembershipExternalAccountPlatform.discord,
                    username: Nullable<String>.value("username")
                )
            ]),
            feedbackOption: Nullable<MembershipFeedbackOption>.value(MembershipFeedbackOption(
                label: "label"
            )),
            id: "id",
            initialPrice: Money(
                amount: "amount",
                currency: "currency",
                decimals: 1,
                displayDecimals: 1
            ),
            latestVariantChange: Nullable<LatestMembershipVariantChange>.value(LatestMembershipVariantChange(
                createdAt: "created_at",
                paymentId: "payment_id",
                status: LatestMembershipVariantChangeStatus.pending,
                variantId: "variant_id"
            )),
            licenseKey: Nullable<String>.value("license_key"),
            manageUrl: Nullable<String>.value("manage_url"),
            member: Nullable<MembershipMember>.value(MembershipMember(
                accessLevel: MembershipMemberAccessLevel.noAccess,
                lastAccessedAt: Nullable<String>.value("last_accessed_at"),
                position: Nullable<Double>.value(1.1)
            )),
            memberId: Nullable<String>.value("member_id"),
            metadata: [
                "metadata": JSONValue.object(
                    [
                        "key": JSONValue.string("value")
                    ]
                )
            ],
            mostRecentAction: Nullable<MembershipMostRecentAction>.value(MembershipMostRecentAction.canceledOn),
            mostRecentActionAt: Nullable<String>.value("most_recent_action_at"),
            phoneNumber: Nullable<String>.value("phone_number"),
            product: MembershipProduct(
                id: "id",
                logoUrl: Nullable<String>.value("logo_url"),
                title: "title"
            ),
            productId: "product_id",
            promoCodeId: Nullable<String>.value("promo_code_id"),
            renewalPrice: Nullable<Money>.value(Money(
                amount: "amount",
                currency: "currency",
                decimals: 1,
                displayDecimals: 1
            )),
            scheduledVariantId: Nullable<String>.value("scheduled_variant_id"),
            splitPayCurrentPayments: Nullable<Int>.value(1),
            splitPayRequiredPayments: Nullable<Int>.value(1),
            status: MembershipStatus.trialing,
            topUpEligible: true,
            updatedAt: "updated_at",
            userId: Nullable<String>.value("user_id"),
            variantId: "variant_id"
        )
        let response = try await client.memberships.cancel(
            id: "id",
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func changeVariant1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "account": {
                    "banner_image_url": null,
                    "id": "biz_xxxxxxxxxxxxxx",
                    "logo_url": null,
                    "route": "project-tools",
                    "title": "Project Tools"
                  },
                  "affiliate": null,
                  "billing_period_days": 30,
                  "cancel_at_period_end": false,
                  "cancel_discount": null,
                  "cancel_option": null,
                  "canceled_at": null,
                  "cancellation_reason": null,
                  "cancels_at": null,
                  "collection_method": "charge_automatically",
                  "created_at": "2026-01-01T12:00:00.000Z",
                  "current_period_end": "2026-01-31T12:00:00.000Z",
                  "current_period_start": "2026-01-01T12:00:00.000Z",
                  "expires_at": null,
                  "external_accounts": null,
                  "feedback_option": null,
                  "id": "mem_xxxxxxxxxxxxxx",
                  "initial_price": {
                    "amount": "0.00",
                    "currency": "usd",
                    "decimals": 2,
                    "display_decimals": 2
                  },
                  "latest_variant_change": null,
                  "license_key": null,
                  "manage_url": "https://whop.com/billing/manage/mber_xxxxxxxxxxxxxx",
                  "member": null,
                  "member_id": "mber_xxxxxxxxxxxxxx",
                  "metadata": {
                    "key": "value"
                  },
                  "most_recent_action": "renewing_on",
                  "most_recent_action_at": "2026-01-01T12:00:00.000Z",
                  "phone_number": null,
                  "product": {
                    "id": "prod_xxxxxxxxxxxxxx",
                    "logo_url": null,
                    "title": "Project Management"
                  },
                  "product_id": "prod_xxxxxxxxxxxxxx",
                  "promo_code_id": null,
                  "renewal_price": {
                    "amount": "80.00",
                    "currency": "usd",
                    "decimals": 2,
                    "display_decimals": 2
                  },
                  "scheduled_variant_id": null,
                  "split_pay_current_payments": null,
                  "split_pay_required_payments": null,
                  "status": "active",
                  "top_up_eligible": false,
                  "updated_at": "2026-01-11T12:00:00.000Z",
                  "user_id": "user_xxxxxxxxxxxxxx",
                  "variant_id": "plan_proxxxxxxxxxxx"
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = Membership(
            account: StorefrontAccount(
                bannerImageUrl: .null,
                id: "biz_xxxxxxxxxxxxxx",
                logoUrl: .null,
                route: "project-tools",
                title: "Project Tools"
            ),
            affiliate: .null,
            billingPeriodDays: Nullable<Int>.value(30),
            cancelAtPeriodEnd: false,
            cancelDiscount: .null,
            cancelOption: .null,
            canceledAt: .null,
            cancellationReason: .null,
            cancelsAt: .null,
            collectionMethod: Nullable<MembershipCollectionMethod>.value(MembershipCollectionMethod.chargeAutomatically),
            createdAt: "2026-01-01T12:00:00.000Z",
            currentPeriodEnd: Nullable<String>.value("2026-01-31T12:00:00.000Z"),
            currentPeriodStart: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            expiresAt: .null,
            externalAccounts: .null,
            feedbackOption: .null,
            id: "mem_xxxxxxxxxxxxxx",
            initialPrice: Money(
                amount: "0.00",
                currency: "usd",
                decimals: 2,
                displayDecimals: 2
            ),
            latestVariantChange: .null,
            licenseKey: .null,
            manageUrl: Nullable<String>.value("https://whop.com/billing/manage/mber_xxxxxxxxxxxxxx"),
            member: .null,
            memberId: Nullable<String>.value("mber_xxxxxxxxxxxxxx"),
            metadata: [
                "key": JSONValue.string("value")
            ],
            mostRecentAction: Nullable<MembershipMostRecentAction>.value(MembershipMostRecentAction.renewingOn),
            mostRecentActionAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            phoneNumber: .null,
            product: MembershipProduct(
                id: "prod_xxxxxxxxxxxxxx",
                logoUrl: .null,
                title: "Project Management"
            ),
            productId: "prod_xxxxxxxxxxxxxx",
            promoCodeId: .null,
            renewalPrice: Nullable<Money>.value(Money(
                amount: "80.00",
                currency: "usd",
                decimals: 2,
                displayDecimals: 2
            )),
            scheduledVariantId: .null,
            splitPayCurrentPayments: .null,
            splitPayRequiredPayments: .null,
            status: MembershipStatus.active,
            topUpEligible: false,
            updatedAt: "2026-01-11T12:00:00.000Z",
            userId: Nullable<String>.value("user_xxxxxxxxxxxxxx"),
            variantId: "plan_proxxxxxxxxxxx"
        )
        let response = try await client.memberships.changeVariant(
            id: "id",
            request: .init(variantId: "plan_xxxxxxxxxxxxxx"),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func changeVariant2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "account": {
                    "banner_image_url": null,
                    "id": "biz_xxxxxxxxxxxxxx",
                    "logo_url": null,
                    "route": "project-tools",
                    "title": "Project Tools"
                  },
                  "affiliate": null,
                  "billing_period_days": 30,
                  "cancel_at_period_end": false,
                  "cancel_discount": null,
                  "cancel_option": null,
                  "canceled_at": null,
                  "cancellation_reason": null,
                  "cancels_at": null,
                  "collection_method": "charge_automatically",
                  "created_at": "2026-01-01T12:00:00.000Z",
                  "current_period_end": "2026-01-31T12:00:00.000Z",
                  "current_period_start": "2026-01-01T12:00:00.000Z",
                  "expires_at": null,
                  "external_accounts": null,
                  "feedback_option": null,
                  "id": "mem_xxxxxxxxxxxxxx",
                  "initial_price": {
                    "amount": "0.00",
                    "currency": "usd",
                    "decimals": 2,
                    "display_decimals": 2
                  },
                  "latest_variant_change": null,
                  "license_key": null,
                  "manage_url": "https://whop.com/billing/manage/mber_xxxxxxxxxxxxxx",
                  "member": null,
                  "member_id": "mber_xxxxxxxxxxxxxx",
                  "metadata": {
                    "key": "value"
                  },
                  "most_recent_action": "renewing_on",
                  "most_recent_action_at": "2026-01-01T12:00:00.000Z",
                  "phone_number": null,
                  "product": {
                    "id": "prod_xxxxxxxxxxxxxx",
                    "logo_url": null,
                    "title": "Project Management"
                  },
                  "product_id": "prod_xxxxxxxxxxxxxx",
                  "promo_code_id": null,
                  "renewal_price": {
                    "amount": "80.00",
                    "currency": "usd",
                    "decimals": 2,
                    "display_decimals": 2
                  },
                  "scheduled_variant_id": null,
                  "split_pay_current_payments": null,
                  "split_pay_required_payments": null,
                  "status": "active",
                  "top_up_eligible": false,
                  "updated_at": "2026-01-11T12:00:00.000Z",
                  "user_id": "user_xxxxxxxxxxxxxx",
                  "variant_id": "plan_proxxxxxxxxxxx"
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = Membership(
            account: StorefrontAccount(
                bannerImageUrl: .null,
                id: "biz_xxxxxxxxxxxxxx",
                logoUrl: .null,
                route: "project-tools",
                title: "Project Tools"
            ),
            affiliate: .null,
            billingPeriodDays: Nullable<Int>.value(30),
            cancelAtPeriodEnd: false,
            cancelDiscount: .null,
            cancelOption: .null,
            canceledAt: .null,
            cancellationReason: .null,
            cancelsAt: .null,
            collectionMethod: Nullable<MembershipCollectionMethod>.value(MembershipCollectionMethod.chargeAutomatically),
            createdAt: "2026-01-01T12:00:00.000Z",
            currentPeriodEnd: Nullable<String>.value("2026-01-31T12:00:00.000Z"),
            currentPeriodStart: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            expiresAt: .null,
            externalAccounts: .null,
            feedbackOption: .null,
            id: "mem_xxxxxxxxxxxxxx",
            initialPrice: Money(
                amount: "0.00",
                currency: "usd",
                decimals: 2,
                displayDecimals: 2
            ),
            latestVariantChange: .null,
            licenseKey: .null,
            manageUrl: Nullable<String>.value("https://whop.com/billing/manage/mber_xxxxxxxxxxxxxx"),
            member: .null,
            memberId: Nullable<String>.value("mber_xxxxxxxxxxxxxx"),
            metadata: [
                "key": JSONValue.string("value")
            ],
            mostRecentAction: Nullable<MembershipMostRecentAction>.value(MembershipMostRecentAction.renewingOn),
            mostRecentActionAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            phoneNumber: .null,
            product: MembershipProduct(
                id: "prod_xxxxxxxxxxxxxx",
                logoUrl: .null,
                title: "Project Management"
            ),
            productId: "prod_xxxxxxxxxxxxxx",
            promoCodeId: .null,
            renewalPrice: Nullable<Money>.value(Money(
                amount: "80.00",
                currency: "usd",
                decimals: 2,
                displayDecimals: 2
            )),
            scheduledVariantId: .null,
            splitPayCurrentPayments: .null,
            splitPayRequiredPayments: .null,
            status: MembershipStatus.active,
            topUpEligible: false,
            updatedAt: "2026-01-11T12:00:00.000Z",
            userId: Nullable<String>.value("user_xxxxxxxxxxxxxx"),
            variantId: "plan_proxxxxxxxxxxx"
        )
        let response = try await client.memberships.changeVariant(
            id: "id",
            request: .init(
                prorationBehavior: .chargeNow,
                variantId: "plan_xxxxxxxxxxxxxx"
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func changeVariant3() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "account": {
                    "banner_image_url": "banner_image_url",
                    "id": "id",
                    "logo_url": "logo_url",
                    "route": "route",
                    "title": "title"
                  },
                  "affiliate": {
                    "applies_to_payments": "first_payment",
                    "commission_amount": {
                      "amount": "amount",
                      "currency": "currency",
                      "decimals": 1,
                      "display_decimals": 1
                    },
                    "commission_percentage": 1.1,
                    "commission_source": "custom",
                    "commission_type": "flat_fee",
                    "enabled": true,
                    "id": "id",
                    "user_id": "user_id"
                  },
                  "billing_period_days": 1,
                  "cancel_at_period_end": true,
                  "cancel_discount": {
                    "code": "code",
                    "discounted_payments": 1,
                    "discounted_renewal_price": {
                      "amount": "amount",
                      "currency": "currency",
                      "decimals": 1,
                      "display_decimals": 1
                    },
                    "percentage": 1,
                    "promo_code_id": "promo_code_id",
                    "renewal_price": {
                      "amount": "amount",
                      "currency": "currency",
                      "decimals": 1,
                      "display_decimals": 1
                    }
                  },
                  "cancel_option": "too_expensive",
                  "canceled_at": "canceled_at",
                  "cancellation_reason": "cancellation_reason",
                  "cancels_at": "cancels_at",
                  "collection_method": "charge_automatically",
                  "created_at": "created_at",
                  "current_period_end": "current_period_end",
                  "current_period_start": "current_period_start",
                  "expires_at": "expires_at",
                  "external_accounts": [
                    {
                      "external_id": "external_id",
                      "platform": "discord",
                      "username": "username"
                    },
                    {
                      "external_id": "external_id",
                      "platform": "discord",
                      "username": "username"
                    }
                  ],
                  "feedback_option": {
                    "label": "label"
                  },
                  "id": "id",
                  "initial_price": {
                    "amount": "amount",
                    "currency": "currency",
                    "decimals": 1,
                    "display_decimals": 1
                  },
                  "latest_variant_change": {
                    "created_at": "created_at",
                    "payment_id": "payment_id",
                    "status": "pending",
                    "variant_id": "variant_id"
                  },
                  "license_key": "license_key",
                  "manage_url": "manage_url",
                  "member": {
                    "access_level": "no_access",
                    "last_accessed_at": "last_accessed_at",
                    "position": 1.1
                  },
                  "member_id": "member_id",
                  "metadata": {
                    "metadata": {
                      "key": "value"
                    }
                  },
                  "most_recent_action": "canceled_on",
                  "most_recent_action_at": "most_recent_action_at",
                  "phone_number": "phone_number",
                  "product": {
                    "id": "id",
                    "logo_url": "logo_url",
                    "title": "title"
                  },
                  "product_id": "product_id",
                  "promo_code_id": "promo_code_id",
                  "renewal_price": {
                    "amount": "amount",
                    "currency": "currency",
                    "decimals": 1,
                    "display_decimals": 1
                  },
                  "scheduled_variant_id": "scheduled_variant_id",
                  "split_pay_current_payments": 1,
                  "split_pay_required_payments": 1,
                  "status": "trialing",
                  "top_up_eligible": true,
                  "updated_at": "updated_at",
                  "user_id": "user_id",
                  "variant_id": "variant_id"
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = Membership(
            account: StorefrontAccount(
                bannerImageUrl: Nullable<String>.value("banner_image_url"),
                id: "id",
                logoUrl: Nullable<String>.value("logo_url"),
                route: "route",
                title: "title"
            ),
            affiliate: Nullable<MembershipAffiliate>.value(MembershipAffiliate(
                appliesToPayments: MembershipAffiliateAppliesToPayments.firstPayment,
                commissionAmount: Nullable<Money>.value(Money(
                    amount: "amount",
                    currency: "currency",
                    decimals: 1,
                    displayDecimals: 1
                )),
                commissionPercentage: Nullable<Double>.value(1.1),
                commissionSource: MembershipAffiliateCommissionSource.custom,
                commissionType: MembershipAffiliateCommissionType.flatFee,
                enabled: true,
                id: "id",
                userId: "user_id"
            )),
            billingPeriodDays: Nullable<Int>.value(1),
            cancelAtPeriodEnd: true,
            cancelDiscount: Nullable<MembershipCancelDiscount>.value(MembershipCancelDiscount(
                code: "code",
                discountedPayments: Nullable<Int>.value(1),
                discountedRenewalPrice: Money(
                    amount: "amount",
                    currency: "currency",
                    decimals: 1,
                    displayDecimals: 1
                ),
                percentage: Nullable<Int>.value(1),
                promoCodeId: "promo_code_id",
                renewalPrice: Money(
                    amount: "amount",
                    currency: "currency",
                    decimals: 1,
                    displayDecimals: 1
                )
            )),
            cancelOption: Nullable<MembershipCancelOption>.value(MembershipCancelOption.tooExpensive),
            canceledAt: Nullable<String>.value("canceled_at"),
            cancellationReason: Nullable<String>.value("cancellation_reason"),
            cancelsAt: Nullable<String>.value("cancels_at"),
            collectionMethod: Nullable<MembershipCollectionMethod>.value(MembershipCollectionMethod.chargeAutomatically),
            createdAt: "created_at",
            currentPeriodEnd: Nullable<String>.value("current_period_end"),
            currentPeriodStart: Nullable<String>.value("current_period_start"),
            expiresAt: Nullable<String>.value("expires_at"),
            externalAccounts: Nullable<[MembershipExternalAccount]>.value([
                MembershipExternalAccount(
                    externalId: "external_id",
                    platform: MembershipExternalAccountPlatform.discord,
                    username: Nullable<String>.value("username")
                ),
                MembershipExternalAccount(
                    externalId: "external_id",
                    platform: MembershipExternalAccountPlatform.discord,
                    username: Nullable<String>.value("username")
                )
            ]),
            feedbackOption: Nullable<MembershipFeedbackOption>.value(MembershipFeedbackOption(
                label: "label"
            )),
            id: "id",
            initialPrice: Money(
                amount: "amount",
                currency: "currency",
                decimals: 1,
                displayDecimals: 1
            ),
            latestVariantChange: Nullable<LatestMembershipVariantChange>.value(LatestMembershipVariantChange(
                createdAt: "created_at",
                paymentId: "payment_id",
                status: LatestMembershipVariantChangeStatus.pending,
                variantId: "variant_id"
            )),
            licenseKey: Nullable<String>.value("license_key"),
            manageUrl: Nullable<String>.value("manage_url"),
            member: Nullable<MembershipMember>.value(MembershipMember(
                accessLevel: MembershipMemberAccessLevel.noAccess,
                lastAccessedAt: Nullable<String>.value("last_accessed_at"),
                position: Nullable<Double>.value(1.1)
            )),
            memberId: Nullable<String>.value("member_id"),
            metadata: [
                "metadata": JSONValue.object(
                    [
                        "key": JSONValue.string("value")
                    ]
                )
            ],
            mostRecentAction: Nullable<MembershipMostRecentAction>.value(MembershipMostRecentAction.canceledOn),
            mostRecentActionAt: Nullable<String>.value("most_recent_action_at"),
            phoneNumber: Nullable<String>.value("phone_number"),
            product: MembershipProduct(
                id: "id",
                logoUrl: Nullable<String>.value("logo_url"),
                title: "title"
            ),
            productId: "product_id",
            promoCodeId: Nullable<String>.value("promo_code_id"),
            renewalPrice: Nullable<Money>.value(Money(
                amount: "amount",
                currency: "currency",
                decimals: 1,
                displayDecimals: 1
            )),
            scheduledVariantId: Nullable<String>.value("scheduled_variant_id"),
            splitPayCurrentPayments: Nullable<Int>.value(1),
            splitPayRequiredPayments: Nullable<Int>.value(1),
            status: MembershipStatus.trialing,
            topUpEligible: true,
            updatedAt: "updated_at",
            userId: Nullable<String>.value("user_id"),
            variantId: "variant_id"
        )
        let response = try await client.memberships.changeVariant(
            id: "id",
            request: .init(variantId: "variant_id"),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func extend1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "account": {
                    "banner_image_url": "banner_image_url",
                    "id": "biz_xxxxxxxxxxxxxx",
                    "logo_url": "https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx",
                    "route": "shine-time-auto-detailing",
                    "title": "Shine Time Auto Detailing"
                  },
                  "affiliate": {
                    "applies_to_payments": "first_payment",
                    "commission_amount": {
                      "amount": "-1234.56",
                      "currency": "usd",
                      "decimals": 2,
                      "display_decimals": 2
                    },
                    "commission_percentage": 1.1,
                    "commission_source": "custom",
                    "commission_type": "flat_fee",
                    "enabled": true,
                    "id": "id",
                    "user_id": "user_id"
                  },
                  "billing_period_days": 30,
                  "cancel_at_period_end": false,
                  "cancel_discount": {
                    "code": "code",
                    "discounted_payments": 1,
                    "discounted_renewal_price": {
                      "amount": "-1234.56",
                      "currency": "usd",
                      "decimals": 2,
                      "display_decimals": 2
                    },
                    "percentage": 1,
                    "promo_code_id": "promo_code_id",
                    "renewal_price": {
                      "amount": "-1234.56",
                      "currency": "usd",
                      "decimals": 2,
                      "display_decimals": 2
                    }
                  },
                  "cancel_option": "too_expensive",
                  "canceled_at": "2026-01-01T12:00:00.000Z",
                  "cancellation_reason": "Too expensive",
                  "cancels_at": "cancels_at",
                  "collection_method": "charge_automatically",
                  "created_at": "2026-01-01T12:00:00.000Z",
                  "current_period_end": "2026-01-01T12:00:00.000Z",
                  "current_period_start": "2026-01-01T12:00:00.000Z",
                  "expires_at": "2026-01-01T12:00:00.000Z",
                  "external_accounts": [
                    {
                      "external_id": "7012345678",
                      "platform": "discord",
                      "username": "telegram_username1"
                    }
                  ],
                  "feedback_option": {
                    "label": "The wash club costs more than I can spend"
                  },
                  "id": "mem_xxxxxxxxxxxxxx",
                  "initial_price": {
                    "amount": "-1234.56",
                    "currency": "usd",
                    "decimals": 2,
                    "display_decimals": 2
                  },
                  "latest_variant_change": {
                    "created_at": "2026-01-01T12:00:00.000Z",
                    "payment_id": "pay_xxxxxxxxxxxxxx",
                    "status": "pending",
                    "variant_id": "plan_xxxxxxxxxxxxxx"
                  },
                  "license_key": "WHOP-XXXX-XXXX-XXXX",
                  "manage_url": "https://whop.com/billing/manage/mber_xxxxxxxxxxxxxx",
                  "member": {
                    "access_level": "no_access",
                    "last_accessed_at": "2026-01-01T12:00:00.000Z",
                    "position": 1767268800000
                  },
                  "member_id": "mber_xxxxxxxxxxxxxx",
                  "metadata": {
                    "seat": "1"
                  },
                  "most_recent_action": "canceled_on",
                  "most_recent_action_at": "2026-01-01T12:00:00.000Z",
                  "phone_number": "+xxxxxxxxxxx",
                  "product": {
                    "id": "prod_xxxxxxxxxxxxxx",
                    "logo_url": "https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx",
                    "title": "Ceramic Coating Package"
                  },
                  "product_id": "prod_xxxxxxxxxxxxxx",
                  "promo_code_id": "promo_xxxxxxxxxxxxxx",
                  "renewal_price": {
                    "amount": "-1234.56",
                    "currency": "usd",
                    "decimals": 2,
                    "display_decimals": 2
                  },
                  "scheduled_variant_id": "scheduled_variant_id",
                  "split_pay_current_payments": 1,
                  "split_pay_required_payments": 1,
                  "status": "trialing",
                  "top_up_eligible": false,
                  "updated_at": "2026-01-01T12:00:00.000Z",
                  "user_id": "user_xxxxxxxxxxxxxx",
                  "variant_id": "plan_xxxxxxxxxxxxxx"
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = Membership(
            account: StorefrontAccount(
                bannerImageUrl: Nullable<String>.value("banner_image_url"),
                id: "biz_xxxxxxxxxxxxxx",
                logoUrl: Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"),
                route: "shine-time-auto-detailing",
                title: "Shine Time Auto Detailing"
            ),
            affiliate: Nullable<MembershipAffiliate>.value(MembershipAffiliate(
                appliesToPayments: MembershipAffiliateAppliesToPayments.firstPayment,
                commissionAmount: Nullable<Money>.value(Money(
                    amount: "-1234.56",
                    currency: "usd",
                    decimals: 2,
                    displayDecimals: 2
                )),
                commissionPercentage: Nullable<Double>.value(1.1),
                commissionSource: MembershipAffiliateCommissionSource.custom,
                commissionType: MembershipAffiliateCommissionType.flatFee,
                enabled: true,
                id: "id",
                userId: "user_id"
            )),
            billingPeriodDays: Nullable<Int>.value(30),
            cancelAtPeriodEnd: false,
            cancelDiscount: Nullable<MembershipCancelDiscount>.value(MembershipCancelDiscount(
                code: "code",
                discountedPayments: Nullable<Int>.value(1),
                discountedRenewalPrice: Money(
                    amount: "-1234.56",
                    currency: "usd",
                    decimals: 2,
                    displayDecimals: 2
                ),
                percentage: Nullable<Int>.value(1),
                promoCodeId: "promo_code_id",
                renewalPrice: Money(
                    amount: "-1234.56",
                    currency: "usd",
                    decimals: 2,
                    displayDecimals: 2
                )
            )),
            cancelOption: Nullable<MembershipCancelOption>.value(MembershipCancelOption.tooExpensive),
            canceledAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            cancellationReason: Nullable<String>.value("Too expensive"),
            cancelsAt: Nullable<String>.value("cancels_at"),
            collectionMethod: Nullable<MembershipCollectionMethod>.value(MembershipCollectionMethod.chargeAutomatically),
            createdAt: "2026-01-01T12:00:00.000Z",
            currentPeriodEnd: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            currentPeriodStart: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            expiresAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            externalAccounts: Nullable<[MembershipExternalAccount]>.value([
                MembershipExternalAccount(
                    externalId: "7012345678",
                    platform: MembershipExternalAccountPlatform.discord,
                    username: Nullable<String>.value("telegram_username1")
                )
            ]),
            feedbackOption: Nullable<MembershipFeedbackOption>.value(MembershipFeedbackOption(
                label: "The wash club costs more than I can spend"
            )),
            id: "mem_xxxxxxxxxxxxxx",
            initialPrice: Money(
                amount: "-1234.56",
                currency: "usd",
                decimals: 2,
                displayDecimals: 2
            ),
            latestVariantChange: Nullable<LatestMembershipVariantChange>.value(LatestMembershipVariantChange(
                createdAt: "2026-01-01T12:00:00.000Z",
                paymentId: "pay_xxxxxxxxxxxxxx",
                status: LatestMembershipVariantChangeStatus.pending,
                variantId: "plan_xxxxxxxxxxxxxx"
            )),
            licenseKey: Nullable<String>.value("WHOP-XXXX-XXXX-XXXX"),
            manageUrl: Nullable<String>.value("https://whop.com/billing/manage/mber_xxxxxxxxxxxxxx"),
            member: Nullable<MembershipMember>.value(MembershipMember(
                accessLevel: MembershipMemberAccessLevel.noAccess,
                lastAccessedAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
                position: Nullable<Double>.value(1767268800000)
            )),
            memberId: Nullable<String>.value("mber_xxxxxxxxxxxxxx"),
            metadata: [
                "seat": JSONValue.string("1")
            ],
            mostRecentAction: Nullable<MembershipMostRecentAction>.value(MembershipMostRecentAction.canceledOn),
            mostRecentActionAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            phoneNumber: Nullable<String>.value("+xxxxxxxxxxx"),
            product: MembershipProduct(
                id: "prod_xxxxxxxxxxxxxx",
                logoUrl: Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"),
                title: "Ceramic Coating Package"
            ),
            productId: "prod_xxxxxxxxxxxxxx",
            promoCodeId: Nullable<String>.value("promo_xxxxxxxxxxxxxx"),
            renewalPrice: Nullable<Money>.value(Money(
                amount: "-1234.56",
                currency: "usd",
                decimals: 2,
                displayDecimals: 2
            )),
            scheduledVariantId: Nullable<String>.value("scheduled_variant_id"),
            splitPayCurrentPayments: Nullable<Int>.value(1),
            splitPayRequiredPayments: Nullable<Int>.value(1),
            status: MembershipStatus.trialing,
            topUpEligible: false,
            updatedAt: "2026-01-01T12:00:00.000Z",
            userId: Nullable<String>.value("user_xxxxxxxxxxxxxx"),
            variantId: "plan_xxxxxxxxxxxxxx"
        )
        let response = try await client.memberships.extend(
            id: "id",
            request: .init(days: 7),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func extend2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "account": {
                    "banner_image_url": "banner_image_url",
                    "id": "id",
                    "logo_url": "logo_url",
                    "route": "route",
                    "title": "title"
                  },
                  "affiliate": {
                    "applies_to_payments": "first_payment",
                    "commission_amount": {
                      "amount": "amount",
                      "currency": "currency",
                      "decimals": 1,
                      "display_decimals": 1
                    },
                    "commission_percentage": 1.1,
                    "commission_source": "custom",
                    "commission_type": "flat_fee",
                    "enabled": true,
                    "id": "id",
                    "user_id": "user_id"
                  },
                  "billing_period_days": 1,
                  "cancel_at_period_end": true,
                  "cancel_discount": {
                    "code": "code",
                    "discounted_payments": 1,
                    "discounted_renewal_price": {
                      "amount": "amount",
                      "currency": "currency",
                      "decimals": 1,
                      "display_decimals": 1
                    },
                    "percentage": 1,
                    "promo_code_id": "promo_code_id",
                    "renewal_price": {
                      "amount": "amount",
                      "currency": "currency",
                      "decimals": 1,
                      "display_decimals": 1
                    }
                  },
                  "cancel_option": "too_expensive",
                  "canceled_at": "canceled_at",
                  "cancellation_reason": "cancellation_reason",
                  "cancels_at": "cancels_at",
                  "collection_method": "charge_automatically",
                  "created_at": "created_at",
                  "current_period_end": "current_period_end",
                  "current_period_start": "current_period_start",
                  "expires_at": "expires_at",
                  "external_accounts": [
                    {
                      "external_id": "external_id",
                      "platform": "discord",
                      "username": "username"
                    },
                    {
                      "external_id": "external_id",
                      "platform": "discord",
                      "username": "username"
                    }
                  ],
                  "feedback_option": {
                    "label": "label"
                  },
                  "id": "id",
                  "initial_price": {
                    "amount": "amount",
                    "currency": "currency",
                    "decimals": 1,
                    "display_decimals": 1
                  },
                  "latest_variant_change": {
                    "created_at": "created_at",
                    "payment_id": "payment_id",
                    "status": "pending",
                    "variant_id": "variant_id"
                  },
                  "license_key": "license_key",
                  "manage_url": "manage_url",
                  "member": {
                    "access_level": "no_access",
                    "last_accessed_at": "last_accessed_at",
                    "position": 1.1
                  },
                  "member_id": "member_id",
                  "metadata": {
                    "metadata": {
                      "key": "value"
                    }
                  },
                  "most_recent_action": "canceled_on",
                  "most_recent_action_at": "most_recent_action_at",
                  "phone_number": "phone_number",
                  "product": {
                    "id": "id",
                    "logo_url": "logo_url",
                    "title": "title"
                  },
                  "product_id": "product_id",
                  "promo_code_id": "promo_code_id",
                  "renewal_price": {
                    "amount": "amount",
                    "currency": "currency",
                    "decimals": 1,
                    "display_decimals": 1
                  },
                  "scheduled_variant_id": "scheduled_variant_id",
                  "split_pay_current_payments": 1,
                  "split_pay_required_payments": 1,
                  "status": "trialing",
                  "top_up_eligible": true,
                  "updated_at": "updated_at",
                  "user_id": "user_id",
                  "variant_id": "variant_id"
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = Membership(
            account: StorefrontAccount(
                bannerImageUrl: Nullable<String>.value("banner_image_url"),
                id: "id",
                logoUrl: Nullable<String>.value("logo_url"),
                route: "route",
                title: "title"
            ),
            affiliate: Nullable<MembershipAffiliate>.value(MembershipAffiliate(
                appliesToPayments: MembershipAffiliateAppliesToPayments.firstPayment,
                commissionAmount: Nullable<Money>.value(Money(
                    amount: "amount",
                    currency: "currency",
                    decimals: 1,
                    displayDecimals: 1
                )),
                commissionPercentage: Nullable<Double>.value(1.1),
                commissionSource: MembershipAffiliateCommissionSource.custom,
                commissionType: MembershipAffiliateCommissionType.flatFee,
                enabled: true,
                id: "id",
                userId: "user_id"
            )),
            billingPeriodDays: Nullable<Int>.value(1),
            cancelAtPeriodEnd: true,
            cancelDiscount: Nullable<MembershipCancelDiscount>.value(MembershipCancelDiscount(
                code: "code",
                discountedPayments: Nullable<Int>.value(1),
                discountedRenewalPrice: Money(
                    amount: "amount",
                    currency: "currency",
                    decimals: 1,
                    displayDecimals: 1
                ),
                percentage: Nullable<Int>.value(1),
                promoCodeId: "promo_code_id",
                renewalPrice: Money(
                    amount: "amount",
                    currency: "currency",
                    decimals: 1,
                    displayDecimals: 1
                )
            )),
            cancelOption: Nullable<MembershipCancelOption>.value(MembershipCancelOption.tooExpensive),
            canceledAt: Nullable<String>.value("canceled_at"),
            cancellationReason: Nullable<String>.value("cancellation_reason"),
            cancelsAt: Nullable<String>.value("cancels_at"),
            collectionMethod: Nullable<MembershipCollectionMethod>.value(MembershipCollectionMethod.chargeAutomatically),
            createdAt: "created_at",
            currentPeriodEnd: Nullable<String>.value("current_period_end"),
            currentPeriodStart: Nullable<String>.value("current_period_start"),
            expiresAt: Nullable<String>.value("expires_at"),
            externalAccounts: Nullable<[MembershipExternalAccount]>.value([
                MembershipExternalAccount(
                    externalId: "external_id",
                    platform: MembershipExternalAccountPlatform.discord,
                    username: Nullable<String>.value("username")
                ),
                MembershipExternalAccount(
                    externalId: "external_id",
                    platform: MembershipExternalAccountPlatform.discord,
                    username: Nullable<String>.value("username")
                )
            ]),
            feedbackOption: Nullable<MembershipFeedbackOption>.value(MembershipFeedbackOption(
                label: "label"
            )),
            id: "id",
            initialPrice: Money(
                amount: "amount",
                currency: "currency",
                decimals: 1,
                displayDecimals: 1
            ),
            latestVariantChange: Nullable<LatestMembershipVariantChange>.value(LatestMembershipVariantChange(
                createdAt: "created_at",
                paymentId: "payment_id",
                status: LatestMembershipVariantChangeStatus.pending,
                variantId: "variant_id"
            )),
            licenseKey: Nullable<String>.value("license_key"),
            manageUrl: Nullable<String>.value("manage_url"),
            member: Nullable<MembershipMember>.value(MembershipMember(
                accessLevel: MembershipMemberAccessLevel.noAccess,
                lastAccessedAt: Nullable<String>.value("last_accessed_at"),
                position: Nullable<Double>.value(1.1)
            )),
            memberId: Nullable<String>.value("member_id"),
            metadata: [
                "metadata": JSONValue.object(
                    [
                        "key": JSONValue.string("value")
                    ]
                )
            ],
            mostRecentAction: Nullable<MembershipMostRecentAction>.value(MembershipMostRecentAction.canceledOn),
            mostRecentActionAt: Nullable<String>.value("most_recent_action_at"),
            phoneNumber: Nullable<String>.value("phone_number"),
            product: MembershipProduct(
                id: "id",
                logoUrl: Nullable<String>.value("logo_url"),
                title: "title"
            ),
            productId: "product_id",
            promoCodeId: Nullable<String>.value("promo_code_id"),
            renewalPrice: Nullable<Money>.value(Money(
                amount: "amount",
                currency: "currency",
                decimals: 1,
                displayDecimals: 1
            )),
            scheduledVariantId: Nullable<String>.value("scheduled_variant_id"),
            splitPayCurrentPayments: Nullable<Int>.value(1),
            splitPayRequiredPayments: Nullable<Int>.value(1),
            status: MembershipStatus.trialing,
            topUpEligible: true,
            updatedAt: "updated_at",
            userId: Nullable<String>.value("user_id"),
            variantId: "variant_id"
        )
        let response = try await client.memberships.extend(
            id: "id",
            request: .init(days: 1),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func pause1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "account": {
                    "banner_image_url": "banner_image_url",
                    "id": "biz_xxxxxxxxxxxxxx",
                    "logo_url": "https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx",
                    "route": "shine-time-auto-detailing",
                    "title": "Shine Time Auto Detailing"
                  },
                  "affiliate": {
                    "applies_to_payments": "first_payment",
                    "commission_amount": {
                      "amount": "-1234.56",
                      "currency": "usd",
                      "decimals": 2,
                      "display_decimals": 2
                    },
                    "commission_percentage": 1.1,
                    "commission_source": "custom",
                    "commission_type": "flat_fee",
                    "enabled": true,
                    "id": "id",
                    "user_id": "user_id"
                  },
                  "billing_period_days": 30,
                  "cancel_at_period_end": false,
                  "cancel_discount": {
                    "code": "code",
                    "discounted_payments": 1,
                    "discounted_renewal_price": {
                      "amount": "-1234.56",
                      "currency": "usd",
                      "decimals": 2,
                      "display_decimals": 2
                    },
                    "percentage": 1,
                    "promo_code_id": "promo_code_id",
                    "renewal_price": {
                      "amount": "-1234.56",
                      "currency": "usd",
                      "decimals": 2,
                      "display_decimals": 2
                    }
                  },
                  "cancel_option": "too_expensive",
                  "canceled_at": "2026-01-01T12:00:00.000Z",
                  "cancellation_reason": "Too expensive",
                  "cancels_at": "cancels_at",
                  "collection_method": "charge_automatically",
                  "created_at": "2026-01-01T12:00:00.000Z",
                  "current_period_end": "2026-01-01T12:00:00.000Z",
                  "current_period_start": "2026-01-01T12:00:00.000Z",
                  "expires_at": "2026-01-01T12:00:00.000Z",
                  "external_accounts": [
                    {
                      "external_id": "7012345678",
                      "platform": "discord",
                      "username": "telegram_username1"
                    }
                  ],
                  "feedback_option": {
                    "label": "The wash club costs more than I can spend"
                  },
                  "id": "mem_xxxxxxxxxxxxxx",
                  "initial_price": {
                    "amount": "-1234.56",
                    "currency": "usd",
                    "decimals": 2,
                    "display_decimals": 2
                  },
                  "latest_variant_change": {
                    "created_at": "2026-01-01T12:00:00.000Z",
                    "payment_id": "pay_xxxxxxxxxxxxxx",
                    "status": "pending",
                    "variant_id": "plan_xxxxxxxxxxxxxx"
                  },
                  "license_key": "WHOP-XXXX-XXXX-XXXX",
                  "manage_url": "https://whop.com/billing/manage/mber_xxxxxxxxxxxxxx",
                  "member": {
                    "access_level": "no_access",
                    "last_accessed_at": "2026-01-01T12:00:00.000Z",
                    "position": 1767268800000
                  },
                  "member_id": "mber_xxxxxxxxxxxxxx",
                  "metadata": {
                    "seat": "1"
                  },
                  "most_recent_action": "canceled_on",
                  "most_recent_action_at": "2026-01-01T12:00:00.000Z",
                  "phone_number": "+xxxxxxxxxxx",
                  "product": {
                    "id": "prod_xxxxxxxxxxxxxx",
                    "logo_url": "https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx",
                    "title": "Ceramic Coating Package"
                  },
                  "product_id": "prod_xxxxxxxxxxxxxx",
                  "promo_code_id": "promo_xxxxxxxxxxxxxx",
                  "renewal_price": {
                    "amount": "-1234.56",
                    "currency": "usd",
                    "decimals": 2,
                    "display_decimals": 2
                  },
                  "scheduled_variant_id": "scheduled_variant_id",
                  "split_pay_current_payments": 1,
                  "split_pay_required_payments": 1,
                  "status": "trialing",
                  "top_up_eligible": false,
                  "updated_at": "2026-01-01T12:00:00.000Z",
                  "user_id": "user_xxxxxxxxxxxxxx",
                  "variant_id": "plan_xxxxxxxxxxxxxx"
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = Membership(
            account: StorefrontAccount(
                bannerImageUrl: Nullable<String>.value("banner_image_url"),
                id: "biz_xxxxxxxxxxxxxx",
                logoUrl: Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"),
                route: "shine-time-auto-detailing",
                title: "Shine Time Auto Detailing"
            ),
            affiliate: Nullable<MembershipAffiliate>.value(MembershipAffiliate(
                appliesToPayments: MembershipAffiliateAppliesToPayments.firstPayment,
                commissionAmount: Nullable<Money>.value(Money(
                    amount: "-1234.56",
                    currency: "usd",
                    decimals: 2,
                    displayDecimals: 2
                )),
                commissionPercentage: Nullable<Double>.value(1.1),
                commissionSource: MembershipAffiliateCommissionSource.custom,
                commissionType: MembershipAffiliateCommissionType.flatFee,
                enabled: true,
                id: "id",
                userId: "user_id"
            )),
            billingPeriodDays: Nullable<Int>.value(30),
            cancelAtPeriodEnd: false,
            cancelDiscount: Nullable<MembershipCancelDiscount>.value(MembershipCancelDiscount(
                code: "code",
                discountedPayments: Nullable<Int>.value(1),
                discountedRenewalPrice: Money(
                    amount: "-1234.56",
                    currency: "usd",
                    decimals: 2,
                    displayDecimals: 2
                ),
                percentage: Nullable<Int>.value(1),
                promoCodeId: "promo_code_id",
                renewalPrice: Money(
                    amount: "-1234.56",
                    currency: "usd",
                    decimals: 2,
                    displayDecimals: 2
                )
            )),
            cancelOption: Nullable<MembershipCancelOption>.value(MembershipCancelOption.tooExpensive),
            canceledAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            cancellationReason: Nullable<String>.value("Too expensive"),
            cancelsAt: Nullable<String>.value("cancels_at"),
            collectionMethod: Nullable<MembershipCollectionMethod>.value(MembershipCollectionMethod.chargeAutomatically),
            createdAt: "2026-01-01T12:00:00.000Z",
            currentPeriodEnd: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            currentPeriodStart: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            expiresAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            externalAccounts: Nullable<[MembershipExternalAccount]>.value([
                MembershipExternalAccount(
                    externalId: "7012345678",
                    platform: MembershipExternalAccountPlatform.discord,
                    username: Nullable<String>.value("telegram_username1")
                )
            ]),
            feedbackOption: Nullable<MembershipFeedbackOption>.value(MembershipFeedbackOption(
                label: "The wash club costs more than I can spend"
            )),
            id: "mem_xxxxxxxxxxxxxx",
            initialPrice: Money(
                amount: "-1234.56",
                currency: "usd",
                decimals: 2,
                displayDecimals: 2
            ),
            latestVariantChange: Nullable<LatestMembershipVariantChange>.value(LatestMembershipVariantChange(
                createdAt: "2026-01-01T12:00:00.000Z",
                paymentId: "pay_xxxxxxxxxxxxxx",
                status: LatestMembershipVariantChangeStatus.pending,
                variantId: "plan_xxxxxxxxxxxxxx"
            )),
            licenseKey: Nullable<String>.value("WHOP-XXXX-XXXX-XXXX"),
            manageUrl: Nullable<String>.value("https://whop.com/billing/manage/mber_xxxxxxxxxxxxxx"),
            member: Nullable<MembershipMember>.value(MembershipMember(
                accessLevel: MembershipMemberAccessLevel.noAccess,
                lastAccessedAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
                position: Nullable<Double>.value(1767268800000)
            )),
            memberId: Nullable<String>.value("mber_xxxxxxxxxxxxxx"),
            metadata: [
                "seat": JSONValue.string("1")
            ],
            mostRecentAction: Nullable<MembershipMostRecentAction>.value(MembershipMostRecentAction.canceledOn),
            mostRecentActionAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            phoneNumber: Nullable<String>.value("+xxxxxxxxxxx"),
            product: MembershipProduct(
                id: "prod_xxxxxxxxxxxxxx",
                logoUrl: Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"),
                title: "Ceramic Coating Package"
            ),
            productId: "prod_xxxxxxxxxxxxxx",
            promoCodeId: Nullable<String>.value("promo_xxxxxxxxxxxxxx"),
            renewalPrice: Nullable<Money>.value(Money(
                amount: "-1234.56",
                currency: "usd",
                decimals: 2,
                displayDecimals: 2
            )),
            scheduledVariantId: Nullable<String>.value("scheduled_variant_id"),
            splitPayCurrentPayments: Nullable<Int>.value(1),
            splitPayRequiredPayments: Nullable<Int>.value(1),
            status: MembershipStatus.trialing,
            topUpEligible: false,
            updatedAt: "2026-01-01T12:00:00.000Z",
            userId: Nullable<String>.value("user_xxxxxxxxxxxxxx"),
            variantId: "plan_xxxxxxxxxxxxxx"
        )
        let response = try await client.memberships.pause(
            id: "id",
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func pause2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "account": {
                    "banner_image_url": "banner_image_url",
                    "id": "id",
                    "logo_url": "logo_url",
                    "route": "route",
                    "title": "title"
                  },
                  "affiliate": {
                    "applies_to_payments": "first_payment",
                    "commission_amount": {
                      "amount": "amount",
                      "currency": "currency",
                      "decimals": 1,
                      "display_decimals": 1
                    },
                    "commission_percentage": 1.1,
                    "commission_source": "custom",
                    "commission_type": "flat_fee",
                    "enabled": true,
                    "id": "id",
                    "user_id": "user_id"
                  },
                  "billing_period_days": 1,
                  "cancel_at_period_end": true,
                  "cancel_discount": {
                    "code": "code",
                    "discounted_payments": 1,
                    "discounted_renewal_price": {
                      "amount": "amount",
                      "currency": "currency",
                      "decimals": 1,
                      "display_decimals": 1
                    },
                    "percentage": 1,
                    "promo_code_id": "promo_code_id",
                    "renewal_price": {
                      "amount": "amount",
                      "currency": "currency",
                      "decimals": 1,
                      "display_decimals": 1
                    }
                  },
                  "cancel_option": "too_expensive",
                  "canceled_at": "canceled_at",
                  "cancellation_reason": "cancellation_reason",
                  "cancels_at": "cancels_at",
                  "collection_method": "charge_automatically",
                  "created_at": "created_at",
                  "current_period_end": "current_period_end",
                  "current_period_start": "current_period_start",
                  "expires_at": "expires_at",
                  "external_accounts": [
                    {
                      "external_id": "external_id",
                      "platform": "discord",
                      "username": "username"
                    },
                    {
                      "external_id": "external_id",
                      "platform": "discord",
                      "username": "username"
                    }
                  ],
                  "feedback_option": {
                    "label": "label"
                  },
                  "id": "id",
                  "initial_price": {
                    "amount": "amount",
                    "currency": "currency",
                    "decimals": 1,
                    "display_decimals": 1
                  },
                  "latest_variant_change": {
                    "created_at": "created_at",
                    "payment_id": "payment_id",
                    "status": "pending",
                    "variant_id": "variant_id"
                  },
                  "license_key": "license_key",
                  "manage_url": "manage_url",
                  "member": {
                    "access_level": "no_access",
                    "last_accessed_at": "last_accessed_at",
                    "position": 1.1
                  },
                  "member_id": "member_id",
                  "metadata": {
                    "metadata": {
                      "key": "value"
                    }
                  },
                  "most_recent_action": "canceled_on",
                  "most_recent_action_at": "most_recent_action_at",
                  "phone_number": "phone_number",
                  "product": {
                    "id": "id",
                    "logo_url": "logo_url",
                    "title": "title"
                  },
                  "product_id": "product_id",
                  "promo_code_id": "promo_code_id",
                  "renewal_price": {
                    "amount": "amount",
                    "currency": "currency",
                    "decimals": 1,
                    "display_decimals": 1
                  },
                  "scheduled_variant_id": "scheduled_variant_id",
                  "split_pay_current_payments": 1,
                  "split_pay_required_payments": 1,
                  "status": "trialing",
                  "top_up_eligible": true,
                  "updated_at": "updated_at",
                  "user_id": "user_id",
                  "variant_id": "variant_id"
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = Membership(
            account: StorefrontAccount(
                bannerImageUrl: Nullable<String>.value("banner_image_url"),
                id: "id",
                logoUrl: Nullable<String>.value("logo_url"),
                route: "route",
                title: "title"
            ),
            affiliate: Nullable<MembershipAffiliate>.value(MembershipAffiliate(
                appliesToPayments: MembershipAffiliateAppliesToPayments.firstPayment,
                commissionAmount: Nullable<Money>.value(Money(
                    amount: "amount",
                    currency: "currency",
                    decimals: 1,
                    displayDecimals: 1
                )),
                commissionPercentage: Nullable<Double>.value(1.1),
                commissionSource: MembershipAffiliateCommissionSource.custom,
                commissionType: MembershipAffiliateCommissionType.flatFee,
                enabled: true,
                id: "id",
                userId: "user_id"
            )),
            billingPeriodDays: Nullable<Int>.value(1),
            cancelAtPeriodEnd: true,
            cancelDiscount: Nullable<MembershipCancelDiscount>.value(MembershipCancelDiscount(
                code: "code",
                discountedPayments: Nullable<Int>.value(1),
                discountedRenewalPrice: Money(
                    amount: "amount",
                    currency: "currency",
                    decimals: 1,
                    displayDecimals: 1
                ),
                percentage: Nullable<Int>.value(1),
                promoCodeId: "promo_code_id",
                renewalPrice: Money(
                    amount: "amount",
                    currency: "currency",
                    decimals: 1,
                    displayDecimals: 1
                )
            )),
            cancelOption: Nullable<MembershipCancelOption>.value(MembershipCancelOption.tooExpensive),
            canceledAt: Nullable<String>.value("canceled_at"),
            cancellationReason: Nullable<String>.value("cancellation_reason"),
            cancelsAt: Nullable<String>.value("cancels_at"),
            collectionMethod: Nullable<MembershipCollectionMethod>.value(MembershipCollectionMethod.chargeAutomatically),
            createdAt: "created_at",
            currentPeriodEnd: Nullable<String>.value("current_period_end"),
            currentPeriodStart: Nullable<String>.value("current_period_start"),
            expiresAt: Nullable<String>.value("expires_at"),
            externalAccounts: Nullable<[MembershipExternalAccount]>.value([
                MembershipExternalAccount(
                    externalId: "external_id",
                    platform: MembershipExternalAccountPlatform.discord,
                    username: Nullable<String>.value("username")
                ),
                MembershipExternalAccount(
                    externalId: "external_id",
                    platform: MembershipExternalAccountPlatform.discord,
                    username: Nullable<String>.value("username")
                )
            ]),
            feedbackOption: Nullable<MembershipFeedbackOption>.value(MembershipFeedbackOption(
                label: "label"
            )),
            id: "id",
            initialPrice: Money(
                amount: "amount",
                currency: "currency",
                decimals: 1,
                displayDecimals: 1
            ),
            latestVariantChange: Nullable<LatestMembershipVariantChange>.value(LatestMembershipVariantChange(
                createdAt: "created_at",
                paymentId: "payment_id",
                status: LatestMembershipVariantChangeStatus.pending,
                variantId: "variant_id"
            )),
            licenseKey: Nullable<String>.value("license_key"),
            manageUrl: Nullable<String>.value("manage_url"),
            member: Nullable<MembershipMember>.value(MembershipMember(
                accessLevel: MembershipMemberAccessLevel.noAccess,
                lastAccessedAt: Nullable<String>.value("last_accessed_at"),
                position: Nullable<Double>.value(1.1)
            )),
            memberId: Nullable<String>.value("member_id"),
            metadata: [
                "metadata": JSONValue.object(
                    [
                        "key": JSONValue.string("value")
                    ]
                )
            ],
            mostRecentAction: Nullable<MembershipMostRecentAction>.value(MembershipMostRecentAction.canceledOn),
            mostRecentActionAt: Nullable<String>.value("most_recent_action_at"),
            phoneNumber: Nullable<String>.value("phone_number"),
            product: MembershipProduct(
                id: "id",
                logoUrl: Nullable<String>.value("logo_url"),
                title: "title"
            ),
            productId: "product_id",
            promoCodeId: Nullable<String>.value("promo_code_id"),
            renewalPrice: Nullable<Money>.value(Money(
                amount: "amount",
                currency: "currency",
                decimals: 1,
                displayDecimals: 1
            )),
            scheduledVariantId: Nullable<String>.value("scheduled_variant_id"),
            splitPayCurrentPayments: Nullable<Int>.value(1),
            splitPayRequiredPayments: Nullable<Int>.value(1),
            status: MembershipStatus.trialing,
            topUpEligible: true,
            updatedAt: "updated_at",
            userId: Nullable<String>.value("user_id"),
            variantId: "variant_id"
        )
        let response = try await client.memberships.pause(
            id: "id",
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func reactivate1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "account": {
                    "banner_image_url": "banner_image_url",
                    "id": "biz_xxxxxxxxxxxxxx",
                    "logo_url": "https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx",
                    "route": "shine-time-auto-detailing",
                    "title": "Shine Time Auto Detailing"
                  },
                  "affiliate": {
                    "applies_to_payments": "first_payment",
                    "commission_amount": {
                      "amount": "-1234.56",
                      "currency": "usd",
                      "decimals": 2,
                      "display_decimals": 2
                    },
                    "commission_percentage": 1.1,
                    "commission_source": "custom",
                    "commission_type": "flat_fee",
                    "enabled": true,
                    "id": "id",
                    "user_id": "user_id"
                  },
                  "billing_period_days": 30,
                  "cancel_at_period_end": false,
                  "cancel_discount": {
                    "code": "code",
                    "discounted_payments": 1,
                    "discounted_renewal_price": {
                      "amount": "-1234.56",
                      "currency": "usd",
                      "decimals": 2,
                      "display_decimals": 2
                    },
                    "percentage": 1,
                    "promo_code_id": "promo_code_id",
                    "renewal_price": {
                      "amount": "-1234.56",
                      "currency": "usd",
                      "decimals": 2,
                      "display_decimals": 2
                    }
                  },
                  "cancel_option": "too_expensive",
                  "canceled_at": "2026-01-01T12:00:00.000Z",
                  "cancellation_reason": "Too expensive",
                  "cancels_at": "cancels_at",
                  "collection_method": "charge_automatically",
                  "created_at": "2026-01-01T12:00:00.000Z",
                  "current_period_end": "2026-01-01T12:00:00.000Z",
                  "current_period_start": "2026-01-01T12:00:00.000Z",
                  "expires_at": "2026-01-01T12:00:00.000Z",
                  "external_accounts": [
                    {
                      "external_id": "7012345678",
                      "platform": "discord",
                      "username": "telegram_username1"
                    }
                  ],
                  "feedback_option": {
                    "label": "The wash club costs more than I can spend"
                  },
                  "id": "mem_xxxxxxxxxxxxxx",
                  "initial_price": {
                    "amount": "-1234.56",
                    "currency": "usd",
                    "decimals": 2,
                    "display_decimals": 2
                  },
                  "latest_variant_change": {
                    "created_at": "2026-01-01T12:00:00.000Z",
                    "payment_id": "pay_xxxxxxxxxxxxxx",
                    "status": "pending",
                    "variant_id": "plan_xxxxxxxxxxxxxx"
                  },
                  "license_key": "WHOP-XXXX-XXXX-XXXX",
                  "manage_url": "https://whop.com/billing/manage/mber_xxxxxxxxxxxxxx",
                  "member": {
                    "access_level": "no_access",
                    "last_accessed_at": "2026-01-01T12:00:00.000Z",
                    "position": 1767268800000
                  },
                  "member_id": "mber_xxxxxxxxxxxxxx",
                  "metadata": {
                    "seat": "1"
                  },
                  "most_recent_action": "canceled_on",
                  "most_recent_action_at": "2026-01-01T12:00:00.000Z",
                  "phone_number": "+xxxxxxxxxxx",
                  "product": {
                    "id": "prod_xxxxxxxxxxxxxx",
                    "logo_url": "https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx",
                    "title": "Ceramic Coating Package"
                  },
                  "product_id": "prod_xxxxxxxxxxxxxx",
                  "promo_code_id": "promo_xxxxxxxxxxxxxx",
                  "renewal_price": {
                    "amount": "-1234.56",
                    "currency": "usd",
                    "decimals": 2,
                    "display_decimals": 2
                  },
                  "scheduled_variant_id": "scheduled_variant_id",
                  "split_pay_current_payments": 1,
                  "split_pay_required_payments": 1,
                  "status": "trialing",
                  "top_up_eligible": false,
                  "updated_at": "2026-01-01T12:00:00.000Z",
                  "user_id": "user_xxxxxxxxxxxxxx",
                  "variant_id": "plan_xxxxxxxxxxxxxx"
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = Membership(
            account: StorefrontAccount(
                bannerImageUrl: Nullable<String>.value("banner_image_url"),
                id: "biz_xxxxxxxxxxxxxx",
                logoUrl: Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"),
                route: "shine-time-auto-detailing",
                title: "Shine Time Auto Detailing"
            ),
            affiliate: Nullable<MembershipAffiliate>.value(MembershipAffiliate(
                appliesToPayments: MembershipAffiliateAppliesToPayments.firstPayment,
                commissionAmount: Nullable<Money>.value(Money(
                    amount: "-1234.56",
                    currency: "usd",
                    decimals: 2,
                    displayDecimals: 2
                )),
                commissionPercentage: Nullable<Double>.value(1.1),
                commissionSource: MembershipAffiliateCommissionSource.custom,
                commissionType: MembershipAffiliateCommissionType.flatFee,
                enabled: true,
                id: "id",
                userId: "user_id"
            )),
            billingPeriodDays: Nullable<Int>.value(30),
            cancelAtPeriodEnd: false,
            cancelDiscount: Nullable<MembershipCancelDiscount>.value(MembershipCancelDiscount(
                code: "code",
                discountedPayments: Nullable<Int>.value(1),
                discountedRenewalPrice: Money(
                    amount: "-1234.56",
                    currency: "usd",
                    decimals: 2,
                    displayDecimals: 2
                ),
                percentage: Nullable<Int>.value(1),
                promoCodeId: "promo_code_id",
                renewalPrice: Money(
                    amount: "-1234.56",
                    currency: "usd",
                    decimals: 2,
                    displayDecimals: 2
                )
            )),
            cancelOption: Nullable<MembershipCancelOption>.value(MembershipCancelOption.tooExpensive),
            canceledAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            cancellationReason: Nullable<String>.value("Too expensive"),
            cancelsAt: Nullable<String>.value("cancels_at"),
            collectionMethod: Nullable<MembershipCollectionMethod>.value(MembershipCollectionMethod.chargeAutomatically),
            createdAt: "2026-01-01T12:00:00.000Z",
            currentPeriodEnd: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            currentPeriodStart: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            expiresAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            externalAccounts: Nullable<[MembershipExternalAccount]>.value([
                MembershipExternalAccount(
                    externalId: "7012345678",
                    platform: MembershipExternalAccountPlatform.discord,
                    username: Nullable<String>.value("telegram_username1")
                )
            ]),
            feedbackOption: Nullable<MembershipFeedbackOption>.value(MembershipFeedbackOption(
                label: "The wash club costs more than I can spend"
            )),
            id: "mem_xxxxxxxxxxxxxx",
            initialPrice: Money(
                amount: "-1234.56",
                currency: "usd",
                decimals: 2,
                displayDecimals: 2
            ),
            latestVariantChange: Nullable<LatestMembershipVariantChange>.value(LatestMembershipVariantChange(
                createdAt: "2026-01-01T12:00:00.000Z",
                paymentId: "pay_xxxxxxxxxxxxxx",
                status: LatestMembershipVariantChangeStatus.pending,
                variantId: "plan_xxxxxxxxxxxxxx"
            )),
            licenseKey: Nullable<String>.value("WHOP-XXXX-XXXX-XXXX"),
            manageUrl: Nullable<String>.value("https://whop.com/billing/manage/mber_xxxxxxxxxxxxxx"),
            member: Nullable<MembershipMember>.value(MembershipMember(
                accessLevel: MembershipMemberAccessLevel.noAccess,
                lastAccessedAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
                position: Nullable<Double>.value(1767268800000)
            )),
            memberId: Nullable<String>.value("mber_xxxxxxxxxxxxxx"),
            metadata: [
                "seat": JSONValue.string("1")
            ],
            mostRecentAction: Nullable<MembershipMostRecentAction>.value(MembershipMostRecentAction.canceledOn),
            mostRecentActionAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            phoneNumber: Nullable<String>.value("+xxxxxxxxxxx"),
            product: MembershipProduct(
                id: "prod_xxxxxxxxxxxxxx",
                logoUrl: Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"),
                title: "Ceramic Coating Package"
            ),
            productId: "prod_xxxxxxxxxxxxxx",
            promoCodeId: Nullable<String>.value("promo_xxxxxxxxxxxxxx"),
            renewalPrice: Nullable<Money>.value(Money(
                amount: "-1234.56",
                currency: "usd",
                decimals: 2,
                displayDecimals: 2
            )),
            scheduledVariantId: Nullable<String>.value("scheduled_variant_id"),
            splitPayCurrentPayments: Nullable<Int>.value(1),
            splitPayRequiredPayments: Nullable<Int>.value(1),
            status: MembershipStatus.trialing,
            topUpEligible: false,
            updatedAt: "2026-01-01T12:00:00.000Z",
            userId: Nullable<String>.value("user_xxxxxxxxxxxxxx"),
            variantId: "plan_xxxxxxxxxxxxxx"
        )
        let response = try await client.memberships.reactivate(
            id: "id",
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func reactivate2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "account": {
                    "banner_image_url": "banner_image_url",
                    "id": "id",
                    "logo_url": "logo_url",
                    "route": "route",
                    "title": "title"
                  },
                  "affiliate": {
                    "applies_to_payments": "first_payment",
                    "commission_amount": {
                      "amount": "amount",
                      "currency": "currency",
                      "decimals": 1,
                      "display_decimals": 1
                    },
                    "commission_percentage": 1.1,
                    "commission_source": "custom",
                    "commission_type": "flat_fee",
                    "enabled": true,
                    "id": "id",
                    "user_id": "user_id"
                  },
                  "billing_period_days": 1,
                  "cancel_at_period_end": true,
                  "cancel_discount": {
                    "code": "code",
                    "discounted_payments": 1,
                    "discounted_renewal_price": {
                      "amount": "amount",
                      "currency": "currency",
                      "decimals": 1,
                      "display_decimals": 1
                    },
                    "percentage": 1,
                    "promo_code_id": "promo_code_id",
                    "renewal_price": {
                      "amount": "amount",
                      "currency": "currency",
                      "decimals": 1,
                      "display_decimals": 1
                    }
                  },
                  "cancel_option": "too_expensive",
                  "canceled_at": "canceled_at",
                  "cancellation_reason": "cancellation_reason",
                  "cancels_at": "cancels_at",
                  "collection_method": "charge_automatically",
                  "created_at": "created_at",
                  "current_period_end": "current_period_end",
                  "current_period_start": "current_period_start",
                  "expires_at": "expires_at",
                  "external_accounts": [
                    {
                      "external_id": "external_id",
                      "platform": "discord",
                      "username": "username"
                    },
                    {
                      "external_id": "external_id",
                      "platform": "discord",
                      "username": "username"
                    }
                  ],
                  "feedback_option": {
                    "label": "label"
                  },
                  "id": "id",
                  "initial_price": {
                    "amount": "amount",
                    "currency": "currency",
                    "decimals": 1,
                    "display_decimals": 1
                  },
                  "latest_variant_change": {
                    "created_at": "created_at",
                    "payment_id": "payment_id",
                    "status": "pending",
                    "variant_id": "variant_id"
                  },
                  "license_key": "license_key",
                  "manage_url": "manage_url",
                  "member": {
                    "access_level": "no_access",
                    "last_accessed_at": "last_accessed_at",
                    "position": 1.1
                  },
                  "member_id": "member_id",
                  "metadata": {
                    "metadata": {
                      "key": "value"
                    }
                  },
                  "most_recent_action": "canceled_on",
                  "most_recent_action_at": "most_recent_action_at",
                  "phone_number": "phone_number",
                  "product": {
                    "id": "id",
                    "logo_url": "logo_url",
                    "title": "title"
                  },
                  "product_id": "product_id",
                  "promo_code_id": "promo_code_id",
                  "renewal_price": {
                    "amount": "amount",
                    "currency": "currency",
                    "decimals": 1,
                    "display_decimals": 1
                  },
                  "scheduled_variant_id": "scheduled_variant_id",
                  "split_pay_current_payments": 1,
                  "split_pay_required_payments": 1,
                  "status": "trialing",
                  "top_up_eligible": true,
                  "updated_at": "updated_at",
                  "user_id": "user_id",
                  "variant_id": "variant_id"
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = Membership(
            account: StorefrontAccount(
                bannerImageUrl: Nullable<String>.value("banner_image_url"),
                id: "id",
                logoUrl: Nullable<String>.value("logo_url"),
                route: "route",
                title: "title"
            ),
            affiliate: Nullable<MembershipAffiliate>.value(MembershipAffiliate(
                appliesToPayments: MembershipAffiliateAppliesToPayments.firstPayment,
                commissionAmount: Nullable<Money>.value(Money(
                    amount: "amount",
                    currency: "currency",
                    decimals: 1,
                    displayDecimals: 1
                )),
                commissionPercentage: Nullable<Double>.value(1.1),
                commissionSource: MembershipAffiliateCommissionSource.custom,
                commissionType: MembershipAffiliateCommissionType.flatFee,
                enabled: true,
                id: "id",
                userId: "user_id"
            )),
            billingPeriodDays: Nullable<Int>.value(1),
            cancelAtPeriodEnd: true,
            cancelDiscount: Nullable<MembershipCancelDiscount>.value(MembershipCancelDiscount(
                code: "code",
                discountedPayments: Nullable<Int>.value(1),
                discountedRenewalPrice: Money(
                    amount: "amount",
                    currency: "currency",
                    decimals: 1,
                    displayDecimals: 1
                ),
                percentage: Nullable<Int>.value(1),
                promoCodeId: "promo_code_id",
                renewalPrice: Money(
                    amount: "amount",
                    currency: "currency",
                    decimals: 1,
                    displayDecimals: 1
                )
            )),
            cancelOption: Nullable<MembershipCancelOption>.value(MembershipCancelOption.tooExpensive),
            canceledAt: Nullable<String>.value("canceled_at"),
            cancellationReason: Nullable<String>.value("cancellation_reason"),
            cancelsAt: Nullable<String>.value("cancels_at"),
            collectionMethod: Nullable<MembershipCollectionMethod>.value(MembershipCollectionMethod.chargeAutomatically),
            createdAt: "created_at",
            currentPeriodEnd: Nullable<String>.value("current_period_end"),
            currentPeriodStart: Nullable<String>.value("current_period_start"),
            expiresAt: Nullable<String>.value("expires_at"),
            externalAccounts: Nullable<[MembershipExternalAccount]>.value([
                MembershipExternalAccount(
                    externalId: "external_id",
                    platform: MembershipExternalAccountPlatform.discord,
                    username: Nullable<String>.value("username")
                ),
                MembershipExternalAccount(
                    externalId: "external_id",
                    platform: MembershipExternalAccountPlatform.discord,
                    username: Nullable<String>.value("username")
                )
            ]),
            feedbackOption: Nullable<MembershipFeedbackOption>.value(MembershipFeedbackOption(
                label: "label"
            )),
            id: "id",
            initialPrice: Money(
                amount: "amount",
                currency: "currency",
                decimals: 1,
                displayDecimals: 1
            ),
            latestVariantChange: Nullable<LatestMembershipVariantChange>.value(LatestMembershipVariantChange(
                createdAt: "created_at",
                paymentId: "payment_id",
                status: LatestMembershipVariantChangeStatus.pending,
                variantId: "variant_id"
            )),
            licenseKey: Nullable<String>.value("license_key"),
            manageUrl: Nullable<String>.value("manage_url"),
            member: Nullable<MembershipMember>.value(MembershipMember(
                accessLevel: MembershipMemberAccessLevel.noAccess,
                lastAccessedAt: Nullable<String>.value("last_accessed_at"),
                position: Nullable<Double>.value(1.1)
            )),
            memberId: Nullable<String>.value("member_id"),
            metadata: [
                "metadata": JSONValue.object(
                    [
                        "key": JSONValue.string("value")
                    ]
                )
            ],
            mostRecentAction: Nullable<MembershipMostRecentAction>.value(MembershipMostRecentAction.canceledOn),
            mostRecentActionAt: Nullable<String>.value("most_recent_action_at"),
            phoneNumber: Nullable<String>.value("phone_number"),
            product: MembershipProduct(
                id: "id",
                logoUrl: Nullable<String>.value("logo_url"),
                title: "title"
            ),
            productId: "product_id",
            promoCodeId: Nullable<String>.value("promo_code_id"),
            renewalPrice: Nullable<Money>.value(Money(
                amount: "amount",
                currency: "currency",
                decimals: 1,
                displayDecimals: 1
            )),
            scheduledVariantId: Nullable<String>.value("scheduled_variant_id"),
            splitPayCurrentPayments: Nullable<Int>.value(1),
            splitPayRequiredPayments: Nullable<Int>.value(1),
            status: MembershipStatus.trialing,
            topUpEligible: true,
            updatedAt: "updated_at",
            userId: Nullable<String>.value("user_id"),
            variantId: "variant_id"
        )
        let response = try await client.memberships.reactivate(
            id: "id",
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func resume1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "account": {
                    "banner_image_url": "banner_image_url",
                    "id": "biz_xxxxxxxxxxxxxx",
                    "logo_url": "https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx",
                    "route": "shine-time-auto-detailing",
                    "title": "Shine Time Auto Detailing"
                  },
                  "affiliate": {
                    "applies_to_payments": "first_payment",
                    "commission_amount": {
                      "amount": "-1234.56",
                      "currency": "usd",
                      "decimals": 2,
                      "display_decimals": 2
                    },
                    "commission_percentage": 1.1,
                    "commission_source": "custom",
                    "commission_type": "flat_fee",
                    "enabled": true,
                    "id": "id",
                    "user_id": "user_id"
                  },
                  "billing_period_days": 30,
                  "cancel_at_period_end": false,
                  "cancel_discount": {
                    "code": "code",
                    "discounted_payments": 1,
                    "discounted_renewal_price": {
                      "amount": "-1234.56",
                      "currency": "usd",
                      "decimals": 2,
                      "display_decimals": 2
                    },
                    "percentage": 1,
                    "promo_code_id": "promo_code_id",
                    "renewal_price": {
                      "amount": "-1234.56",
                      "currency": "usd",
                      "decimals": 2,
                      "display_decimals": 2
                    }
                  },
                  "cancel_option": "too_expensive",
                  "canceled_at": "2026-01-01T12:00:00.000Z",
                  "cancellation_reason": "Too expensive",
                  "cancels_at": "cancels_at",
                  "collection_method": "charge_automatically",
                  "created_at": "2026-01-01T12:00:00.000Z",
                  "current_period_end": "2026-01-01T12:00:00.000Z",
                  "current_period_start": "2026-01-01T12:00:00.000Z",
                  "expires_at": "2026-01-01T12:00:00.000Z",
                  "external_accounts": [
                    {
                      "external_id": "7012345678",
                      "platform": "discord",
                      "username": "telegram_username1"
                    }
                  ],
                  "feedback_option": {
                    "label": "The wash club costs more than I can spend"
                  },
                  "id": "mem_xxxxxxxxxxxxxx",
                  "initial_price": {
                    "amount": "-1234.56",
                    "currency": "usd",
                    "decimals": 2,
                    "display_decimals": 2
                  },
                  "latest_variant_change": {
                    "created_at": "2026-01-01T12:00:00.000Z",
                    "payment_id": "pay_xxxxxxxxxxxxxx",
                    "status": "pending",
                    "variant_id": "plan_xxxxxxxxxxxxxx"
                  },
                  "license_key": "WHOP-XXXX-XXXX-XXXX",
                  "manage_url": "https://whop.com/billing/manage/mber_xxxxxxxxxxxxxx",
                  "member": {
                    "access_level": "no_access",
                    "last_accessed_at": "2026-01-01T12:00:00.000Z",
                    "position": 1767268800000
                  },
                  "member_id": "mber_xxxxxxxxxxxxxx",
                  "metadata": {
                    "seat": "1"
                  },
                  "most_recent_action": "canceled_on",
                  "most_recent_action_at": "2026-01-01T12:00:00.000Z",
                  "phone_number": "+xxxxxxxxxxx",
                  "product": {
                    "id": "prod_xxxxxxxxxxxxxx",
                    "logo_url": "https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx",
                    "title": "Ceramic Coating Package"
                  },
                  "product_id": "prod_xxxxxxxxxxxxxx",
                  "promo_code_id": "promo_xxxxxxxxxxxxxx",
                  "renewal_price": {
                    "amount": "-1234.56",
                    "currency": "usd",
                    "decimals": 2,
                    "display_decimals": 2
                  },
                  "scheduled_variant_id": "scheduled_variant_id",
                  "split_pay_current_payments": 1,
                  "split_pay_required_payments": 1,
                  "status": "trialing",
                  "top_up_eligible": false,
                  "updated_at": "2026-01-01T12:00:00.000Z",
                  "user_id": "user_xxxxxxxxxxxxxx",
                  "variant_id": "plan_xxxxxxxxxxxxxx"
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = Membership(
            account: StorefrontAccount(
                bannerImageUrl: Nullable<String>.value("banner_image_url"),
                id: "biz_xxxxxxxxxxxxxx",
                logoUrl: Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"),
                route: "shine-time-auto-detailing",
                title: "Shine Time Auto Detailing"
            ),
            affiliate: Nullable<MembershipAffiliate>.value(MembershipAffiliate(
                appliesToPayments: MembershipAffiliateAppliesToPayments.firstPayment,
                commissionAmount: Nullable<Money>.value(Money(
                    amount: "-1234.56",
                    currency: "usd",
                    decimals: 2,
                    displayDecimals: 2
                )),
                commissionPercentage: Nullable<Double>.value(1.1),
                commissionSource: MembershipAffiliateCommissionSource.custom,
                commissionType: MembershipAffiliateCommissionType.flatFee,
                enabled: true,
                id: "id",
                userId: "user_id"
            )),
            billingPeriodDays: Nullable<Int>.value(30),
            cancelAtPeriodEnd: false,
            cancelDiscount: Nullable<MembershipCancelDiscount>.value(MembershipCancelDiscount(
                code: "code",
                discountedPayments: Nullable<Int>.value(1),
                discountedRenewalPrice: Money(
                    amount: "-1234.56",
                    currency: "usd",
                    decimals: 2,
                    displayDecimals: 2
                ),
                percentage: Nullable<Int>.value(1),
                promoCodeId: "promo_code_id",
                renewalPrice: Money(
                    amount: "-1234.56",
                    currency: "usd",
                    decimals: 2,
                    displayDecimals: 2
                )
            )),
            cancelOption: Nullable<MembershipCancelOption>.value(MembershipCancelOption.tooExpensive),
            canceledAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            cancellationReason: Nullable<String>.value("Too expensive"),
            cancelsAt: Nullable<String>.value("cancels_at"),
            collectionMethod: Nullable<MembershipCollectionMethod>.value(MembershipCollectionMethod.chargeAutomatically),
            createdAt: "2026-01-01T12:00:00.000Z",
            currentPeriodEnd: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            currentPeriodStart: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            expiresAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            externalAccounts: Nullable<[MembershipExternalAccount]>.value([
                MembershipExternalAccount(
                    externalId: "7012345678",
                    platform: MembershipExternalAccountPlatform.discord,
                    username: Nullable<String>.value("telegram_username1")
                )
            ]),
            feedbackOption: Nullable<MembershipFeedbackOption>.value(MembershipFeedbackOption(
                label: "The wash club costs more than I can spend"
            )),
            id: "mem_xxxxxxxxxxxxxx",
            initialPrice: Money(
                amount: "-1234.56",
                currency: "usd",
                decimals: 2,
                displayDecimals: 2
            ),
            latestVariantChange: Nullable<LatestMembershipVariantChange>.value(LatestMembershipVariantChange(
                createdAt: "2026-01-01T12:00:00.000Z",
                paymentId: "pay_xxxxxxxxxxxxxx",
                status: LatestMembershipVariantChangeStatus.pending,
                variantId: "plan_xxxxxxxxxxxxxx"
            )),
            licenseKey: Nullable<String>.value("WHOP-XXXX-XXXX-XXXX"),
            manageUrl: Nullable<String>.value("https://whop.com/billing/manage/mber_xxxxxxxxxxxxxx"),
            member: Nullable<MembershipMember>.value(MembershipMember(
                accessLevel: MembershipMemberAccessLevel.noAccess,
                lastAccessedAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
                position: Nullable<Double>.value(1767268800000)
            )),
            memberId: Nullable<String>.value("mber_xxxxxxxxxxxxxx"),
            metadata: [
                "seat": JSONValue.string("1")
            ],
            mostRecentAction: Nullable<MembershipMostRecentAction>.value(MembershipMostRecentAction.canceledOn),
            mostRecentActionAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            phoneNumber: Nullable<String>.value("+xxxxxxxxxxx"),
            product: MembershipProduct(
                id: "prod_xxxxxxxxxxxxxx",
                logoUrl: Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"),
                title: "Ceramic Coating Package"
            ),
            productId: "prod_xxxxxxxxxxxxxx",
            promoCodeId: Nullable<String>.value("promo_xxxxxxxxxxxxxx"),
            renewalPrice: Nullable<Money>.value(Money(
                amount: "-1234.56",
                currency: "usd",
                decimals: 2,
                displayDecimals: 2
            )),
            scheduledVariantId: Nullable<String>.value("scheduled_variant_id"),
            splitPayCurrentPayments: Nullable<Int>.value(1),
            splitPayRequiredPayments: Nullable<Int>.value(1),
            status: MembershipStatus.trialing,
            topUpEligible: false,
            updatedAt: "2026-01-01T12:00:00.000Z",
            userId: Nullable<String>.value("user_xxxxxxxxxxxxxx"),
            variantId: "plan_xxxxxxxxxxxxxx"
        )
        let response = try await client.memberships.resume(
            id: "id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func resume2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "account": {
                    "banner_image_url": "banner_image_url",
                    "id": "id",
                    "logo_url": "logo_url",
                    "route": "route",
                    "title": "title"
                  },
                  "affiliate": {
                    "applies_to_payments": "first_payment",
                    "commission_amount": {
                      "amount": "amount",
                      "currency": "currency",
                      "decimals": 1,
                      "display_decimals": 1
                    },
                    "commission_percentage": 1.1,
                    "commission_source": "custom",
                    "commission_type": "flat_fee",
                    "enabled": true,
                    "id": "id",
                    "user_id": "user_id"
                  },
                  "billing_period_days": 1,
                  "cancel_at_period_end": true,
                  "cancel_discount": {
                    "code": "code",
                    "discounted_payments": 1,
                    "discounted_renewal_price": {
                      "amount": "amount",
                      "currency": "currency",
                      "decimals": 1,
                      "display_decimals": 1
                    },
                    "percentage": 1,
                    "promo_code_id": "promo_code_id",
                    "renewal_price": {
                      "amount": "amount",
                      "currency": "currency",
                      "decimals": 1,
                      "display_decimals": 1
                    }
                  },
                  "cancel_option": "too_expensive",
                  "canceled_at": "canceled_at",
                  "cancellation_reason": "cancellation_reason",
                  "cancels_at": "cancels_at",
                  "collection_method": "charge_automatically",
                  "created_at": "created_at",
                  "current_period_end": "current_period_end",
                  "current_period_start": "current_period_start",
                  "expires_at": "expires_at",
                  "external_accounts": [
                    {
                      "external_id": "external_id",
                      "platform": "discord",
                      "username": "username"
                    },
                    {
                      "external_id": "external_id",
                      "platform": "discord",
                      "username": "username"
                    }
                  ],
                  "feedback_option": {
                    "label": "label"
                  },
                  "id": "id",
                  "initial_price": {
                    "amount": "amount",
                    "currency": "currency",
                    "decimals": 1,
                    "display_decimals": 1
                  },
                  "latest_variant_change": {
                    "created_at": "created_at",
                    "payment_id": "payment_id",
                    "status": "pending",
                    "variant_id": "variant_id"
                  },
                  "license_key": "license_key",
                  "manage_url": "manage_url",
                  "member": {
                    "access_level": "no_access",
                    "last_accessed_at": "last_accessed_at",
                    "position": 1.1
                  },
                  "member_id": "member_id",
                  "metadata": {
                    "metadata": {
                      "key": "value"
                    }
                  },
                  "most_recent_action": "canceled_on",
                  "most_recent_action_at": "most_recent_action_at",
                  "phone_number": "phone_number",
                  "product": {
                    "id": "id",
                    "logo_url": "logo_url",
                    "title": "title"
                  },
                  "product_id": "product_id",
                  "promo_code_id": "promo_code_id",
                  "renewal_price": {
                    "amount": "amount",
                    "currency": "currency",
                    "decimals": 1,
                    "display_decimals": 1
                  },
                  "scheduled_variant_id": "scheduled_variant_id",
                  "split_pay_current_payments": 1,
                  "split_pay_required_payments": 1,
                  "status": "trialing",
                  "top_up_eligible": true,
                  "updated_at": "updated_at",
                  "user_id": "user_id",
                  "variant_id": "variant_id"
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = Membership(
            account: StorefrontAccount(
                bannerImageUrl: Nullable<String>.value("banner_image_url"),
                id: "id",
                logoUrl: Nullable<String>.value("logo_url"),
                route: "route",
                title: "title"
            ),
            affiliate: Nullable<MembershipAffiliate>.value(MembershipAffiliate(
                appliesToPayments: MembershipAffiliateAppliesToPayments.firstPayment,
                commissionAmount: Nullable<Money>.value(Money(
                    amount: "amount",
                    currency: "currency",
                    decimals: 1,
                    displayDecimals: 1
                )),
                commissionPercentage: Nullable<Double>.value(1.1),
                commissionSource: MembershipAffiliateCommissionSource.custom,
                commissionType: MembershipAffiliateCommissionType.flatFee,
                enabled: true,
                id: "id",
                userId: "user_id"
            )),
            billingPeriodDays: Nullable<Int>.value(1),
            cancelAtPeriodEnd: true,
            cancelDiscount: Nullable<MembershipCancelDiscount>.value(MembershipCancelDiscount(
                code: "code",
                discountedPayments: Nullable<Int>.value(1),
                discountedRenewalPrice: Money(
                    amount: "amount",
                    currency: "currency",
                    decimals: 1,
                    displayDecimals: 1
                ),
                percentage: Nullable<Int>.value(1),
                promoCodeId: "promo_code_id",
                renewalPrice: Money(
                    amount: "amount",
                    currency: "currency",
                    decimals: 1,
                    displayDecimals: 1
                )
            )),
            cancelOption: Nullable<MembershipCancelOption>.value(MembershipCancelOption.tooExpensive),
            canceledAt: Nullable<String>.value("canceled_at"),
            cancellationReason: Nullable<String>.value("cancellation_reason"),
            cancelsAt: Nullable<String>.value("cancels_at"),
            collectionMethod: Nullable<MembershipCollectionMethod>.value(MembershipCollectionMethod.chargeAutomatically),
            createdAt: "created_at",
            currentPeriodEnd: Nullable<String>.value("current_period_end"),
            currentPeriodStart: Nullable<String>.value("current_period_start"),
            expiresAt: Nullable<String>.value("expires_at"),
            externalAccounts: Nullable<[MembershipExternalAccount]>.value([
                MembershipExternalAccount(
                    externalId: "external_id",
                    platform: MembershipExternalAccountPlatform.discord,
                    username: Nullable<String>.value("username")
                ),
                MembershipExternalAccount(
                    externalId: "external_id",
                    platform: MembershipExternalAccountPlatform.discord,
                    username: Nullable<String>.value("username")
                )
            ]),
            feedbackOption: Nullable<MembershipFeedbackOption>.value(MembershipFeedbackOption(
                label: "label"
            )),
            id: "id",
            initialPrice: Money(
                amount: "amount",
                currency: "currency",
                decimals: 1,
                displayDecimals: 1
            ),
            latestVariantChange: Nullable<LatestMembershipVariantChange>.value(LatestMembershipVariantChange(
                createdAt: "created_at",
                paymentId: "payment_id",
                status: LatestMembershipVariantChangeStatus.pending,
                variantId: "variant_id"
            )),
            licenseKey: Nullable<String>.value("license_key"),
            manageUrl: Nullable<String>.value("manage_url"),
            member: Nullable<MembershipMember>.value(MembershipMember(
                accessLevel: MembershipMemberAccessLevel.noAccess,
                lastAccessedAt: Nullable<String>.value("last_accessed_at"),
                position: Nullable<Double>.value(1.1)
            )),
            memberId: Nullable<String>.value("member_id"),
            metadata: [
                "metadata": JSONValue.object(
                    [
                        "key": JSONValue.string("value")
                    ]
                )
            ],
            mostRecentAction: Nullable<MembershipMostRecentAction>.value(MembershipMostRecentAction.canceledOn),
            mostRecentActionAt: Nullable<String>.value("most_recent_action_at"),
            phoneNumber: Nullable<String>.value("phone_number"),
            product: MembershipProduct(
                id: "id",
                logoUrl: Nullable<String>.value("logo_url"),
                title: "title"
            ),
            productId: "product_id",
            promoCodeId: Nullable<String>.value("promo_code_id"),
            renewalPrice: Nullable<Money>.value(Money(
                amount: "amount",
                currency: "currency",
                decimals: 1,
                displayDecimals: 1
            )),
            scheduledVariantId: Nullable<String>.value("scheduled_variant_id"),
            splitPayCurrentPayments: Nullable<Int>.value(1),
            splitPayRequiredPayments: Nullable<Int>.value(1),
            status: MembershipStatus.trialing,
            topUpEligible: true,
            updatedAt: "updated_at",
            userId: Nullable<String>.value("user_id"),
            variantId: "variant_id"
        )
        let response = try await client.memberships.resume(
            id: "id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func resyncAccess1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "account": {
                    "banner_image_url": "banner_image_url",
                    "id": "biz_xxxxxxxxxxxxxx",
                    "logo_url": "https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx",
                    "route": "shine-time-auto-detailing",
                    "title": "Shine Time Auto Detailing"
                  },
                  "affiliate": {
                    "applies_to_payments": "first_payment",
                    "commission_amount": {
                      "amount": "-1234.56",
                      "currency": "usd",
                      "decimals": 2,
                      "display_decimals": 2
                    },
                    "commission_percentage": 1.1,
                    "commission_source": "custom",
                    "commission_type": "flat_fee",
                    "enabled": true,
                    "id": "id",
                    "user_id": "user_id"
                  },
                  "billing_period_days": 30,
                  "cancel_at_period_end": false,
                  "cancel_discount": {
                    "code": "code",
                    "discounted_payments": 1,
                    "discounted_renewal_price": {
                      "amount": "-1234.56",
                      "currency": "usd",
                      "decimals": 2,
                      "display_decimals": 2
                    },
                    "percentage": 1,
                    "promo_code_id": "promo_code_id",
                    "renewal_price": {
                      "amount": "-1234.56",
                      "currency": "usd",
                      "decimals": 2,
                      "display_decimals": 2
                    }
                  },
                  "cancel_option": "too_expensive",
                  "canceled_at": "2026-01-01T12:00:00.000Z",
                  "cancellation_reason": "Too expensive",
                  "cancels_at": "cancels_at",
                  "collection_method": "charge_automatically",
                  "created_at": "2026-01-01T12:00:00.000Z",
                  "current_period_end": "2026-01-01T12:00:00.000Z",
                  "current_period_start": "2026-01-01T12:00:00.000Z",
                  "expires_at": "2026-01-01T12:00:00.000Z",
                  "external_accounts": [
                    {
                      "external_id": "7012345678",
                      "platform": "discord",
                      "username": "telegram_username1"
                    }
                  ],
                  "feedback_option": {
                    "label": "The wash club costs more than I can spend"
                  },
                  "id": "mem_xxxxxxxxxxxxxx",
                  "initial_price": {
                    "amount": "-1234.56",
                    "currency": "usd",
                    "decimals": 2,
                    "display_decimals": 2
                  },
                  "latest_variant_change": {
                    "created_at": "2026-01-01T12:00:00.000Z",
                    "payment_id": "pay_xxxxxxxxxxxxxx",
                    "status": "pending",
                    "variant_id": "plan_xxxxxxxxxxxxxx"
                  },
                  "license_key": "WHOP-XXXX-XXXX-XXXX",
                  "manage_url": "https://whop.com/billing/manage/mber_xxxxxxxxxxxxxx",
                  "member": {
                    "access_level": "no_access",
                    "last_accessed_at": "2026-01-01T12:00:00.000Z",
                    "position": 1767268800000
                  },
                  "member_id": "mber_xxxxxxxxxxxxxx",
                  "metadata": {
                    "seat": "1"
                  },
                  "most_recent_action": "canceled_on",
                  "most_recent_action_at": "2026-01-01T12:00:00.000Z",
                  "phone_number": "+xxxxxxxxxxx",
                  "product": {
                    "id": "prod_xxxxxxxxxxxxxx",
                    "logo_url": "https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx",
                    "title": "Ceramic Coating Package"
                  },
                  "product_id": "prod_xxxxxxxxxxxxxx",
                  "promo_code_id": "promo_xxxxxxxxxxxxxx",
                  "renewal_price": {
                    "amount": "-1234.56",
                    "currency": "usd",
                    "decimals": 2,
                    "display_decimals": 2
                  },
                  "scheduled_variant_id": "scheduled_variant_id",
                  "split_pay_current_payments": 1,
                  "split_pay_required_payments": 1,
                  "status": "trialing",
                  "top_up_eligible": false,
                  "updated_at": "2026-01-01T12:00:00.000Z",
                  "user_id": "user_xxxxxxxxxxxxxx",
                  "variant_id": "plan_xxxxxxxxxxxxxx"
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = Membership(
            account: StorefrontAccount(
                bannerImageUrl: Nullable<String>.value("banner_image_url"),
                id: "biz_xxxxxxxxxxxxxx",
                logoUrl: Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"),
                route: "shine-time-auto-detailing",
                title: "Shine Time Auto Detailing"
            ),
            affiliate: Nullable<MembershipAffiliate>.value(MembershipAffiliate(
                appliesToPayments: MembershipAffiliateAppliesToPayments.firstPayment,
                commissionAmount: Nullable<Money>.value(Money(
                    amount: "-1234.56",
                    currency: "usd",
                    decimals: 2,
                    displayDecimals: 2
                )),
                commissionPercentage: Nullable<Double>.value(1.1),
                commissionSource: MembershipAffiliateCommissionSource.custom,
                commissionType: MembershipAffiliateCommissionType.flatFee,
                enabled: true,
                id: "id",
                userId: "user_id"
            )),
            billingPeriodDays: Nullable<Int>.value(30),
            cancelAtPeriodEnd: false,
            cancelDiscount: Nullable<MembershipCancelDiscount>.value(MembershipCancelDiscount(
                code: "code",
                discountedPayments: Nullable<Int>.value(1),
                discountedRenewalPrice: Money(
                    amount: "-1234.56",
                    currency: "usd",
                    decimals: 2,
                    displayDecimals: 2
                ),
                percentage: Nullable<Int>.value(1),
                promoCodeId: "promo_code_id",
                renewalPrice: Money(
                    amount: "-1234.56",
                    currency: "usd",
                    decimals: 2,
                    displayDecimals: 2
                )
            )),
            cancelOption: Nullable<MembershipCancelOption>.value(MembershipCancelOption.tooExpensive),
            canceledAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            cancellationReason: Nullable<String>.value("Too expensive"),
            cancelsAt: Nullable<String>.value("cancels_at"),
            collectionMethod: Nullable<MembershipCollectionMethod>.value(MembershipCollectionMethod.chargeAutomatically),
            createdAt: "2026-01-01T12:00:00.000Z",
            currentPeriodEnd: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            currentPeriodStart: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            expiresAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            externalAccounts: Nullable<[MembershipExternalAccount]>.value([
                MembershipExternalAccount(
                    externalId: "7012345678",
                    platform: MembershipExternalAccountPlatform.discord,
                    username: Nullable<String>.value("telegram_username1")
                )
            ]),
            feedbackOption: Nullable<MembershipFeedbackOption>.value(MembershipFeedbackOption(
                label: "The wash club costs more than I can spend"
            )),
            id: "mem_xxxxxxxxxxxxxx",
            initialPrice: Money(
                amount: "-1234.56",
                currency: "usd",
                decimals: 2,
                displayDecimals: 2
            ),
            latestVariantChange: Nullable<LatestMembershipVariantChange>.value(LatestMembershipVariantChange(
                createdAt: "2026-01-01T12:00:00.000Z",
                paymentId: "pay_xxxxxxxxxxxxxx",
                status: LatestMembershipVariantChangeStatus.pending,
                variantId: "plan_xxxxxxxxxxxxxx"
            )),
            licenseKey: Nullable<String>.value("WHOP-XXXX-XXXX-XXXX"),
            manageUrl: Nullable<String>.value("https://whop.com/billing/manage/mber_xxxxxxxxxxxxxx"),
            member: Nullable<MembershipMember>.value(MembershipMember(
                accessLevel: MembershipMemberAccessLevel.noAccess,
                lastAccessedAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
                position: Nullable<Double>.value(1767268800000)
            )),
            memberId: Nullable<String>.value("mber_xxxxxxxxxxxxxx"),
            metadata: [
                "seat": JSONValue.string("1")
            ],
            mostRecentAction: Nullable<MembershipMostRecentAction>.value(MembershipMostRecentAction.canceledOn),
            mostRecentActionAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            phoneNumber: Nullable<String>.value("+xxxxxxxxxxx"),
            product: MembershipProduct(
                id: "prod_xxxxxxxxxxxxxx",
                logoUrl: Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"),
                title: "Ceramic Coating Package"
            ),
            productId: "prod_xxxxxxxxxxxxxx",
            promoCodeId: Nullable<String>.value("promo_xxxxxxxxxxxxxx"),
            renewalPrice: Nullable<Money>.value(Money(
                amount: "-1234.56",
                currency: "usd",
                decimals: 2,
                displayDecimals: 2
            )),
            scheduledVariantId: Nullable<String>.value("scheduled_variant_id"),
            splitPayCurrentPayments: Nullable<Int>.value(1),
            splitPayRequiredPayments: Nullable<Int>.value(1),
            status: MembershipStatus.trialing,
            topUpEligible: false,
            updatedAt: "2026-01-01T12:00:00.000Z",
            userId: Nullable<String>.value("user_xxxxxxxxxxxxxx"),
            variantId: "plan_xxxxxxxxxxxxxx"
        )
        let response = try await client.memberships.resyncAccess(
            id: "id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func resyncAccess2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "account": {
                    "banner_image_url": "banner_image_url",
                    "id": "id",
                    "logo_url": "logo_url",
                    "route": "route",
                    "title": "title"
                  },
                  "affiliate": {
                    "applies_to_payments": "first_payment",
                    "commission_amount": {
                      "amount": "amount",
                      "currency": "currency",
                      "decimals": 1,
                      "display_decimals": 1
                    },
                    "commission_percentage": 1.1,
                    "commission_source": "custom",
                    "commission_type": "flat_fee",
                    "enabled": true,
                    "id": "id",
                    "user_id": "user_id"
                  },
                  "billing_period_days": 1,
                  "cancel_at_period_end": true,
                  "cancel_discount": {
                    "code": "code",
                    "discounted_payments": 1,
                    "discounted_renewal_price": {
                      "amount": "amount",
                      "currency": "currency",
                      "decimals": 1,
                      "display_decimals": 1
                    },
                    "percentage": 1,
                    "promo_code_id": "promo_code_id",
                    "renewal_price": {
                      "amount": "amount",
                      "currency": "currency",
                      "decimals": 1,
                      "display_decimals": 1
                    }
                  },
                  "cancel_option": "too_expensive",
                  "canceled_at": "canceled_at",
                  "cancellation_reason": "cancellation_reason",
                  "cancels_at": "cancels_at",
                  "collection_method": "charge_automatically",
                  "created_at": "created_at",
                  "current_period_end": "current_period_end",
                  "current_period_start": "current_period_start",
                  "expires_at": "expires_at",
                  "external_accounts": [
                    {
                      "external_id": "external_id",
                      "platform": "discord",
                      "username": "username"
                    },
                    {
                      "external_id": "external_id",
                      "platform": "discord",
                      "username": "username"
                    }
                  ],
                  "feedback_option": {
                    "label": "label"
                  },
                  "id": "id",
                  "initial_price": {
                    "amount": "amount",
                    "currency": "currency",
                    "decimals": 1,
                    "display_decimals": 1
                  },
                  "latest_variant_change": {
                    "created_at": "created_at",
                    "payment_id": "payment_id",
                    "status": "pending",
                    "variant_id": "variant_id"
                  },
                  "license_key": "license_key",
                  "manage_url": "manage_url",
                  "member": {
                    "access_level": "no_access",
                    "last_accessed_at": "last_accessed_at",
                    "position": 1.1
                  },
                  "member_id": "member_id",
                  "metadata": {
                    "metadata": {
                      "key": "value"
                    }
                  },
                  "most_recent_action": "canceled_on",
                  "most_recent_action_at": "most_recent_action_at",
                  "phone_number": "phone_number",
                  "product": {
                    "id": "id",
                    "logo_url": "logo_url",
                    "title": "title"
                  },
                  "product_id": "product_id",
                  "promo_code_id": "promo_code_id",
                  "renewal_price": {
                    "amount": "amount",
                    "currency": "currency",
                    "decimals": 1,
                    "display_decimals": 1
                  },
                  "scheduled_variant_id": "scheduled_variant_id",
                  "split_pay_current_payments": 1,
                  "split_pay_required_payments": 1,
                  "status": "trialing",
                  "top_up_eligible": true,
                  "updated_at": "updated_at",
                  "user_id": "user_id",
                  "variant_id": "variant_id"
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = Membership(
            account: StorefrontAccount(
                bannerImageUrl: Nullable<String>.value("banner_image_url"),
                id: "id",
                logoUrl: Nullable<String>.value("logo_url"),
                route: "route",
                title: "title"
            ),
            affiliate: Nullable<MembershipAffiliate>.value(MembershipAffiliate(
                appliesToPayments: MembershipAffiliateAppliesToPayments.firstPayment,
                commissionAmount: Nullable<Money>.value(Money(
                    amount: "amount",
                    currency: "currency",
                    decimals: 1,
                    displayDecimals: 1
                )),
                commissionPercentage: Nullable<Double>.value(1.1),
                commissionSource: MembershipAffiliateCommissionSource.custom,
                commissionType: MembershipAffiliateCommissionType.flatFee,
                enabled: true,
                id: "id",
                userId: "user_id"
            )),
            billingPeriodDays: Nullable<Int>.value(1),
            cancelAtPeriodEnd: true,
            cancelDiscount: Nullable<MembershipCancelDiscount>.value(MembershipCancelDiscount(
                code: "code",
                discountedPayments: Nullable<Int>.value(1),
                discountedRenewalPrice: Money(
                    amount: "amount",
                    currency: "currency",
                    decimals: 1,
                    displayDecimals: 1
                ),
                percentage: Nullable<Int>.value(1),
                promoCodeId: "promo_code_id",
                renewalPrice: Money(
                    amount: "amount",
                    currency: "currency",
                    decimals: 1,
                    displayDecimals: 1
                )
            )),
            cancelOption: Nullable<MembershipCancelOption>.value(MembershipCancelOption.tooExpensive),
            canceledAt: Nullable<String>.value("canceled_at"),
            cancellationReason: Nullable<String>.value("cancellation_reason"),
            cancelsAt: Nullable<String>.value("cancels_at"),
            collectionMethod: Nullable<MembershipCollectionMethod>.value(MembershipCollectionMethod.chargeAutomatically),
            createdAt: "created_at",
            currentPeriodEnd: Nullable<String>.value("current_period_end"),
            currentPeriodStart: Nullable<String>.value("current_period_start"),
            expiresAt: Nullable<String>.value("expires_at"),
            externalAccounts: Nullable<[MembershipExternalAccount]>.value([
                MembershipExternalAccount(
                    externalId: "external_id",
                    platform: MembershipExternalAccountPlatform.discord,
                    username: Nullable<String>.value("username")
                ),
                MembershipExternalAccount(
                    externalId: "external_id",
                    platform: MembershipExternalAccountPlatform.discord,
                    username: Nullable<String>.value("username")
                )
            ]),
            feedbackOption: Nullable<MembershipFeedbackOption>.value(MembershipFeedbackOption(
                label: "label"
            )),
            id: "id",
            initialPrice: Money(
                amount: "amount",
                currency: "currency",
                decimals: 1,
                displayDecimals: 1
            ),
            latestVariantChange: Nullable<LatestMembershipVariantChange>.value(LatestMembershipVariantChange(
                createdAt: "created_at",
                paymentId: "payment_id",
                status: LatestMembershipVariantChangeStatus.pending,
                variantId: "variant_id"
            )),
            licenseKey: Nullable<String>.value("license_key"),
            manageUrl: Nullable<String>.value("manage_url"),
            member: Nullable<MembershipMember>.value(MembershipMember(
                accessLevel: MembershipMemberAccessLevel.noAccess,
                lastAccessedAt: Nullable<String>.value("last_accessed_at"),
                position: Nullable<Double>.value(1.1)
            )),
            memberId: Nullable<String>.value("member_id"),
            metadata: [
                "metadata": JSONValue.object(
                    [
                        "key": JSONValue.string("value")
                    ]
                )
            ],
            mostRecentAction: Nullable<MembershipMostRecentAction>.value(MembershipMostRecentAction.canceledOn),
            mostRecentActionAt: Nullable<String>.value("most_recent_action_at"),
            phoneNumber: Nullable<String>.value("phone_number"),
            product: MembershipProduct(
                id: "id",
                logoUrl: Nullable<String>.value("logo_url"),
                title: "title"
            ),
            productId: "product_id",
            promoCodeId: Nullable<String>.value("promo_code_id"),
            renewalPrice: Nullable<Money>.value(Money(
                amount: "amount",
                currency: "currency",
                decimals: 1,
                displayDecimals: 1
            )),
            scheduledVariantId: Nullable<String>.value("scheduled_variant_id"),
            splitPayCurrentPayments: Nullable<Int>.value(1),
            splitPayRequiredPayments: Nullable<Int>.value(1),
            status: MembershipStatus.trialing,
            topUpEligible: true,
            updatedAt: "updated_at",
            userId: Nullable<String>.value("user_id"),
            variantId: "variant_id"
        )
        let response = try await client.memberships.resyncAccess(
            id: "id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func transfer1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "url": "https://whop.com/activate"
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = TransferMembershipsResponse(
            url: "https://whop.com/activate"
        )
        let response = try await client.memberships.transfer(
            id: "id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func transfer2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "url": "url"
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = TransferMembershipsResponse(
            url: "url"
        )
        let response = try await client.memberships.transfer(
            id: "id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }
}
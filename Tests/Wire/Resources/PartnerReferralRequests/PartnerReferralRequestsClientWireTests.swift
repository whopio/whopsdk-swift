import Foundation
import Testing
import WhopSDK

@Suite("PartnerReferralRequestsClient Wire Tests") struct PartnerReferralRequestsClientWireTests {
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
                      "authorized_user_id": "authorized_user_id",
                      "code": "named-link",
                      "created_at": "2026-01-01T12:00:00.000Z",
                      "expires_at": "expires_at",
                      "id": "prfr_xxxxxxxxxxxxxx",
                      "lead": {
                        "business_type": null,
                        "country": null,
                        "industry_type": {
                          "business_type": {
                            "id": "education",
                            "name": "Education"
                          },
                          "id": "equity_research",
                          "name": "Equity research"
                        },
                        "migrating_from": null,
                        "owner": {
                          "badges": [
                            {
                              "type": "whop_team"
                            }
                          ],
                          "id": "user_xxxxxxxxxxxxxx",
                          "name": "Dana Whitfield",
                          "profile_picture": {
                            "url": "https://ui-avatars.com/api/"
                          },
                          "username": "danawhitfield"
                        },
                        "owner_email": null,
                        "owner_phone": null,
                        "revenue_band": null,
                        "setup_steps": [
                          {
                            "action": "kyc",
                            "status": "incomplete"
                          }
                        ],
                        "signed_up_at": "signed_up_at",
                        "website": null
                      },
                      "max_redemptions": 1,
                      "member_id": "member_id",
                      "message": "message",
                      "name": "Prerit's Link 1",
                      "partner": {
                        "badges": [
                          {
                            "type": "whop_team"
                          }
                        ],
                        "id": "user_xxxxxxxxxxxxxx",
                        "name": "Dana Whitfield",
                        "profile_picture": {
                          "url": "https://ui-avatars.com/api/"
                        },
                        "username": "danawhitfield"
                      },
                      "referring_account": {
                        "id": "biz_xxxxxxxxxxxxxx",
                        "title": "Shine Time Auto Detailing"
                      },
                      "request_type": "manual",
                      "rewards": [
                        {
                          "bot_qualification_type": null,
                          "id": "id",
                          "qualification_amount": {
                            "amount": "-1234.56",
                            "currency": "usd",
                            "decimals": 2,
                            "display_decimals": 2
                          },
                          "recipient": null,
                          "recipient_id": null,
                          "reward_amount": {
                            "amount": "-1234.56",
                            "currency": "usd",
                            "decimals": 2,
                            "display_decimals": 2
                          }
                        }
                      ],
                      "status": "not_started",
                      "status_reason": "expired",
                      "updated_at": "2026-01-01T12:00:00.000Z",
                      "user": {
                        "badges": [
                          {
                            "type": "whop_team"
                          }
                        ],
                        "id": "user_xxxxxxxxxxxxxx",
                        "name": "Dana Whitfield",
                        "profile_picture": {
                          "url": "https://ui-avatars.com/api/"
                        },
                        "username": "danawhitfield"
                      }
                    }
                  ],
                  "page_info": {
                    "end_cursor": "end_cursor",
                    "has_next_page": false,
                    "has_previous_page": false,
                    "start_cursor": "WyJjdXJzb3IiLDFd"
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
        let expectedResponse = ListPartnerReferralRequestsResponse(
            data: [
                PartnerReferralRequest(
                    account: Nullable<StorefrontAccount>.value(StorefrontAccount(
                        bannerImageUrl: .null,
                        id: "biz_xxxxxxxxxxxxxx",
                        logoUrl: Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"),
                        route: "shine-time-auto-detailing",
                        title: "Shine Time Auto Detailing"
                    )),
                    authorizedUserId: Nullable<String>.value("authorized_user_id"),
                    code: Nullable<String>.value("named-link"),
                    createdAt: "2026-01-01T12:00:00.000Z",
                    expiresAt: Nullable<String>.value("expires_at"),
                    id: "prfr_xxxxxxxxxxxxxx",
                    lead: Nullable<PartnerReferralRequestLead>.value(PartnerReferralRequestLead(
                        businessType: .null,
                        country: .null,
                        industryType: Nullable<IndustryTypeReference>.value(IndustryTypeReference(
                            businessType: BusinessTypeReference(
                                id: "education",
                                name: "Education"
                            ),
                            id: "equity_research",
                            name: "Equity research"
                        )),
                        migratingFrom: .null,
                        owner: UserSummary(
                            badges: [
                                UserBadge(
                                    type: UserBadgeType.whopTeam
                                )
                            ],
                            id: "user_xxxxxxxxxxxxxx",
                            name: Nullable<String>.value("Dana Whitfield"),
                            profilePicture: UserProfilePicture(
                                url: "https://ui-avatars.com/api/"
                            ),
                            username: "danawhitfield"
                        ),
                        ownerEmail: .null,
                        ownerPhone: .null,
                        revenueBand: .null,
                        setupSteps: [
                            PartnerReferralRequestLeadSetupStep(
                                action: PartnerReferralRequestLeadSetupStepAction.kyc,
                                status: PartnerReferralRequestLeadSetupStepStatus.incomplete
                            )
                        ],
                        signedUpAt: "signed_up_at",
                        website: .null
                    )),
                    maxRedemptions: Nullable<Int>.value(1),
                    memberId: Nullable<String>.value("member_id"),
                    message: Nullable<String>.value("message"),
                    name: Nullable<String>.value("Prerit's Link 1"),
                    partner: UserSummary(
                        badges: [
                            UserBadge(
                                type: UserBadgeType.whopTeam
                            )
                        ],
                        id: "user_xxxxxxxxxxxxxx",
                        name: Nullable<String>.value("Dana Whitfield"),
                        profilePicture: UserProfilePicture(
                            url: "https://ui-avatars.com/api/"
                        ),
                        username: "danawhitfield"
                    ),
                    referringAccount: Nullable<AccountSummary>.value(AccountSummary(
                        id: "biz_xxxxxxxxxxxxxx",
                        title: "Shine Time Auto Detailing"
                    )),
                    requestType: PartnerReferralRequestRequestType.manual,
                    rewards: [
                        PartnerReferralReward(
                            botQualificationType: .null,
                            id: "id",
                            qualificationAmount: Money(
                                amount: "-1234.56",
                                currency: "usd",
                                decimals: 2,
                                displayDecimals: 2
                            ),
                            recipient: .null,
                            recipientId: .null,
                            rewardAmount: Money(
                                amount: "-1234.56",
                                currency: "usd",
                                decimals: 2,
                                displayDecimals: 2
                            )
                        )
                    ],
                    status: Nullable<PartnerReferralRequestStatus>.value(PartnerReferralRequestStatus.notStarted),
                    statusReason: Nullable<PartnerReferralRequestStatusReason>.value(PartnerReferralRequestStatusReason.expired),
                    updatedAt: "2026-01-01T12:00:00.000Z",
                    user: Nullable<UserSummary>.value(UserSummary(
                        badges: [
                            UserBadge(
                                type: UserBadgeType.whopTeam
                            )
                        ],
                        id: "user_xxxxxxxxxxxxxx",
                        name: Nullable<String>.value("Dana Whitfield"),
                        profilePicture: UserProfilePicture(
                            url: "https://ui-avatars.com/api/"
                        ),
                        username: "danawhitfield"
                    ))
                )
            ],
            pageInfo: ListPartnerReferralRequestsResponsePageInfo(
                endCursor: Nullable<String>.value("end_cursor"),
                hasNextPage: false,
                hasPreviousPage: false,
                startCursor: Nullable<String>.value("WyJjdXJzb3IiLDFd")
            )
        )
        let response = try await client.partnerReferralRequests.list(requestOptions: RequestOptions(additionalHeaders: stub.headers))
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
                      "authorized_user_id": "authorized_user_id",
                      "code": "code",
                      "created_at": "created_at",
                      "expires_at": "expires_at",
                      "id": "id",
                      "lead": {
                        "business_type": "business_type",
                        "country": "country",
                        "industry_type": {
                          "business_type": {
                            "id": "id",
                            "name": "name"
                          },
                          "id": "id",
                          "name": "name"
                        },
                        "migrating_from": "migrating_from",
                        "owner": {
                          "badges": [
                            {
                              "type": "whop_team"
                            },
                            {
                              "type": "whop_team"
                            }
                          ],
                          "id": "id",
                          "name": "name",
                          "profile_picture": {
                            "url": "url"
                          },
                          "username": "username"
                        },
                        "owner_email": "owner_email",
                        "owner_phone": "owner_phone",
                        "revenue_band": "revenue_band",
                        "setup_steps": [
                          {
                            "action": "kyc",
                            "status": "incomplete"
                          },
                          {
                            "action": "kyc",
                            "status": "incomplete"
                          }
                        ],
                        "signed_up_at": "signed_up_at",
                        "website": "website"
                      },
                      "max_redemptions": 1,
                      "member_id": "member_id",
                      "message": "message",
                      "name": "name",
                      "partner": {
                        "badges": [
                          {
                            "type": "whop_team"
                          },
                          {
                            "type": "whop_team"
                          }
                        ],
                        "id": "id",
                        "name": "name",
                        "profile_picture": {
                          "url": "url"
                        },
                        "username": "username"
                      },
                      "referring_account": {
                        "id": "id",
                        "title": "title"
                      },
                      "request_type": "manual",
                      "rewards": [
                        {
                          "bot_qualification_type": "sales",
                          "id": "id",
                          "qualification_amount": {
                            "amount": "amount",
                            "currency": "currency",
                            "decimals": 1,
                            "display_decimals": 1
                          },
                          "recipient": "business",
                          "recipient_id": "recipient_id",
                          "reward_amount": {
                            "amount": "amount",
                            "currency": "currency",
                            "decimals": 1,
                            "display_decimals": 1
                          }
                        },
                        {
                          "bot_qualification_type": "sales",
                          "id": "id",
                          "qualification_amount": {
                            "amount": "amount",
                            "currency": "currency",
                            "decimals": 1,
                            "display_decimals": 1
                          },
                          "recipient": "business",
                          "recipient_id": "recipient_id",
                          "reward_amount": {
                            "amount": "amount",
                            "currency": "currency",
                            "decimals": 1,
                            "display_decimals": 1
                          }
                        }
                      ],
                      "status": "not_started",
                      "status_reason": "expired",
                      "updated_at": "updated_at",
                      "user": {
                        "badges": [
                          {
                            "type": "whop_team"
                          },
                          {
                            "type": "whop_team"
                          }
                        ],
                        "id": "id",
                        "name": "name",
                        "profile_picture": {
                          "url": "url"
                        },
                        "username": "username"
                      }
                    },
                    {
                      "account": {
                        "banner_image_url": "banner_image_url",
                        "id": "id",
                        "logo_url": "logo_url",
                        "route": "route",
                        "title": "title"
                      },
                      "authorized_user_id": "authorized_user_id",
                      "code": "code",
                      "created_at": "created_at",
                      "expires_at": "expires_at",
                      "id": "id",
                      "lead": {
                        "business_type": "business_type",
                        "country": "country",
                        "industry_type": {
                          "business_type": {
                            "id": "id",
                            "name": "name"
                          },
                          "id": "id",
                          "name": "name"
                        },
                        "migrating_from": "migrating_from",
                        "owner": {
                          "badges": [
                            {
                              "type": "whop_team"
                            },
                            {
                              "type": "whop_team"
                            }
                          ],
                          "id": "id",
                          "name": "name",
                          "profile_picture": {
                            "url": "url"
                          },
                          "username": "username"
                        },
                        "owner_email": "owner_email",
                        "owner_phone": "owner_phone",
                        "revenue_band": "revenue_band",
                        "setup_steps": [
                          {
                            "action": "kyc",
                            "status": "incomplete"
                          },
                          {
                            "action": "kyc",
                            "status": "incomplete"
                          }
                        ],
                        "signed_up_at": "signed_up_at",
                        "website": "website"
                      },
                      "max_redemptions": 1,
                      "member_id": "member_id",
                      "message": "message",
                      "name": "name",
                      "partner": {
                        "badges": [
                          {
                            "type": "whop_team"
                          },
                          {
                            "type": "whop_team"
                          }
                        ],
                        "id": "id",
                        "name": "name",
                        "profile_picture": {
                          "url": "url"
                        },
                        "username": "username"
                      },
                      "referring_account": {
                        "id": "id",
                        "title": "title"
                      },
                      "request_type": "manual",
                      "rewards": [
                        {
                          "bot_qualification_type": "sales",
                          "id": "id",
                          "qualification_amount": {
                            "amount": "amount",
                            "currency": "currency",
                            "decimals": 1,
                            "display_decimals": 1
                          },
                          "recipient": "business",
                          "recipient_id": "recipient_id",
                          "reward_amount": {
                            "amount": "amount",
                            "currency": "currency",
                            "decimals": 1,
                            "display_decimals": 1
                          }
                        },
                        {
                          "bot_qualification_type": "sales",
                          "id": "id",
                          "qualification_amount": {
                            "amount": "amount",
                            "currency": "currency",
                            "decimals": 1,
                            "display_decimals": 1
                          },
                          "recipient": "business",
                          "recipient_id": "recipient_id",
                          "reward_amount": {
                            "amount": "amount",
                            "currency": "currency",
                            "decimals": 1,
                            "display_decimals": 1
                          }
                        }
                      ],
                      "status": "not_started",
                      "status_reason": "expired",
                      "updated_at": "updated_at",
                      "user": {
                        "badges": [
                          {
                            "type": "whop_team"
                          },
                          {
                            "type": "whop_team"
                          }
                        ],
                        "id": "id",
                        "name": "name",
                        "profile_picture": {
                          "url": "url"
                        },
                        "username": "username"
                      }
                    }
                  ],
                  "page_info": {
                    "end_cursor": "end_cursor",
                    "has_next_page": true,
                    "has_previous_page": true,
                    "start_cursor": "start_cursor"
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
        let expectedResponse = ListPartnerReferralRequestsResponse(
            data: [
                PartnerReferralRequest(
                    account: Nullable<StorefrontAccount>.value(StorefrontAccount(
                        bannerImageUrl: Nullable<String>.value("banner_image_url"),
                        id: "id",
                        logoUrl: Nullable<String>.value("logo_url"),
                        route: "route",
                        title: "title"
                    )),
                    authorizedUserId: Nullable<String>.value("authorized_user_id"),
                    code: Nullable<String>.value("code"),
                    createdAt: "created_at",
                    expiresAt: Nullable<String>.value("expires_at"),
                    id: "id",
                    lead: Nullable<PartnerReferralRequestLead>.value(PartnerReferralRequestLead(
                        businessType: Nullable<String>.value("business_type"),
                        country: Nullable<String>.value("country"),
                        industryType: Nullable<IndustryTypeReference>.value(IndustryTypeReference(
                            businessType: BusinessTypeReference(
                                id: "id",
                                name: "name"
                            ),
                            id: "id",
                            name: "name"
                        )),
                        migratingFrom: Nullable<String>.value("migrating_from"),
                        owner: UserSummary(
                            badges: [
                                UserBadge(
                                    type: UserBadgeType.whopTeam
                                ),
                                UserBadge(
                                    type: UserBadgeType.whopTeam
                                )
                            ],
                            id: "id",
                            name: Nullable<String>.value("name"),
                            profilePicture: UserProfilePicture(
                                url: "url"
                            ),
                            username: "username"
                        ),
                        ownerEmail: Nullable<String>.value("owner_email"),
                        ownerPhone: Nullable<String>.value("owner_phone"),
                        revenueBand: Nullable<String>.value("revenue_band"),
                        setupSteps: [
                            PartnerReferralRequestLeadSetupStep(
                                action: PartnerReferralRequestLeadSetupStepAction.kyc,
                                status: PartnerReferralRequestLeadSetupStepStatus.incomplete
                            ),
                            PartnerReferralRequestLeadSetupStep(
                                action: PartnerReferralRequestLeadSetupStepAction.kyc,
                                status: PartnerReferralRequestLeadSetupStepStatus.incomplete
                            )
                        ],
                        signedUpAt: "signed_up_at",
                        website: Nullable<String>.value("website")
                    )),
                    maxRedemptions: Nullable<Int>.value(1),
                    memberId: Nullable<String>.value("member_id"),
                    message: Nullable<String>.value("message"),
                    name: Nullable<String>.value("name"),
                    partner: UserSummary(
                        badges: [
                            UserBadge(
                                type: UserBadgeType.whopTeam
                            ),
                            UserBadge(
                                type: UserBadgeType.whopTeam
                            )
                        ],
                        id: "id",
                        name: Nullable<String>.value("name"),
                        profilePicture: UserProfilePicture(
                            url: "url"
                        ),
                        username: "username"
                    ),
                    referringAccount: Nullable<AccountSummary>.value(AccountSummary(
                        id: "id",
                        title: "title"
                    )),
                    requestType: PartnerReferralRequestRequestType.manual,
                    rewards: [
                        PartnerReferralReward(
                            botQualificationType: Nullable<PartnerReferralRewardBotQualificationType>.value(PartnerReferralRewardBotQualificationType.sales),
                            id: "id",
                            qualificationAmount: Money(
                                amount: "amount",
                                currency: "currency",
                                decimals: 1,
                                displayDecimals: 1
                            ),
                            recipient: Nullable<PartnerReferralRewardRecipient>.value(PartnerReferralRewardRecipient.business),
                            recipientId: Nullable<String>.value("recipient_id"),
                            rewardAmount: Money(
                                amount: "amount",
                                currency: "currency",
                                decimals: 1,
                                displayDecimals: 1
                            )
                        ),
                        PartnerReferralReward(
                            botQualificationType: Nullable<PartnerReferralRewardBotQualificationType>.value(PartnerReferralRewardBotQualificationType.sales),
                            id: "id",
                            qualificationAmount: Money(
                                amount: "amount",
                                currency: "currency",
                                decimals: 1,
                                displayDecimals: 1
                            ),
                            recipient: Nullable<PartnerReferralRewardRecipient>.value(PartnerReferralRewardRecipient.business),
                            recipientId: Nullable<String>.value("recipient_id"),
                            rewardAmount: Money(
                                amount: "amount",
                                currency: "currency",
                                decimals: 1,
                                displayDecimals: 1
                            )
                        )
                    ],
                    status: Nullable<PartnerReferralRequestStatus>.value(PartnerReferralRequestStatus.notStarted),
                    statusReason: Nullable<PartnerReferralRequestStatusReason>.value(PartnerReferralRequestStatusReason.expired),
                    updatedAt: "updated_at",
                    user: Nullable<UserSummary>.value(UserSummary(
                        badges: [
                            UserBadge(
                                type: UserBadgeType.whopTeam
                            ),
                            UserBadge(
                                type: UserBadgeType.whopTeam
                            )
                        ],
                        id: "id",
                        name: Nullable<String>.value("name"),
                        profilePicture: UserProfilePicture(
                            url: "url"
                        ),
                        username: "username"
                    ))
                ),
                PartnerReferralRequest(
                    account: Nullable<StorefrontAccount>.value(StorefrontAccount(
                        bannerImageUrl: Nullable<String>.value("banner_image_url"),
                        id: "id",
                        logoUrl: Nullable<String>.value("logo_url"),
                        route: "route",
                        title: "title"
                    )),
                    authorizedUserId: Nullable<String>.value("authorized_user_id"),
                    code: Nullable<String>.value("code"),
                    createdAt: "created_at",
                    expiresAt: Nullable<String>.value("expires_at"),
                    id: "id",
                    lead: Nullable<PartnerReferralRequestLead>.value(PartnerReferralRequestLead(
                        businessType: Nullable<String>.value("business_type"),
                        country: Nullable<String>.value("country"),
                        industryType: Nullable<IndustryTypeReference>.value(IndustryTypeReference(
                            businessType: BusinessTypeReference(
                                id: "id",
                                name: "name"
                            ),
                            id: "id",
                            name: "name"
                        )),
                        migratingFrom: Nullable<String>.value("migrating_from"),
                        owner: UserSummary(
                            badges: [
                                UserBadge(
                                    type: UserBadgeType.whopTeam
                                ),
                                UserBadge(
                                    type: UserBadgeType.whopTeam
                                )
                            ],
                            id: "id",
                            name: Nullable<String>.value("name"),
                            profilePicture: UserProfilePicture(
                                url: "url"
                            ),
                            username: "username"
                        ),
                        ownerEmail: Nullable<String>.value("owner_email"),
                        ownerPhone: Nullable<String>.value("owner_phone"),
                        revenueBand: Nullable<String>.value("revenue_band"),
                        setupSteps: [
                            PartnerReferralRequestLeadSetupStep(
                                action: PartnerReferralRequestLeadSetupStepAction.kyc,
                                status: PartnerReferralRequestLeadSetupStepStatus.incomplete
                            ),
                            PartnerReferralRequestLeadSetupStep(
                                action: PartnerReferralRequestLeadSetupStepAction.kyc,
                                status: PartnerReferralRequestLeadSetupStepStatus.incomplete
                            )
                        ],
                        signedUpAt: "signed_up_at",
                        website: Nullable<String>.value("website")
                    )),
                    maxRedemptions: Nullable<Int>.value(1),
                    memberId: Nullable<String>.value("member_id"),
                    message: Nullable<String>.value("message"),
                    name: Nullable<String>.value("name"),
                    partner: UserSummary(
                        badges: [
                            UserBadge(
                                type: UserBadgeType.whopTeam
                            ),
                            UserBadge(
                                type: UserBadgeType.whopTeam
                            )
                        ],
                        id: "id",
                        name: Nullable<String>.value("name"),
                        profilePicture: UserProfilePicture(
                            url: "url"
                        ),
                        username: "username"
                    ),
                    referringAccount: Nullable<AccountSummary>.value(AccountSummary(
                        id: "id",
                        title: "title"
                    )),
                    requestType: PartnerReferralRequestRequestType.manual,
                    rewards: [
                        PartnerReferralReward(
                            botQualificationType: Nullable<PartnerReferralRewardBotQualificationType>.value(PartnerReferralRewardBotQualificationType.sales),
                            id: "id",
                            qualificationAmount: Money(
                                amount: "amount",
                                currency: "currency",
                                decimals: 1,
                                displayDecimals: 1
                            ),
                            recipient: Nullable<PartnerReferralRewardRecipient>.value(PartnerReferralRewardRecipient.business),
                            recipientId: Nullable<String>.value("recipient_id"),
                            rewardAmount: Money(
                                amount: "amount",
                                currency: "currency",
                                decimals: 1,
                                displayDecimals: 1
                            )
                        ),
                        PartnerReferralReward(
                            botQualificationType: Nullable<PartnerReferralRewardBotQualificationType>.value(PartnerReferralRewardBotQualificationType.sales),
                            id: "id",
                            qualificationAmount: Money(
                                amount: "amount",
                                currency: "currency",
                                decimals: 1,
                                displayDecimals: 1
                            ),
                            recipient: Nullable<PartnerReferralRewardRecipient>.value(PartnerReferralRewardRecipient.business),
                            recipientId: Nullable<String>.value("recipient_id"),
                            rewardAmount: Money(
                                amount: "amount",
                                currency: "currency",
                                decimals: 1,
                                displayDecimals: 1
                            )
                        )
                    ],
                    status: Nullable<PartnerReferralRequestStatus>.value(PartnerReferralRequestStatus.notStarted),
                    statusReason: Nullable<PartnerReferralRequestStatusReason>.value(PartnerReferralRequestStatusReason.expired),
                    updatedAt: "updated_at",
                    user: Nullable<UserSummary>.value(UserSummary(
                        badges: [
                            UserBadge(
                                type: UserBadgeType.whopTeam
                            ),
                            UserBadge(
                                type: UserBadgeType.whopTeam
                            )
                        ],
                        id: "id",
                        name: Nullable<String>.value("name"),
                        profilePicture: UserProfilePicture(
                            url: "url"
                        ),
                        username: "username"
                    ))
                )
            ],
            pageInfo: ListPartnerReferralRequestsResponsePageInfo(
                endCursor: Nullable<String>.value("end_cursor"),
                hasNextPage: true,
                hasPreviousPage: true,
                startCursor: Nullable<String>.value("start_cursor")
            )
        )
        let response = try await client.partnerReferralRequests.list(requestOptions: RequestOptions(additionalHeaders: stub.headers))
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
                  "authorized_user_id": "authorized_user_id",
                  "code": "named-link",
                  "created_at": "2026-01-01T12:00:00.000Z",
                  "expires_at": "expires_at",
                  "id": "prfr_xxxxxxxxxxxxxx",
                  "lead": {
                    "business_type": "business_type",
                    "country": "country",
                    "industry_type": {
                      "business_type": {
                        "id": "education",
                        "name": "Education"
                      },
                      "id": "equity_research",
                      "name": "Equity research"
                    },
                    "migrating_from": "migrating_from",
                    "owner": {
                      "badges": [
                        {
                          "type": "whop_team"
                        }
                      ],
                      "id": "user_xxxxxxxxxxxxxx",
                      "name": "Dana Whitfield",
                      "profile_picture": {
                        "url": "https://ui-avatars.com/api/"
                      },
                      "username": "danawhitfield"
                    },
                    "owner_email": "owner_email",
                    "owner_phone": "owner_phone",
                    "revenue_band": "revenue_band",
                    "setup_steps": [
                      {
                        "action": "kyc",
                        "status": "incomplete"
                      }
                    ],
                    "signed_up_at": "signed_up_at",
                    "website": "website"
                  },
                  "max_redemptions": 1,
                  "member_id": "member_id",
                  "message": "message",
                  "name": "Prerit's Link 1",
                  "partner": {
                    "badges": [
                      {
                        "type": "whop_team"
                      }
                    ],
                    "id": "user_xxxxxxxxxxxxxx",
                    "name": "Dana Whitfield",
                    "profile_picture": {
                      "url": "https://ui-avatars.com/api/"
                    },
                    "username": "danawhitfield"
                  },
                  "referring_account": {
                    "id": "biz_xxxxxxxxxxxxxx",
                    "title": "Shine Time Auto Detailing"
                  },
                  "request_type": "manual",
                  "rewards": [
                    {
                      "bot_qualification_type": "sales",
                      "id": "id",
                      "qualification_amount": {
                        "amount": "-1234.56",
                        "currency": "usd",
                        "decimals": 2,
                        "display_decimals": 2
                      },
                      "recipient": "business",
                      "recipient_id": "recipient_id",
                      "reward_amount": {
                        "amount": "-1234.56",
                        "currency": "usd",
                        "decimals": 2,
                        "display_decimals": 2
                      }
                    }
                  ],
                  "status": "not_started",
                  "status_reason": "expired",
                  "updated_at": "2026-01-01T12:00:00.000Z",
                  "user": {
                    "badges": [
                      {
                        "type": "whop_team"
                      }
                    ],
                    "id": "user_xxxxxxxxxxxxxx",
                    "name": "Dana Whitfield",
                    "profile_picture": {
                      "url": "https://ui-avatars.com/api/"
                    },
                    "username": "danawhitfield"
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
        let expectedResponse = PartnerReferralRequest(
            account: Nullable<StorefrontAccount>.value(StorefrontAccount(
                bannerImageUrl: Nullable<String>.value("banner_image_url"),
                id: "biz_xxxxxxxxxxxxxx",
                logoUrl: Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"),
                route: "shine-time-auto-detailing",
                title: "Shine Time Auto Detailing"
            )),
            authorizedUserId: Nullable<String>.value("authorized_user_id"),
            code: Nullable<String>.value("named-link"),
            createdAt: "2026-01-01T12:00:00.000Z",
            expiresAt: Nullable<String>.value("expires_at"),
            id: "prfr_xxxxxxxxxxxxxx",
            lead: Nullable<PartnerReferralRequestLead>.value(PartnerReferralRequestLead(
                businessType: Nullable<String>.value("business_type"),
                country: Nullable<String>.value("country"),
                industryType: Nullable<IndustryTypeReference>.value(IndustryTypeReference(
                    businessType: BusinessTypeReference(
                        id: "education",
                        name: "Education"
                    ),
                    id: "equity_research",
                    name: "Equity research"
                )),
                migratingFrom: Nullable<String>.value("migrating_from"),
                owner: UserSummary(
                    badges: [
                        UserBadge(
                            type: UserBadgeType.whopTeam
                        )
                    ],
                    id: "user_xxxxxxxxxxxxxx",
                    name: Nullable<String>.value("Dana Whitfield"),
                    profilePicture: UserProfilePicture(
                        url: "https://ui-avatars.com/api/"
                    ),
                    username: "danawhitfield"
                ),
                ownerEmail: Nullable<String>.value("owner_email"),
                ownerPhone: Nullable<String>.value("owner_phone"),
                revenueBand: Nullable<String>.value("revenue_band"),
                setupSteps: [
                    PartnerReferralRequestLeadSetupStep(
                        action: PartnerReferralRequestLeadSetupStepAction.kyc,
                        status: PartnerReferralRequestLeadSetupStepStatus.incomplete
                    )
                ],
                signedUpAt: "signed_up_at",
                website: Nullable<String>.value("website")
            )),
            maxRedemptions: Nullable<Int>.value(1),
            memberId: Nullable<String>.value("member_id"),
            message: Nullable<String>.value("message"),
            name: Nullable<String>.value("Prerit's Link 1"),
            partner: UserSummary(
                badges: [
                    UserBadge(
                        type: UserBadgeType.whopTeam
                    )
                ],
                id: "user_xxxxxxxxxxxxxx",
                name: Nullable<String>.value("Dana Whitfield"),
                profilePicture: UserProfilePicture(
                    url: "https://ui-avatars.com/api/"
                ),
                username: "danawhitfield"
            ),
            referringAccount: Nullable<AccountSummary>.value(AccountSummary(
                id: "biz_xxxxxxxxxxxxxx",
                title: "Shine Time Auto Detailing"
            )),
            requestType: PartnerReferralRequestRequestType.manual,
            rewards: [
                PartnerReferralReward(
                    botQualificationType: Nullable<PartnerReferralRewardBotQualificationType>.value(PartnerReferralRewardBotQualificationType.sales),
                    id: "id",
                    qualificationAmount: Money(
                        amount: "-1234.56",
                        currency: "usd",
                        decimals: 2,
                        displayDecimals: 2
                    ),
                    recipient: Nullable<PartnerReferralRewardRecipient>.value(PartnerReferralRewardRecipient.business),
                    recipientId: Nullable<String>.value("recipient_id"),
                    rewardAmount: Money(
                        amount: "-1234.56",
                        currency: "usd",
                        decimals: 2,
                        displayDecimals: 2
                    )
                )
            ],
            status: Nullable<PartnerReferralRequestStatus>.value(PartnerReferralRequestStatus.notStarted),
            statusReason: Nullable<PartnerReferralRequestStatusReason>.value(PartnerReferralRequestStatusReason.expired),
            updatedAt: "2026-01-01T12:00:00.000Z",
            user: Nullable<UserSummary>.value(UserSummary(
                badges: [
                    UserBadge(
                        type: UserBadgeType.whopTeam
                    )
                ],
                id: "user_xxxxxxxxxxxxxx",
                name: Nullable<String>.value("Dana Whitfield"),
                profilePicture: UserProfilePicture(
                    url: "https://ui-avatars.com/api/"
                ),
                username: "danawhitfield"
            ))
        )
        let response = try await client.partnerReferralRequests.create(
            request: CreatePartnerReferralRequestsRequestBody.createPartnerReferralRequestsRequestBodyAccountId(
                CreatePartnerReferralRequestsRequestBodyAccountId(
                    accountId: "biz_xxxxxxxxxxxxxx"
                )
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
                  "authorized_user_id": "authorized_user_id",
                  "code": "code",
                  "created_at": "created_at",
                  "expires_at": "expires_at",
                  "id": "id",
                  "lead": {
                    "business_type": "business_type",
                    "country": "country",
                    "industry_type": {
                      "business_type": {
                        "id": "id",
                        "name": "name"
                      },
                      "id": "id",
                      "name": "name"
                    },
                    "migrating_from": "migrating_from",
                    "owner": {
                      "badges": [
                        {
                          "type": "whop_team"
                        },
                        {
                          "type": "whop_team"
                        }
                      ],
                      "id": "id",
                      "name": "name",
                      "profile_picture": {
                        "url": "url"
                      },
                      "username": "username"
                    },
                    "owner_email": "owner_email",
                    "owner_phone": "owner_phone",
                    "revenue_band": "revenue_band",
                    "setup_steps": [
                      {
                        "action": "kyc",
                        "status": "incomplete"
                      },
                      {
                        "action": "kyc",
                        "status": "incomplete"
                      }
                    ],
                    "signed_up_at": "signed_up_at",
                    "website": "website"
                  },
                  "max_redemptions": 1,
                  "member_id": "member_id",
                  "message": "message",
                  "name": "name",
                  "partner": {
                    "badges": [
                      {
                        "type": "whop_team"
                      },
                      {
                        "type": "whop_team"
                      }
                    ],
                    "id": "id",
                    "name": "name",
                    "profile_picture": {
                      "url": "url"
                    },
                    "username": "username"
                  },
                  "referring_account": {
                    "id": "id",
                    "title": "title"
                  },
                  "request_type": "manual",
                  "rewards": [
                    {
                      "bot_qualification_type": "sales",
                      "id": "id",
                      "qualification_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "recipient": "business",
                      "recipient_id": "recipient_id",
                      "reward_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      }
                    },
                    {
                      "bot_qualification_type": "sales",
                      "id": "id",
                      "qualification_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "recipient": "business",
                      "recipient_id": "recipient_id",
                      "reward_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      }
                    }
                  ],
                  "status": "not_started",
                  "status_reason": "expired",
                  "updated_at": "updated_at",
                  "user": {
                    "badges": [
                      {
                        "type": "whop_team"
                      },
                      {
                        "type": "whop_team"
                      }
                    ],
                    "id": "id",
                    "name": "name",
                    "profile_picture": {
                      "url": "url"
                    },
                    "username": "username"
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
        let expectedResponse = PartnerReferralRequest(
            account: Nullable<StorefrontAccount>.value(StorefrontAccount(
                bannerImageUrl: Nullable<String>.value("banner_image_url"),
                id: "id",
                logoUrl: Nullable<String>.value("logo_url"),
                route: "route",
                title: "title"
            )),
            authorizedUserId: Nullable<String>.value("authorized_user_id"),
            code: Nullable<String>.value("code"),
            createdAt: "created_at",
            expiresAt: Nullable<String>.value("expires_at"),
            id: "id",
            lead: Nullable<PartnerReferralRequestLead>.value(PartnerReferralRequestLead(
                businessType: Nullable<String>.value("business_type"),
                country: Nullable<String>.value("country"),
                industryType: Nullable<IndustryTypeReference>.value(IndustryTypeReference(
                    businessType: BusinessTypeReference(
                        id: "id",
                        name: "name"
                    ),
                    id: "id",
                    name: "name"
                )),
                migratingFrom: Nullable<String>.value("migrating_from"),
                owner: UserSummary(
                    badges: [
                        UserBadge(
                            type: UserBadgeType.whopTeam
                        ),
                        UserBadge(
                            type: UserBadgeType.whopTeam
                        )
                    ],
                    id: "id",
                    name: Nullable<String>.value("name"),
                    profilePicture: UserProfilePicture(
                        url: "url"
                    ),
                    username: "username"
                ),
                ownerEmail: Nullable<String>.value("owner_email"),
                ownerPhone: Nullable<String>.value("owner_phone"),
                revenueBand: Nullable<String>.value("revenue_band"),
                setupSteps: [
                    PartnerReferralRequestLeadSetupStep(
                        action: PartnerReferralRequestLeadSetupStepAction.kyc,
                        status: PartnerReferralRequestLeadSetupStepStatus.incomplete
                    ),
                    PartnerReferralRequestLeadSetupStep(
                        action: PartnerReferralRequestLeadSetupStepAction.kyc,
                        status: PartnerReferralRequestLeadSetupStepStatus.incomplete
                    )
                ],
                signedUpAt: "signed_up_at",
                website: Nullable<String>.value("website")
            )),
            maxRedemptions: Nullable<Int>.value(1),
            memberId: Nullable<String>.value("member_id"),
            message: Nullable<String>.value("message"),
            name: Nullable<String>.value("name"),
            partner: UserSummary(
                badges: [
                    UserBadge(
                        type: UserBadgeType.whopTeam
                    ),
                    UserBadge(
                        type: UserBadgeType.whopTeam
                    )
                ],
                id: "id",
                name: Nullable<String>.value("name"),
                profilePicture: UserProfilePicture(
                    url: "url"
                ),
                username: "username"
            ),
            referringAccount: Nullable<AccountSummary>.value(AccountSummary(
                id: "id",
                title: "title"
            )),
            requestType: PartnerReferralRequestRequestType.manual,
            rewards: [
                PartnerReferralReward(
                    botQualificationType: Nullable<PartnerReferralRewardBotQualificationType>.value(PartnerReferralRewardBotQualificationType.sales),
                    id: "id",
                    qualificationAmount: Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    ),
                    recipient: Nullable<PartnerReferralRewardRecipient>.value(PartnerReferralRewardRecipient.business),
                    recipientId: Nullable<String>.value("recipient_id"),
                    rewardAmount: Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    )
                ),
                PartnerReferralReward(
                    botQualificationType: Nullable<PartnerReferralRewardBotQualificationType>.value(PartnerReferralRewardBotQualificationType.sales),
                    id: "id",
                    qualificationAmount: Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    ),
                    recipient: Nullable<PartnerReferralRewardRecipient>.value(PartnerReferralRewardRecipient.business),
                    recipientId: Nullable<String>.value("recipient_id"),
                    rewardAmount: Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    )
                )
            ],
            status: Nullable<PartnerReferralRequestStatus>.value(PartnerReferralRequestStatus.notStarted),
            statusReason: Nullable<PartnerReferralRequestStatusReason>.value(PartnerReferralRequestStatusReason.expired),
            updatedAt: "updated_at",
            user: Nullable<UserSummary>.value(UserSummary(
                badges: [
                    UserBadge(
                        type: UserBadgeType.whopTeam
                    ),
                    UserBadge(
                        type: UserBadgeType.whopTeam
                    )
                ],
                id: "id",
                name: Nullable<String>.value("name"),
                profilePicture: UserProfilePicture(
                    url: "url"
                ),
                username: "username"
            ))
        )
        let response = try await client.partnerReferralRequests.create(
            request: CreatePartnerReferralRequestsRequestBody.createPartnerReferralRequestsRequestBodyAccountId(
                CreatePartnerReferralRequestsRequestBodyAccountId(
                    accountId: "account_id"
                )
            ),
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
                  "authorized_user_id": "authorized_user_id",
                  "code": "named-link",
                  "created_at": "2026-01-01T12:00:00.000Z",
                  "expires_at": "expires_at",
                  "id": "prfr_xxxxxxxxxxxxxx",
                  "lead": {
                    "business_type": "business_type",
                    "country": "country",
                    "industry_type": {
                      "business_type": {
                        "id": "education",
                        "name": "Education"
                      },
                      "id": "equity_research",
                      "name": "Equity research"
                    },
                    "migrating_from": "migrating_from",
                    "owner": {
                      "badges": [
                        {
                          "type": "whop_team"
                        }
                      ],
                      "id": "user_xxxxxxxxxxxxxx",
                      "name": "Dana Whitfield",
                      "profile_picture": {
                        "url": "https://ui-avatars.com/api/"
                      },
                      "username": "danawhitfield"
                    },
                    "owner_email": "owner_email",
                    "owner_phone": "owner_phone",
                    "revenue_band": "revenue_band",
                    "setup_steps": [
                      {
                        "action": "kyc",
                        "status": "incomplete"
                      }
                    ],
                    "signed_up_at": "signed_up_at",
                    "website": "website"
                  },
                  "max_redemptions": 1,
                  "member_id": "member_id",
                  "message": "message",
                  "name": "Prerit's Link 1",
                  "partner": {
                    "badges": [
                      {
                        "type": "whop_team"
                      }
                    ],
                    "id": "user_xxxxxxxxxxxxxx",
                    "name": "Dana Whitfield",
                    "profile_picture": {
                      "url": "https://ui-avatars.com/api/"
                    },
                    "username": "danawhitfield"
                  },
                  "referring_account": {
                    "id": "biz_xxxxxxxxxxxxxx",
                    "title": "Shine Time Auto Detailing"
                  },
                  "request_type": "manual",
                  "rewards": [
                    {
                      "bot_qualification_type": "sales",
                      "id": "id",
                      "qualification_amount": {
                        "amount": "-1234.56",
                        "currency": "usd",
                        "decimals": 2,
                        "display_decimals": 2
                      },
                      "recipient": "business",
                      "recipient_id": "recipient_id",
                      "reward_amount": {
                        "amount": "-1234.56",
                        "currency": "usd",
                        "decimals": 2,
                        "display_decimals": 2
                      }
                    }
                  ],
                  "status": "not_started",
                  "status_reason": "expired",
                  "updated_at": "2026-01-01T12:00:00.000Z",
                  "user": {
                    "badges": [
                      {
                        "type": "whop_team"
                      }
                    ],
                    "id": "user_xxxxxxxxxxxxxx",
                    "name": "Dana Whitfield",
                    "profile_picture": {
                      "url": "https://ui-avatars.com/api/"
                    },
                    "username": "danawhitfield"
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
        let expectedResponse = PartnerReferralRequest(
            account: Nullable<StorefrontAccount>.value(StorefrontAccount(
                bannerImageUrl: Nullable<String>.value("banner_image_url"),
                id: "biz_xxxxxxxxxxxxxx",
                logoUrl: Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"),
                route: "shine-time-auto-detailing",
                title: "Shine Time Auto Detailing"
            )),
            authorizedUserId: Nullable<String>.value("authorized_user_id"),
            code: Nullable<String>.value("named-link"),
            createdAt: "2026-01-01T12:00:00.000Z",
            expiresAt: Nullable<String>.value("expires_at"),
            id: "prfr_xxxxxxxxxxxxxx",
            lead: Nullable<PartnerReferralRequestLead>.value(PartnerReferralRequestLead(
                businessType: Nullable<String>.value("business_type"),
                country: Nullable<String>.value("country"),
                industryType: Nullable<IndustryTypeReference>.value(IndustryTypeReference(
                    businessType: BusinessTypeReference(
                        id: "education",
                        name: "Education"
                    ),
                    id: "equity_research",
                    name: "Equity research"
                )),
                migratingFrom: Nullable<String>.value("migrating_from"),
                owner: UserSummary(
                    badges: [
                        UserBadge(
                            type: UserBadgeType.whopTeam
                        )
                    ],
                    id: "user_xxxxxxxxxxxxxx",
                    name: Nullable<String>.value("Dana Whitfield"),
                    profilePicture: UserProfilePicture(
                        url: "https://ui-avatars.com/api/"
                    ),
                    username: "danawhitfield"
                ),
                ownerEmail: Nullable<String>.value("owner_email"),
                ownerPhone: Nullable<String>.value("owner_phone"),
                revenueBand: Nullable<String>.value("revenue_band"),
                setupSteps: [
                    PartnerReferralRequestLeadSetupStep(
                        action: PartnerReferralRequestLeadSetupStepAction.kyc,
                        status: PartnerReferralRequestLeadSetupStepStatus.incomplete
                    )
                ],
                signedUpAt: "signed_up_at",
                website: Nullable<String>.value("website")
            )),
            maxRedemptions: Nullable<Int>.value(1),
            memberId: Nullable<String>.value("member_id"),
            message: Nullable<String>.value("message"),
            name: Nullable<String>.value("Prerit's Link 1"),
            partner: UserSummary(
                badges: [
                    UserBadge(
                        type: UserBadgeType.whopTeam
                    )
                ],
                id: "user_xxxxxxxxxxxxxx",
                name: Nullable<String>.value("Dana Whitfield"),
                profilePicture: UserProfilePicture(
                    url: "https://ui-avatars.com/api/"
                ),
                username: "danawhitfield"
            ),
            referringAccount: Nullable<AccountSummary>.value(AccountSummary(
                id: "biz_xxxxxxxxxxxxxx",
                title: "Shine Time Auto Detailing"
            )),
            requestType: PartnerReferralRequestRequestType.manual,
            rewards: [
                PartnerReferralReward(
                    botQualificationType: Nullable<PartnerReferralRewardBotQualificationType>.value(PartnerReferralRewardBotQualificationType.sales),
                    id: "id",
                    qualificationAmount: Money(
                        amount: "-1234.56",
                        currency: "usd",
                        decimals: 2,
                        displayDecimals: 2
                    ),
                    recipient: Nullable<PartnerReferralRewardRecipient>.value(PartnerReferralRewardRecipient.business),
                    recipientId: Nullable<String>.value("recipient_id"),
                    rewardAmount: Money(
                        amount: "-1234.56",
                        currency: "usd",
                        decimals: 2,
                        displayDecimals: 2
                    )
                )
            ],
            status: Nullable<PartnerReferralRequestStatus>.value(PartnerReferralRequestStatus.notStarted),
            statusReason: Nullable<PartnerReferralRequestStatusReason>.value(PartnerReferralRequestStatusReason.expired),
            updatedAt: "2026-01-01T12:00:00.000Z",
            user: Nullable<UserSummary>.value(UserSummary(
                badges: [
                    UserBadge(
                        type: UserBadgeType.whopTeam
                    )
                ],
                id: "user_xxxxxxxxxxxxxx",
                name: Nullable<String>.value("Dana Whitfield"),
                profilePicture: UserProfilePicture(
                    url: "https://ui-avatars.com/api/"
                ),
                username: "danawhitfield"
            ))
        )
        let response = try await client.partnerReferralRequests.retrieve(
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
                  "authorized_user_id": "authorized_user_id",
                  "code": "code",
                  "created_at": "created_at",
                  "expires_at": "expires_at",
                  "id": "id",
                  "lead": {
                    "business_type": "business_type",
                    "country": "country",
                    "industry_type": {
                      "business_type": {
                        "id": "id",
                        "name": "name"
                      },
                      "id": "id",
                      "name": "name"
                    },
                    "migrating_from": "migrating_from",
                    "owner": {
                      "badges": [
                        {
                          "type": "whop_team"
                        },
                        {
                          "type": "whop_team"
                        }
                      ],
                      "id": "id",
                      "name": "name",
                      "profile_picture": {
                        "url": "url"
                      },
                      "username": "username"
                    },
                    "owner_email": "owner_email",
                    "owner_phone": "owner_phone",
                    "revenue_band": "revenue_band",
                    "setup_steps": [
                      {
                        "action": "kyc",
                        "status": "incomplete"
                      },
                      {
                        "action": "kyc",
                        "status": "incomplete"
                      }
                    ],
                    "signed_up_at": "signed_up_at",
                    "website": "website"
                  },
                  "max_redemptions": 1,
                  "member_id": "member_id",
                  "message": "message",
                  "name": "name",
                  "partner": {
                    "badges": [
                      {
                        "type": "whop_team"
                      },
                      {
                        "type": "whop_team"
                      }
                    ],
                    "id": "id",
                    "name": "name",
                    "profile_picture": {
                      "url": "url"
                    },
                    "username": "username"
                  },
                  "referring_account": {
                    "id": "id",
                    "title": "title"
                  },
                  "request_type": "manual",
                  "rewards": [
                    {
                      "bot_qualification_type": "sales",
                      "id": "id",
                      "qualification_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "recipient": "business",
                      "recipient_id": "recipient_id",
                      "reward_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      }
                    },
                    {
                      "bot_qualification_type": "sales",
                      "id": "id",
                      "qualification_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "recipient": "business",
                      "recipient_id": "recipient_id",
                      "reward_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      }
                    }
                  ],
                  "status": "not_started",
                  "status_reason": "expired",
                  "updated_at": "updated_at",
                  "user": {
                    "badges": [
                      {
                        "type": "whop_team"
                      },
                      {
                        "type": "whop_team"
                      }
                    ],
                    "id": "id",
                    "name": "name",
                    "profile_picture": {
                      "url": "url"
                    },
                    "username": "username"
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
        let expectedResponse = PartnerReferralRequest(
            account: Nullable<StorefrontAccount>.value(StorefrontAccount(
                bannerImageUrl: Nullable<String>.value("banner_image_url"),
                id: "id",
                logoUrl: Nullable<String>.value("logo_url"),
                route: "route",
                title: "title"
            )),
            authorizedUserId: Nullable<String>.value("authorized_user_id"),
            code: Nullable<String>.value("code"),
            createdAt: "created_at",
            expiresAt: Nullable<String>.value("expires_at"),
            id: "id",
            lead: Nullable<PartnerReferralRequestLead>.value(PartnerReferralRequestLead(
                businessType: Nullable<String>.value("business_type"),
                country: Nullable<String>.value("country"),
                industryType: Nullable<IndustryTypeReference>.value(IndustryTypeReference(
                    businessType: BusinessTypeReference(
                        id: "id",
                        name: "name"
                    ),
                    id: "id",
                    name: "name"
                )),
                migratingFrom: Nullable<String>.value("migrating_from"),
                owner: UserSummary(
                    badges: [
                        UserBadge(
                            type: UserBadgeType.whopTeam
                        ),
                        UserBadge(
                            type: UserBadgeType.whopTeam
                        )
                    ],
                    id: "id",
                    name: Nullable<String>.value("name"),
                    profilePicture: UserProfilePicture(
                        url: "url"
                    ),
                    username: "username"
                ),
                ownerEmail: Nullable<String>.value("owner_email"),
                ownerPhone: Nullable<String>.value("owner_phone"),
                revenueBand: Nullable<String>.value("revenue_band"),
                setupSteps: [
                    PartnerReferralRequestLeadSetupStep(
                        action: PartnerReferralRequestLeadSetupStepAction.kyc,
                        status: PartnerReferralRequestLeadSetupStepStatus.incomplete
                    ),
                    PartnerReferralRequestLeadSetupStep(
                        action: PartnerReferralRequestLeadSetupStepAction.kyc,
                        status: PartnerReferralRequestLeadSetupStepStatus.incomplete
                    )
                ],
                signedUpAt: "signed_up_at",
                website: Nullable<String>.value("website")
            )),
            maxRedemptions: Nullable<Int>.value(1),
            memberId: Nullable<String>.value("member_id"),
            message: Nullable<String>.value("message"),
            name: Nullable<String>.value("name"),
            partner: UserSummary(
                badges: [
                    UserBadge(
                        type: UserBadgeType.whopTeam
                    ),
                    UserBadge(
                        type: UserBadgeType.whopTeam
                    )
                ],
                id: "id",
                name: Nullable<String>.value("name"),
                profilePicture: UserProfilePicture(
                    url: "url"
                ),
                username: "username"
            ),
            referringAccount: Nullable<AccountSummary>.value(AccountSummary(
                id: "id",
                title: "title"
            )),
            requestType: PartnerReferralRequestRequestType.manual,
            rewards: [
                PartnerReferralReward(
                    botQualificationType: Nullable<PartnerReferralRewardBotQualificationType>.value(PartnerReferralRewardBotQualificationType.sales),
                    id: "id",
                    qualificationAmount: Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    ),
                    recipient: Nullable<PartnerReferralRewardRecipient>.value(PartnerReferralRewardRecipient.business),
                    recipientId: Nullable<String>.value("recipient_id"),
                    rewardAmount: Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    )
                ),
                PartnerReferralReward(
                    botQualificationType: Nullable<PartnerReferralRewardBotQualificationType>.value(PartnerReferralRewardBotQualificationType.sales),
                    id: "id",
                    qualificationAmount: Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    ),
                    recipient: Nullable<PartnerReferralRewardRecipient>.value(PartnerReferralRewardRecipient.business),
                    recipientId: Nullable<String>.value("recipient_id"),
                    rewardAmount: Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    )
                )
            ],
            status: Nullable<PartnerReferralRequestStatus>.value(PartnerReferralRequestStatus.notStarted),
            statusReason: Nullable<PartnerReferralRequestStatusReason>.value(PartnerReferralRequestStatusReason.expired),
            updatedAt: "updated_at",
            user: Nullable<UserSummary>.value(UserSummary(
                badges: [
                    UserBadge(
                        type: UserBadgeType.whopTeam
                    ),
                    UserBadge(
                        type: UserBadgeType.whopTeam
                    )
                ],
                id: "id",
                name: Nullable<String>.value("name"),
                profilePicture: UserProfilePicture(
                    url: "url"
                ),
                username: "username"
            ))
        )
        let response = try await client.partnerReferralRequests.retrieve(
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
                  "authorized_user_id": "authorized_user_id",
                  "code": "named-link",
                  "created_at": "2026-01-01T12:00:00.000Z",
                  "expires_at": "expires_at",
                  "id": "prfr_xxxxxxxxxxxxxx",
                  "lead": {
                    "business_type": "business_type",
                    "country": "country",
                    "industry_type": {
                      "business_type": {
                        "id": "education",
                        "name": "Education"
                      },
                      "id": "equity_research",
                      "name": "Equity research"
                    },
                    "migrating_from": "migrating_from",
                    "owner": {
                      "badges": [
                        {
                          "type": "whop_team"
                        }
                      ],
                      "id": "user_xxxxxxxxxxxxxx",
                      "name": "Dana Whitfield",
                      "profile_picture": {
                        "url": "https://ui-avatars.com/api/"
                      },
                      "username": "danawhitfield"
                    },
                    "owner_email": "owner_email",
                    "owner_phone": "owner_phone",
                    "revenue_band": "revenue_band",
                    "setup_steps": [
                      {
                        "action": "kyc",
                        "status": "incomplete"
                      }
                    ],
                    "signed_up_at": "signed_up_at",
                    "website": "website"
                  },
                  "max_redemptions": 1,
                  "member_id": "member_id",
                  "message": "message",
                  "name": "Prerit's Link 1",
                  "partner": {
                    "badges": [
                      {
                        "type": "whop_team"
                      }
                    ],
                    "id": "user_xxxxxxxxxxxxxx",
                    "name": "Dana Whitfield",
                    "profile_picture": {
                      "url": "https://ui-avatars.com/api/"
                    },
                    "username": "danawhitfield"
                  },
                  "referring_account": {
                    "id": "biz_xxxxxxxxxxxxxx",
                    "title": "Shine Time Auto Detailing"
                  },
                  "request_type": "manual",
                  "rewards": [
                    {
                      "bot_qualification_type": "sales",
                      "id": "id",
                      "qualification_amount": {
                        "amount": "-1234.56",
                        "currency": "usd",
                        "decimals": 2,
                        "display_decimals": 2
                      },
                      "recipient": "business",
                      "recipient_id": "recipient_id",
                      "reward_amount": {
                        "amount": "-1234.56",
                        "currency": "usd",
                        "decimals": 2,
                        "display_decimals": 2
                      }
                    }
                  ],
                  "status": "not_started",
                  "status_reason": "expired",
                  "updated_at": "2026-01-01T12:00:00.000Z",
                  "user": {
                    "badges": [
                      {
                        "type": "whop_team"
                      }
                    ],
                    "id": "user_xxxxxxxxxxxxxx",
                    "name": "Dana Whitfield",
                    "profile_picture": {
                      "url": "https://ui-avatars.com/api/"
                    },
                    "username": "danawhitfield"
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
        let expectedResponse = PartnerReferralRequest(
            account: Nullable<StorefrontAccount>.value(StorefrontAccount(
                bannerImageUrl: Nullable<String>.value("banner_image_url"),
                id: "biz_xxxxxxxxxxxxxx",
                logoUrl: Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"),
                route: "shine-time-auto-detailing",
                title: "Shine Time Auto Detailing"
            )),
            authorizedUserId: Nullable<String>.value("authorized_user_id"),
            code: Nullable<String>.value("named-link"),
            createdAt: "2026-01-01T12:00:00.000Z",
            expiresAt: Nullable<String>.value("expires_at"),
            id: "prfr_xxxxxxxxxxxxxx",
            lead: Nullable<PartnerReferralRequestLead>.value(PartnerReferralRequestLead(
                businessType: Nullable<String>.value("business_type"),
                country: Nullable<String>.value("country"),
                industryType: Nullable<IndustryTypeReference>.value(IndustryTypeReference(
                    businessType: BusinessTypeReference(
                        id: "education",
                        name: "Education"
                    ),
                    id: "equity_research",
                    name: "Equity research"
                )),
                migratingFrom: Nullable<String>.value("migrating_from"),
                owner: UserSummary(
                    badges: [
                        UserBadge(
                            type: UserBadgeType.whopTeam
                        )
                    ],
                    id: "user_xxxxxxxxxxxxxx",
                    name: Nullable<String>.value("Dana Whitfield"),
                    profilePicture: UserProfilePicture(
                        url: "https://ui-avatars.com/api/"
                    ),
                    username: "danawhitfield"
                ),
                ownerEmail: Nullable<String>.value("owner_email"),
                ownerPhone: Nullable<String>.value("owner_phone"),
                revenueBand: Nullable<String>.value("revenue_band"),
                setupSteps: [
                    PartnerReferralRequestLeadSetupStep(
                        action: PartnerReferralRequestLeadSetupStepAction.kyc,
                        status: PartnerReferralRequestLeadSetupStepStatus.incomplete
                    )
                ],
                signedUpAt: "signed_up_at",
                website: Nullable<String>.value("website")
            )),
            maxRedemptions: Nullable<Int>.value(1),
            memberId: Nullable<String>.value("member_id"),
            message: Nullable<String>.value("message"),
            name: Nullable<String>.value("Prerit's Link 1"),
            partner: UserSummary(
                badges: [
                    UserBadge(
                        type: UserBadgeType.whopTeam
                    )
                ],
                id: "user_xxxxxxxxxxxxxx",
                name: Nullable<String>.value("Dana Whitfield"),
                profilePicture: UserProfilePicture(
                    url: "https://ui-avatars.com/api/"
                ),
                username: "danawhitfield"
            ),
            referringAccount: Nullable<AccountSummary>.value(AccountSummary(
                id: "biz_xxxxxxxxxxxxxx",
                title: "Shine Time Auto Detailing"
            )),
            requestType: PartnerReferralRequestRequestType.manual,
            rewards: [
                PartnerReferralReward(
                    botQualificationType: Nullable<PartnerReferralRewardBotQualificationType>.value(PartnerReferralRewardBotQualificationType.sales),
                    id: "id",
                    qualificationAmount: Money(
                        amount: "-1234.56",
                        currency: "usd",
                        decimals: 2,
                        displayDecimals: 2
                    ),
                    recipient: Nullable<PartnerReferralRewardRecipient>.value(PartnerReferralRewardRecipient.business),
                    recipientId: Nullable<String>.value("recipient_id"),
                    rewardAmount: Money(
                        amount: "-1234.56",
                        currency: "usd",
                        decimals: 2,
                        displayDecimals: 2
                    )
                )
            ],
            status: Nullable<PartnerReferralRequestStatus>.value(PartnerReferralRequestStatus.notStarted),
            statusReason: Nullable<PartnerReferralRequestStatusReason>.value(PartnerReferralRequestStatusReason.expired),
            updatedAt: "2026-01-01T12:00:00.000Z",
            user: Nullable<UserSummary>.value(UserSummary(
                badges: [
                    UserBadge(
                        type: UserBadgeType.whopTeam
                    )
                ],
                id: "user_xxxxxxxxxxxxxx",
                name: Nullable<String>.value("Dana Whitfield"),
                profilePicture: UserProfilePicture(
                    url: "https://ui-avatars.com/api/"
                ),
                username: "danawhitfield"
            ))
        )
        let response = try await client.partnerReferralRequests.update(
            id: "id",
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
                  "account": {
                    "banner_image_url": "banner_image_url",
                    "id": "id",
                    "logo_url": "logo_url",
                    "route": "route",
                    "title": "title"
                  },
                  "authorized_user_id": "authorized_user_id",
                  "code": "code",
                  "created_at": "created_at",
                  "expires_at": "expires_at",
                  "id": "id",
                  "lead": {
                    "business_type": "business_type",
                    "country": "country",
                    "industry_type": {
                      "business_type": {
                        "id": "id",
                        "name": "name"
                      },
                      "id": "id",
                      "name": "name"
                    },
                    "migrating_from": "migrating_from",
                    "owner": {
                      "badges": [
                        {
                          "type": "whop_team"
                        },
                        {
                          "type": "whop_team"
                        }
                      ],
                      "id": "id",
                      "name": "name",
                      "profile_picture": {
                        "url": "url"
                      },
                      "username": "username"
                    },
                    "owner_email": "owner_email",
                    "owner_phone": "owner_phone",
                    "revenue_band": "revenue_band",
                    "setup_steps": [
                      {
                        "action": "kyc",
                        "status": "incomplete"
                      },
                      {
                        "action": "kyc",
                        "status": "incomplete"
                      }
                    ],
                    "signed_up_at": "signed_up_at",
                    "website": "website"
                  },
                  "max_redemptions": 1,
                  "member_id": "member_id",
                  "message": "message",
                  "name": "name",
                  "partner": {
                    "badges": [
                      {
                        "type": "whop_team"
                      },
                      {
                        "type": "whop_team"
                      }
                    ],
                    "id": "id",
                    "name": "name",
                    "profile_picture": {
                      "url": "url"
                    },
                    "username": "username"
                  },
                  "referring_account": {
                    "id": "id",
                    "title": "title"
                  },
                  "request_type": "manual",
                  "rewards": [
                    {
                      "bot_qualification_type": "sales",
                      "id": "id",
                      "qualification_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "recipient": "business",
                      "recipient_id": "recipient_id",
                      "reward_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      }
                    },
                    {
                      "bot_qualification_type": "sales",
                      "id": "id",
                      "qualification_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "recipient": "business",
                      "recipient_id": "recipient_id",
                      "reward_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      }
                    }
                  ],
                  "status": "not_started",
                  "status_reason": "expired",
                  "updated_at": "updated_at",
                  "user": {
                    "badges": [
                      {
                        "type": "whop_team"
                      },
                      {
                        "type": "whop_team"
                      }
                    ],
                    "id": "id",
                    "name": "name",
                    "profile_picture": {
                      "url": "url"
                    },
                    "username": "username"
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
        let expectedResponse = PartnerReferralRequest(
            account: Nullable<StorefrontAccount>.value(StorefrontAccount(
                bannerImageUrl: Nullable<String>.value("banner_image_url"),
                id: "id",
                logoUrl: Nullable<String>.value("logo_url"),
                route: "route",
                title: "title"
            )),
            authorizedUserId: Nullable<String>.value("authorized_user_id"),
            code: Nullable<String>.value("code"),
            createdAt: "created_at",
            expiresAt: Nullable<String>.value("expires_at"),
            id: "id",
            lead: Nullable<PartnerReferralRequestLead>.value(PartnerReferralRequestLead(
                businessType: Nullable<String>.value("business_type"),
                country: Nullable<String>.value("country"),
                industryType: Nullable<IndustryTypeReference>.value(IndustryTypeReference(
                    businessType: BusinessTypeReference(
                        id: "id",
                        name: "name"
                    ),
                    id: "id",
                    name: "name"
                )),
                migratingFrom: Nullable<String>.value("migrating_from"),
                owner: UserSummary(
                    badges: [
                        UserBadge(
                            type: UserBadgeType.whopTeam
                        ),
                        UserBadge(
                            type: UserBadgeType.whopTeam
                        )
                    ],
                    id: "id",
                    name: Nullable<String>.value("name"),
                    profilePicture: UserProfilePicture(
                        url: "url"
                    ),
                    username: "username"
                ),
                ownerEmail: Nullable<String>.value("owner_email"),
                ownerPhone: Nullable<String>.value("owner_phone"),
                revenueBand: Nullable<String>.value("revenue_band"),
                setupSteps: [
                    PartnerReferralRequestLeadSetupStep(
                        action: PartnerReferralRequestLeadSetupStepAction.kyc,
                        status: PartnerReferralRequestLeadSetupStepStatus.incomplete
                    ),
                    PartnerReferralRequestLeadSetupStep(
                        action: PartnerReferralRequestLeadSetupStepAction.kyc,
                        status: PartnerReferralRequestLeadSetupStepStatus.incomplete
                    )
                ],
                signedUpAt: "signed_up_at",
                website: Nullable<String>.value("website")
            )),
            maxRedemptions: Nullable<Int>.value(1),
            memberId: Nullable<String>.value("member_id"),
            message: Nullable<String>.value("message"),
            name: Nullable<String>.value("name"),
            partner: UserSummary(
                badges: [
                    UserBadge(
                        type: UserBadgeType.whopTeam
                    ),
                    UserBadge(
                        type: UserBadgeType.whopTeam
                    )
                ],
                id: "id",
                name: Nullable<String>.value("name"),
                profilePicture: UserProfilePicture(
                    url: "url"
                ),
                username: "username"
            ),
            referringAccount: Nullable<AccountSummary>.value(AccountSummary(
                id: "id",
                title: "title"
            )),
            requestType: PartnerReferralRequestRequestType.manual,
            rewards: [
                PartnerReferralReward(
                    botQualificationType: Nullable<PartnerReferralRewardBotQualificationType>.value(PartnerReferralRewardBotQualificationType.sales),
                    id: "id",
                    qualificationAmount: Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    ),
                    recipient: Nullable<PartnerReferralRewardRecipient>.value(PartnerReferralRewardRecipient.business),
                    recipientId: Nullable<String>.value("recipient_id"),
                    rewardAmount: Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    )
                ),
                PartnerReferralReward(
                    botQualificationType: Nullable<PartnerReferralRewardBotQualificationType>.value(PartnerReferralRewardBotQualificationType.sales),
                    id: "id",
                    qualificationAmount: Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    ),
                    recipient: Nullable<PartnerReferralRewardRecipient>.value(PartnerReferralRewardRecipient.business),
                    recipientId: Nullable<String>.value("recipient_id"),
                    rewardAmount: Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    )
                )
            ],
            status: Nullable<PartnerReferralRequestStatus>.value(PartnerReferralRequestStatus.notStarted),
            statusReason: Nullable<PartnerReferralRequestStatusReason>.value(PartnerReferralRequestStatusReason.expired),
            updatedAt: "updated_at",
            user: Nullable<UserSummary>.value(UserSummary(
                badges: [
                    UserBadge(
                        type: UserBadgeType.whopTeam
                    ),
                    UserBadge(
                        type: UserBadgeType.whopTeam
                    )
                ],
                id: "id",
                name: Nullable<String>.value("name"),
                profilePicture: UserProfilePicture(
                    url: "url"
                ),
                username: "username"
            ))
        )
        let response = try await client.partnerReferralRequests.update(
            id: "id",
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func accept1() async throws -> Void {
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
                  "authorized_user_id": "authorized_user_id",
                  "code": "named-link",
                  "created_at": "2026-01-01T12:00:00.000Z",
                  "expires_at": "expires_at",
                  "id": "prfr_xxxxxxxxxxxxxx",
                  "lead": {
                    "business_type": "business_type",
                    "country": "country",
                    "industry_type": {
                      "business_type": {
                        "id": "education",
                        "name": "Education"
                      },
                      "id": "equity_research",
                      "name": "Equity research"
                    },
                    "migrating_from": "migrating_from",
                    "owner": {
                      "badges": [
                        {
                          "type": "whop_team"
                        }
                      ],
                      "id": "user_xxxxxxxxxxxxxx",
                      "name": "Dana Whitfield",
                      "profile_picture": {
                        "url": "https://ui-avatars.com/api/"
                      },
                      "username": "danawhitfield"
                    },
                    "owner_email": "owner_email",
                    "owner_phone": "owner_phone",
                    "revenue_band": "revenue_band",
                    "setup_steps": [
                      {
                        "action": "kyc",
                        "status": "incomplete"
                      }
                    ],
                    "signed_up_at": "signed_up_at",
                    "website": "website"
                  },
                  "max_redemptions": 1,
                  "member_id": "member_id",
                  "message": "message",
                  "name": "Prerit's Link 1",
                  "partner": {
                    "badges": [
                      {
                        "type": "whop_team"
                      }
                    ],
                    "id": "user_xxxxxxxxxxxxxx",
                    "name": "Dana Whitfield",
                    "profile_picture": {
                      "url": "https://ui-avatars.com/api/"
                    },
                    "username": "danawhitfield"
                  },
                  "referring_account": {
                    "id": "biz_xxxxxxxxxxxxxx",
                    "title": "Shine Time Auto Detailing"
                  },
                  "request_type": "manual",
                  "rewards": [
                    {
                      "bot_qualification_type": "sales",
                      "id": "id",
                      "qualification_amount": {
                        "amount": "-1234.56",
                        "currency": "usd",
                        "decimals": 2,
                        "display_decimals": 2
                      },
                      "recipient": "business",
                      "recipient_id": "recipient_id",
                      "reward_amount": {
                        "amount": "-1234.56",
                        "currency": "usd",
                        "decimals": 2,
                        "display_decimals": 2
                      }
                    }
                  ],
                  "status": "not_started",
                  "status_reason": "expired",
                  "updated_at": "2026-01-01T12:00:00.000Z",
                  "user": {
                    "badges": [
                      {
                        "type": "whop_team"
                      }
                    ],
                    "id": "user_xxxxxxxxxxxxxx",
                    "name": "Dana Whitfield",
                    "profile_picture": {
                      "url": "https://ui-avatars.com/api/"
                    },
                    "username": "danawhitfield"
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
        let expectedResponse = PartnerReferralRequest(
            account: Nullable<StorefrontAccount>.value(StorefrontAccount(
                bannerImageUrl: Nullable<String>.value("banner_image_url"),
                id: "biz_xxxxxxxxxxxxxx",
                logoUrl: Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"),
                route: "shine-time-auto-detailing",
                title: "Shine Time Auto Detailing"
            )),
            authorizedUserId: Nullable<String>.value("authorized_user_id"),
            code: Nullable<String>.value("named-link"),
            createdAt: "2026-01-01T12:00:00.000Z",
            expiresAt: Nullable<String>.value("expires_at"),
            id: "prfr_xxxxxxxxxxxxxx",
            lead: Nullable<PartnerReferralRequestLead>.value(PartnerReferralRequestLead(
                businessType: Nullable<String>.value("business_type"),
                country: Nullable<String>.value("country"),
                industryType: Nullable<IndustryTypeReference>.value(IndustryTypeReference(
                    businessType: BusinessTypeReference(
                        id: "education",
                        name: "Education"
                    ),
                    id: "equity_research",
                    name: "Equity research"
                )),
                migratingFrom: Nullable<String>.value("migrating_from"),
                owner: UserSummary(
                    badges: [
                        UserBadge(
                            type: UserBadgeType.whopTeam
                        )
                    ],
                    id: "user_xxxxxxxxxxxxxx",
                    name: Nullable<String>.value("Dana Whitfield"),
                    profilePicture: UserProfilePicture(
                        url: "https://ui-avatars.com/api/"
                    ),
                    username: "danawhitfield"
                ),
                ownerEmail: Nullable<String>.value("owner_email"),
                ownerPhone: Nullable<String>.value("owner_phone"),
                revenueBand: Nullable<String>.value("revenue_band"),
                setupSteps: [
                    PartnerReferralRequestLeadSetupStep(
                        action: PartnerReferralRequestLeadSetupStepAction.kyc,
                        status: PartnerReferralRequestLeadSetupStepStatus.incomplete
                    )
                ],
                signedUpAt: "signed_up_at",
                website: Nullable<String>.value("website")
            )),
            maxRedemptions: Nullable<Int>.value(1),
            memberId: Nullable<String>.value("member_id"),
            message: Nullable<String>.value("message"),
            name: Nullable<String>.value("Prerit's Link 1"),
            partner: UserSummary(
                badges: [
                    UserBadge(
                        type: UserBadgeType.whopTeam
                    )
                ],
                id: "user_xxxxxxxxxxxxxx",
                name: Nullable<String>.value("Dana Whitfield"),
                profilePicture: UserProfilePicture(
                    url: "https://ui-avatars.com/api/"
                ),
                username: "danawhitfield"
            ),
            referringAccount: Nullable<AccountSummary>.value(AccountSummary(
                id: "biz_xxxxxxxxxxxxxx",
                title: "Shine Time Auto Detailing"
            )),
            requestType: PartnerReferralRequestRequestType.manual,
            rewards: [
                PartnerReferralReward(
                    botQualificationType: Nullable<PartnerReferralRewardBotQualificationType>.value(PartnerReferralRewardBotQualificationType.sales),
                    id: "id",
                    qualificationAmount: Money(
                        amount: "-1234.56",
                        currency: "usd",
                        decimals: 2,
                        displayDecimals: 2
                    ),
                    recipient: Nullable<PartnerReferralRewardRecipient>.value(PartnerReferralRewardRecipient.business),
                    recipientId: Nullable<String>.value("recipient_id"),
                    rewardAmount: Money(
                        amount: "-1234.56",
                        currency: "usd",
                        decimals: 2,
                        displayDecimals: 2
                    )
                )
            ],
            status: Nullable<PartnerReferralRequestStatus>.value(PartnerReferralRequestStatus.notStarted),
            statusReason: Nullable<PartnerReferralRequestStatusReason>.value(PartnerReferralRequestStatusReason.expired),
            updatedAt: "2026-01-01T12:00:00.000Z",
            user: Nullable<UserSummary>.value(UserSummary(
                badges: [
                    UserBadge(
                        type: UserBadgeType.whopTeam
                    )
                ],
                id: "user_xxxxxxxxxxxxxx",
                name: Nullable<String>.value("Dana Whitfield"),
                profilePicture: UserProfilePicture(
                    url: "https://ui-avatars.com/api/"
                ),
                username: "danawhitfield"
            ))
        )
        let response = try await client.partnerReferralRequests.accept(
            id: "id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func accept2() async throws -> Void {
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
                  "authorized_user_id": "authorized_user_id",
                  "code": "code",
                  "created_at": "created_at",
                  "expires_at": "expires_at",
                  "id": "id",
                  "lead": {
                    "business_type": "business_type",
                    "country": "country",
                    "industry_type": {
                      "business_type": {
                        "id": "id",
                        "name": "name"
                      },
                      "id": "id",
                      "name": "name"
                    },
                    "migrating_from": "migrating_from",
                    "owner": {
                      "badges": [
                        {
                          "type": "whop_team"
                        },
                        {
                          "type": "whop_team"
                        }
                      ],
                      "id": "id",
                      "name": "name",
                      "profile_picture": {
                        "url": "url"
                      },
                      "username": "username"
                    },
                    "owner_email": "owner_email",
                    "owner_phone": "owner_phone",
                    "revenue_band": "revenue_band",
                    "setup_steps": [
                      {
                        "action": "kyc",
                        "status": "incomplete"
                      },
                      {
                        "action": "kyc",
                        "status": "incomplete"
                      }
                    ],
                    "signed_up_at": "signed_up_at",
                    "website": "website"
                  },
                  "max_redemptions": 1,
                  "member_id": "member_id",
                  "message": "message",
                  "name": "name",
                  "partner": {
                    "badges": [
                      {
                        "type": "whop_team"
                      },
                      {
                        "type": "whop_team"
                      }
                    ],
                    "id": "id",
                    "name": "name",
                    "profile_picture": {
                      "url": "url"
                    },
                    "username": "username"
                  },
                  "referring_account": {
                    "id": "id",
                    "title": "title"
                  },
                  "request_type": "manual",
                  "rewards": [
                    {
                      "bot_qualification_type": "sales",
                      "id": "id",
                      "qualification_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "recipient": "business",
                      "recipient_id": "recipient_id",
                      "reward_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      }
                    },
                    {
                      "bot_qualification_type": "sales",
                      "id": "id",
                      "qualification_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "recipient": "business",
                      "recipient_id": "recipient_id",
                      "reward_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      }
                    }
                  ],
                  "status": "not_started",
                  "status_reason": "expired",
                  "updated_at": "updated_at",
                  "user": {
                    "badges": [
                      {
                        "type": "whop_team"
                      },
                      {
                        "type": "whop_team"
                      }
                    ],
                    "id": "id",
                    "name": "name",
                    "profile_picture": {
                      "url": "url"
                    },
                    "username": "username"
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
        let expectedResponse = PartnerReferralRequest(
            account: Nullable<StorefrontAccount>.value(StorefrontAccount(
                bannerImageUrl: Nullable<String>.value("banner_image_url"),
                id: "id",
                logoUrl: Nullable<String>.value("logo_url"),
                route: "route",
                title: "title"
            )),
            authorizedUserId: Nullable<String>.value("authorized_user_id"),
            code: Nullable<String>.value("code"),
            createdAt: "created_at",
            expiresAt: Nullable<String>.value("expires_at"),
            id: "id",
            lead: Nullable<PartnerReferralRequestLead>.value(PartnerReferralRequestLead(
                businessType: Nullable<String>.value("business_type"),
                country: Nullable<String>.value("country"),
                industryType: Nullable<IndustryTypeReference>.value(IndustryTypeReference(
                    businessType: BusinessTypeReference(
                        id: "id",
                        name: "name"
                    ),
                    id: "id",
                    name: "name"
                )),
                migratingFrom: Nullable<String>.value("migrating_from"),
                owner: UserSummary(
                    badges: [
                        UserBadge(
                            type: UserBadgeType.whopTeam
                        ),
                        UserBadge(
                            type: UserBadgeType.whopTeam
                        )
                    ],
                    id: "id",
                    name: Nullable<String>.value("name"),
                    profilePicture: UserProfilePicture(
                        url: "url"
                    ),
                    username: "username"
                ),
                ownerEmail: Nullable<String>.value("owner_email"),
                ownerPhone: Nullable<String>.value("owner_phone"),
                revenueBand: Nullable<String>.value("revenue_band"),
                setupSteps: [
                    PartnerReferralRequestLeadSetupStep(
                        action: PartnerReferralRequestLeadSetupStepAction.kyc,
                        status: PartnerReferralRequestLeadSetupStepStatus.incomplete
                    ),
                    PartnerReferralRequestLeadSetupStep(
                        action: PartnerReferralRequestLeadSetupStepAction.kyc,
                        status: PartnerReferralRequestLeadSetupStepStatus.incomplete
                    )
                ],
                signedUpAt: "signed_up_at",
                website: Nullable<String>.value("website")
            )),
            maxRedemptions: Nullable<Int>.value(1),
            memberId: Nullable<String>.value("member_id"),
            message: Nullable<String>.value("message"),
            name: Nullable<String>.value("name"),
            partner: UserSummary(
                badges: [
                    UserBadge(
                        type: UserBadgeType.whopTeam
                    ),
                    UserBadge(
                        type: UserBadgeType.whopTeam
                    )
                ],
                id: "id",
                name: Nullable<String>.value("name"),
                profilePicture: UserProfilePicture(
                    url: "url"
                ),
                username: "username"
            ),
            referringAccount: Nullable<AccountSummary>.value(AccountSummary(
                id: "id",
                title: "title"
            )),
            requestType: PartnerReferralRequestRequestType.manual,
            rewards: [
                PartnerReferralReward(
                    botQualificationType: Nullable<PartnerReferralRewardBotQualificationType>.value(PartnerReferralRewardBotQualificationType.sales),
                    id: "id",
                    qualificationAmount: Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    ),
                    recipient: Nullable<PartnerReferralRewardRecipient>.value(PartnerReferralRewardRecipient.business),
                    recipientId: Nullable<String>.value("recipient_id"),
                    rewardAmount: Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    )
                ),
                PartnerReferralReward(
                    botQualificationType: Nullable<PartnerReferralRewardBotQualificationType>.value(PartnerReferralRewardBotQualificationType.sales),
                    id: "id",
                    qualificationAmount: Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    ),
                    recipient: Nullable<PartnerReferralRewardRecipient>.value(PartnerReferralRewardRecipient.business),
                    recipientId: Nullable<String>.value("recipient_id"),
                    rewardAmount: Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    )
                )
            ],
            status: Nullable<PartnerReferralRequestStatus>.value(PartnerReferralRequestStatus.notStarted),
            statusReason: Nullable<PartnerReferralRequestStatusReason>.value(PartnerReferralRequestStatusReason.expired),
            updatedAt: "updated_at",
            user: Nullable<UserSummary>.value(UserSummary(
                badges: [
                    UserBadge(
                        type: UserBadgeType.whopTeam
                    ),
                    UserBadge(
                        type: UserBadgeType.whopTeam
                    )
                ],
                id: "id",
                name: Nullable<String>.value("name"),
                profilePicture: UserProfilePicture(
                    url: "url"
                ),
                username: "username"
            ))
        )
        let response = try await client.partnerReferralRequests.accept(
            id: "id",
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
                  "authorized_user_id": "authorized_user_id",
                  "code": "named-link",
                  "created_at": "2026-01-01T12:00:00.000Z",
                  "expires_at": "expires_at",
                  "id": "prfr_xxxxxxxxxxxxxx",
                  "lead": {
                    "business_type": "business_type",
                    "country": "country",
                    "industry_type": {
                      "business_type": {
                        "id": "education",
                        "name": "Education"
                      },
                      "id": "equity_research",
                      "name": "Equity research"
                    },
                    "migrating_from": "migrating_from",
                    "owner": {
                      "badges": [
                        {
                          "type": "whop_team"
                        }
                      ],
                      "id": "user_xxxxxxxxxxxxxx",
                      "name": "Dana Whitfield",
                      "profile_picture": {
                        "url": "https://ui-avatars.com/api/"
                      },
                      "username": "danawhitfield"
                    },
                    "owner_email": "owner_email",
                    "owner_phone": "owner_phone",
                    "revenue_band": "revenue_band",
                    "setup_steps": [
                      {
                        "action": "kyc",
                        "status": "incomplete"
                      }
                    ],
                    "signed_up_at": "signed_up_at",
                    "website": "website"
                  },
                  "max_redemptions": 1,
                  "member_id": "member_id",
                  "message": "message",
                  "name": "Prerit's Link 1",
                  "partner": {
                    "badges": [
                      {
                        "type": "whop_team"
                      }
                    ],
                    "id": "user_xxxxxxxxxxxxxx",
                    "name": "Dana Whitfield",
                    "profile_picture": {
                      "url": "https://ui-avatars.com/api/"
                    },
                    "username": "danawhitfield"
                  },
                  "referring_account": {
                    "id": "biz_xxxxxxxxxxxxxx",
                    "title": "Shine Time Auto Detailing"
                  },
                  "request_type": "manual",
                  "rewards": [
                    {
                      "bot_qualification_type": "sales",
                      "id": "id",
                      "qualification_amount": {
                        "amount": "-1234.56",
                        "currency": "usd",
                        "decimals": 2,
                        "display_decimals": 2
                      },
                      "recipient": "business",
                      "recipient_id": "recipient_id",
                      "reward_amount": {
                        "amount": "-1234.56",
                        "currency": "usd",
                        "decimals": 2,
                        "display_decimals": 2
                      }
                    }
                  ],
                  "status": "not_started",
                  "status_reason": "expired",
                  "updated_at": "2026-01-01T12:00:00.000Z",
                  "user": {
                    "badges": [
                      {
                        "type": "whop_team"
                      }
                    ],
                    "id": "user_xxxxxxxxxxxxxx",
                    "name": "Dana Whitfield",
                    "profile_picture": {
                      "url": "https://ui-avatars.com/api/"
                    },
                    "username": "danawhitfield"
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
        let expectedResponse = PartnerReferralRequest(
            account: Nullable<StorefrontAccount>.value(StorefrontAccount(
                bannerImageUrl: Nullable<String>.value("banner_image_url"),
                id: "biz_xxxxxxxxxxxxxx",
                logoUrl: Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"),
                route: "shine-time-auto-detailing",
                title: "Shine Time Auto Detailing"
            )),
            authorizedUserId: Nullable<String>.value("authorized_user_id"),
            code: Nullable<String>.value("named-link"),
            createdAt: "2026-01-01T12:00:00.000Z",
            expiresAt: Nullable<String>.value("expires_at"),
            id: "prfr_xxxxxxxxxxxxxx",
            lead: Nullable<PartnerReferralRequestLead>.value(PartnerReferralRequestLead(
                businessType: Nullable<String>.value("business_type"),
                country: Nullable<String>.value("country"),
                industryType: Nullable<IndustryTypeReference>.value(IndustryTypeReference(
                    businessType: BusinessTypeReference(
                        id: "education",
                        name: "Education"
                    ),
                    id: "equity_research",
                    name: "Equity research"
                )),
                migratingFrom: Nullable<String>.value("migrating_from"),
                owner: UserSummary(
                    badges: [
                        UserBadge(
                            type: UserBadgeType.whopTeam
                        )
                    ],
                    id: "user_xxxxxxxxxxxxxx",
                    name: Nullable<String>.value("Dana Whitfield"),
                    profilePicture: UserProfilePicture(
                        url: "https://ui-avatars.com/api/"
                    ),
                    username: "danawhitfield"
                ),
                ownerEmail: Nullable<String>.value("owner_email"),
                ownerPhone: Nullable<String>.value("owner_phone"),
                revenueBand: Nullable<String>.value("revenue_band"),
                setupSteps: [
                    PartnerReferralRequestLeadSetupStep(
                        action: PartnerReferralRequestLeadSetupStepAction.kyc,
                        status: PartnerReferralRequestLeadSetupStepStatus.incomplete
                    )
                ],
                signedUpAt: "signed_up_at",
                website: Nullable<String>.value("website")
            )),
            maxRedemptions: Nullable<Int>.value(1),
            memberId: Nullable<String>.value("member_id"),
            message: Nullable<String>.value("message"),
            name: Nullable<String>.value("Prerit's Link 1"),
            partner: UserSummary(
                badges: [
                    UserBadge(
                        type: UserBadgeType.whopTeam
                    )
                ],
                id: "user_xxxxxxxxxxxxxx",
                name: Nullable<String>.value("Dana Whitfield"),
                profilePicture: UserProfilePicture(
                    url: "https://ui-avatars.com/api/"
                ),
                username: "danawhitfield"
            ),
            referringAccount: Nullable<AccountSummary>.value(AccountSummary(
                id: "biz_xxxxxxxxxxxxxx",
                title: "Shine Time Auto Detailing"
            )),
            requestType: PartnerReferralRequestRequestType.manual,
            rewards: [
                PartnerReferralReward(
                    botQualificationType: Nullable<PartnerReferralRewardBotQualificationType>.value(PartnerReferralRewardBotQualificationType.sales),
                    id: "id",
                    qualificationAmount: Money(
                        amount: "-1234.56",
                        currency: "usd",
                        decimals: 2,
                        displayDecimals: 2
                    ),
                    recipient: Nullable<PartnerReferralRewardRecipient>.value(PartnerReferralRewardRecipient.business),
                    recipientId: Nullable<String>.value("recipient_id"),
                    rewardAmount: Money(
                        amount: "-1234.56",
                        currency: "usd",
                        decimals: 2,
                        displayDecimals: 2
                    )
                )
            ],
            status: Nullable<PartnerReferralRequestStatus>.value(PartnerReferralRequestStatus.notStarted),
            statusReason: Nullable<PartnerReferralRequestStatusReason>.value(PartnerReferralRequestStatusReason.expired),
            updatedAt: "2026-01-01T12:00:00.000Z",
            user: Nullable<UserSummary>.value(UserSummary(
                badges: [
                    UserBadge(
                        type: UserBadgeType.whopTeam
                    )
                ],
                id: "user_xxxxxxxxxxxxxx",
                name: Nullable<String>.value("Dana Whitfield"),
                profilePicture: UserProfilePicture(
                    url: "https://ui-avatars.com/api/"
                ),
                username: "danawhitfield"
            ))
        )
        let response = try await client.partnerReferralRequests.cancel(
            id: "id",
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
                  "authorized_user_id": "authorized_user_id",
                  "code": "code",
                  "created_at": "created_at",
                  "expires_at": "expires_at",
                  "id": "id",
                  "lead": {
                    "business_type": "business_type",
                    "country": "country",
                    "industry_type": {
                      "business_type": {
                        "id": "id",
                        "name": "name"
                      },
                      "id": "id",
                      "name": "name"
                    },
                    "migrating_from": "migrating_from",
                    "owner": {
                      "badges": [
                        {
                          "type": "whop_team"
                        },
                        {
                          "type": "whop_team"
                        }
                      ],
                      "id": "id",
                      "name": "name",
                      "profile_picture": {
                        "url": "url"
                      },
                      "username": "username"
                    },
                    "owner_email": "owner_email",
                    "owner_phone": "owner_phone",
                    "revenue_band": "revenue_band",
                    "setup_steps": [
                      {
                        "action": "kyc",
                        "status": "incomplete"
                      },
                      {
                        "action": "kyc",
                        "status": "incomplete"
                      }
                    ],
                    "signed_up_at": "signed_up_at",
                    "website": "website"
                  },
                  "max_redemptions": 1,
                  "member_id": "member_id",
                  "message": "message",
                  "name": "name",
                  "partner": {
                    "badges": [
                      {
                        "type": "whop_team"
                      },
                      {
                        "type": "whop_team"
                      }
                    ],
                    "id": "id",
                    "name": "name",
                    "profile_picture": {
                      "url": "url"
                    },
                    "username": "username"
                  },
                  "referring_account": {
                    "id": "id",
                    "title": "title"
                  },
                  "request_type": "manual",
                  "rewards": [
                    {
                      "bot_qualification_type": "sales",
                      "id": "id",
                      "qualification_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "recipient": "business",
                      "recipient_id": "recipient_id",
                      "reward_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      }
                    },
                    {
                      "bot_qualification_type": "sales",
                      "id": "id",
                      "qualification_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "recipient": "business",
                      "recipient_id": "recipient_id",
                      "reward_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      }
                    }
                  ],
                  "status": "not_started",
                  "status_reason": "expired",
                  "updated_at": "updated_at",
                  "user": {
                    "badges": [
                      {
                        "type": "whop_team"
                      },
                      {
                        "type": "whop_team"
                      }
                    ],
                    "id": "id",
                    "name": "name",
                    "profile_picture": {
                      "url": "url"
                    },
                    "username": "username"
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
        let expectedResponse = PartnerReferralRequest(
            account: Nullable<StorefrontAccount>.value(StorefrontAccount(
                bannerImageUrl: Nullable<String>.value("banner_image_url"),
                id: "id",
                logoUrl: Nullable<String>.value("logo_url"),
                route: "route",
                title: "title"
            )),
            authorizedUserId: Nullable<String>.value("authorized_user_id"),
            code: Nullable<String>.value("code"),
            createdAt: "created_at",
            expiresAt: Nullable<String>.value("expires_at"),
            id: "id",
            lead: Nullable<PartnerReferralRequestLead>.value(PartnerReferralRequestLead(
                businessType: Nullable<String>.value("business_type"),
                country: Nullable<String>.value("country"),
                industryType: Nullable<IndustryTypeReference>.value(IndustryTypeReference(
                    businessType: BusinessTypeReference(
                        id: "id",
                        name: "name"
                    ),
                    id: "id",
                    name: "name"
                )),
                migratingFrom: Nullable<String>.value("migrating_from"),
                owner: UserSummary(
                    badges: [
                        UserBadge(
                            type: UserBadgeType.whopTeam
                        ),
                        UserBadge(
                            type: UserBadgeType.whopTeam
                        )
                    ],
                    id: "id",
                    name: Nullable<String>.value("name"),
                    profilePicture: UserProfilePicture(
                        url: "url"
                    ),
                    username: "username"
                ),
                ownerEmail: Nullable<String>.value("owner_email"),
                ownerPhone: Nullable<String>.value("owner_phone"),
                revenueBand: Nullable<String>.value("revenue_band"),
                setupSteps: [
                    PartnerReferralRequestLeadSetupStep(
                        action: PartnerReferralRequestLeadSetupStepAction.kyc,
                        status: PartnerReferralRequestLeadSetupStepStatus.incomplete
                    ),
                    PartnerReferralRequestLeadSetupStep(
                        action: PartnerReferralRequestLeadSetupStepAction.kyc,
                        status: PartnerReferralRequestLeadSetupStepStatus.incomplete
                    )
                ],
                signedUpAt: "signed_up_at",
                website: Nullable<String>.value("website")
            )),
            maxRedemptions: Nullable<Int>.value(1),
            memberId: Nullable<String>.value("member_id"),
            message: Nullable<String>.value("message"),
            name: Nullable<String>.value("name"),
            partner: UserSummary(
                badges: [
                    UserBadge(
                        type: UserBadgeType.whopTeam
                    ),
                    UserBadge(
                        type: UserBadgeType.whopTeam
                    )
                ],
                id: "id",
                name: Nullable<String>.value("name"),
                profilePicture: UserProfilePicture(
                    url: "url"
                ),
                username: "username"
            ),
            referringAccount: Nullable<AccountSummary>.value(AccountSummary(
                id: "id",
                title: "title"
            )),
            requestType: PartnerReferralRequestRequestType.manual,
            rewards: [
                PartnerReferralReward(
                    botQualificationType: Nullable<PartnerReferralRewardBotQualificationType>.value(PartnerReferralRewardBotQualificationType.sales),
                    id: "id",
                    qualificationAmount: Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    ),
                    recipient: Nullable<PartnerReferralRewardRecipient>.value(PartnerReferralRewardRecipient.business),
                    recipientId: Nullable<String>.value("recipient_id"),
                    rewardAmount: Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    )
                ),
                PartnerReferralReward(
                    botQualificationType: Nullable<PartnerReferralRewardBotQualificationType>.value(PartnerReferralRewardBotQualificationType.sales),
                    id: "id",
                    qualificationAmount: Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    ),
                    recipient: Nullable<PartnerReferralRewardRecipient>.value(PartnerReferralRewardRecipient.business),
                    recipientId: Nullable<String>.value("recipient_id"),
                    rewardAmount: Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    )
                )
            ],
            status: Nullable<PartnerReferralRequestStatus>.value(PartnerReferralRequestStatus.notStarted),
            statusReason: Nullable<PartnerReferralRequestStatusReason>.value(PartnerReferralRequestStatusReason.expired),
            updatedAt: "updated_at",
            user: Nullable<UserSummary>.value(UserSummary(
                badges: [
                    UserBadge(
                        type: UserBadgeType.whopTeam
                    ),
                    UserBadge(
                        type: UserBadgeType.whopTeam
                    )
                ],
                id: "id",
                name: Nullable<String>.value("name"),
                profilePicture: UserProfilePicture(
                    url: "url"
                ),
                username: "username"
            ))
        )
        let response = try await client.partnerReferralRequests.cancel(
            id: "id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func decline1() async throws -> Void {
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
                  "authorized_user_id": "authorized_user_id",
                  "code": "named-link",
                  "created_at": "2026-01-01T12:00:00.000Z",
                  "expires_at": "expires_at",
                  "id": "prfr_xxxxxxxxxxxxxx",
                  "lead": {
                    "business_type": "business_type",
                    "country": "country",
                    "industry_type": {
                      "business_type": {
                        "id": "education",
                        "name": "Education"
                      },
                      "id": "equity_research",
                      "name": "Equity research"
                    },
                    "migrating_from": "migrating_from",
                    "owner": {
                      "badges": [
                        {
                          "type": "whop_team"
                        }
                      ],
                      "id": "user_xxxxxxxxxxxxxx",
                      "name": "Dana Whitfield",
                      "profile_picture": {
                        "url": "https://ui-avatars.com/api/"
                      },
                      "username": "danawhitfield"
                    },
                    "owner_email": "owner_email",
                    "owner_phone": "owner_phone",
                    "revenue_band": "revenue_band",
                    "setup_steps": [
                      {
                        "action": "kyc",
                        "status": "incomplete"
                      }
                    ],
                    "signed_up_at": "signed_up_at",
                    "website": "website"
                  },
                  "max_redemptions": 1,
                  "member_id": "member_id",
                  "message": "message",
                  "name": "Prerit's Link 1",
                  "partner": {
                    "badges": [
                      {
                        "type": "whop_team"
                      }
                    ],
                    "id": "user_xxxxxxxxxxxxxx",
                    "name": "Dana Whitfield",
                    "profile_picture": {
                      "url": "https://ui-avatars.com/api/"
                    },
                    "username": "danawhitfield"
                  },
                  "referring_account": {
                    "id": "biz_xxxxxxxxxxxxxx",
                    "title": "Shine Time Auto Detailing"
                  },
                  "request_type": "manual",
                  "rewards": [
                    {
                      "bot_qualification_type": "sales",
                      "id": "id",
                      "qualification_amount": {
                        "amount": "-1234.56",
                        "currency": "usd",
                        "decimals": 2,
                        "display_decimals": 2
                      },
                      "recipient": "business",
                      "recipient_id": "recipient_id",
                      "reward_amount": {
                        "amount": "-1234.56",
                        "currency": "usd",
                        "decimals": 2,
                        "display_decimals": 2
                      }
                    }
                  ],
                  "status": "not_started",
                  "status_reason": "expired",
                  "updated_at": "2026-01-01T12:00:00.000Z",
                  "user": {
                    "badges": [
                      {
                        "type": "whop_team"
                      }
                    ],
                    "id": "user_xxxxxxxxxxxxxx",
                    "name": "Dana Whitfield",
                    "profile_picture": {
                      "url": "https://ui-avatars.com/api/"
                    },
                    "username": "danawhitfield"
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
        let expectedResponse = PartnerReferralRequest(
            account: Nullable<StorefrontAccount>.value(StorefrontAccount(
                bannerImageUrl: Nullable<String>.value("banner_image_url"),
                id: "biz_xxxxxxxxxxxxxx",
                logoUrl: Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"),
                route: "shine-time-auto-detailing",
                title: "Shine Time Auto Detailing"
            )),
            authorizedUserId: Nullable<String>.value("authorized_user_id"),
            code: Nullable<String>.value("named-link"),
            createdAt: "2026-01-01T12:00:00.000Z",
            expiresAt: Nullable<String>.value("expires_at"),
            id: "prfr_xxxxxxxxxxxxxx",
            lead: Nullable<PartnerReferralRequestLead>.value(PartnerReferralRequestLead(
                businessType: Nullable<String>.value("business_type"),
                country: Nullable<String>.value("country"),
                industryType: Nullable<IndustryTypeReference>.value(IndustryTypeReference(
                    businessType: BusinessTypeReference(
                        id: "education",
                        name: "Education"
                    ),
                    id: "equity_research",
                    name: "Equity research"
                )),
                migratingFrom: Nullable<String>.value("migrating_from"),
                owner: UserSummary(
                    badges: [
                        UserBadge(
                            type: UserBadgeType.whopTeam
                        )
                    ],
                    id: "user_xxxxxxxxxxxxxx",
                    name: Nullable<String>.value("Dana Whitfield"),
                    profilePicture: UserProfilePicture(
                        url: "https://ui-avatars.com/api/"
                    ),
                    username: "danawhitfield"
                ),
                ownerEmail: Nullable<String>.value("owner_email"),
                ownerPhone: Nullable<String>.value("owner_phone"),
                revenueBand: Nullable<String>.value("revenue_band"),
                setupSteps: [
                    PartnerReferralRequestLeadSetupStep(
                        action: PartnerReferralRequestLeadSetupStepAction.kyc,
                        status: PartnerReferralRequestLeadSetupStepStatus.incomplete
                    )
                ],
                signedUpAt: "signed_up_at",
                website: Nullable<String>.value("website")
            )),
            maxRedemptions: Nullable<Int>.value(1),
            memberId: Nullable<String>.value("member_id"),
            message: Nullable<String>.value("message"),
            name: Nullable<String>.value("Prerit's Link 1"),
            partner: UserSummary(
                badges: [
                    UserBadge(
                        type: UserBadgeType.whopTeam
                    )
                ],
                id: "user_xxxxxxxxxxxxxx",
                name: Nullable<String>.value("Dana Whitfield"),
                profilePicture: UserProfilePicture(
                    url: "https://ui-avatars.com/api/"
                ),
                username: "danawhitfield"
            ),
            referringAccount: Nullable<AccountSummary>.value(AccountSummary(
                id: "biz_xxxxxxxxxxxxxx",
                title: "Shine Time Auto Detailing"
            )),
            requestType: PartnerReferralRequestRequestType.manual,
            rewards: [
                PartnerReferralReward(
                    botQualificationType: Nullable<PartnerReferralRewardBotQualificationType>.value(PartnerReferralRewardBotQualificationType.sales),
                    id: "id",
                    qualificationAmount: Money(
                        amount: "-1234.56",
                        currency: "usd",
                        decimals: 2,
                        displayDecimals: 2
                    ),
                    recipient: Nullable<PartnerReferralRewardRecipient>.value(PartnerReferralRewardRecipient.business),
                    recipientId: Nullable<String>.value("recipient_id"),
                    rewardAmount: Money(
                        amount: "-1234.56",
                        currency: "usd",
                        decimals: 2,
                        displayDecimals: 2
                    )
                )
            ],
            status: Nullable<PartnerReferralRequestStatus>.value(PartnerReferralRequestStatus.notStarted),
            statusReason: Nullable<PartnerReferralRequestStatusReason>.value(PartnerReferralRequestStatusReason.expired),
            updatedAt: "2026-01-01T12:00:00.000Z",
            user: Nullable<UserSummary>.value(UserSummary(
                badges: [
                    UserBadge(
                        type: UserBadgeType.whopTeam
                    )
                ],
                id: "user_xxxxxxxxxxxxxx",
                name: Nullable<String>.value("Dana Whitfield"),
                profilePicture: UserProfilePicture(
                    url: "https://ui-avatars.com/api/"
                ),
                username: "danawhitfield"
            ))
        )
        let response = try await client.partnerReferralRequests.decline(
            id: "id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func decline2() async throws -> Void {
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
                  "authorized_user_id": "authorized_user_id",
                  "code": "code",
                  "created_at": "created_at",
                  "expires_at": "expires_at",
                  "id": "id",
                  "lead": {
                    "business_type": "business_type",
                    "country": "country",
                    "industry_type": {
                      "business_type": {
                        "id": "id",
                        "name": "name"
                      },
                      "id": "id",
                      "name": "name"
                    },
                    "migrating_from": "migrating_from",
                    "owner": {
                      "badges": [
                        {
                          "type": "whop_team"
                        },
                        {
                          "type": "whop_team"
                        }
                      ],
                      "id": "id",
                      "name": "name",
                      "profile_picture": {
                        "url": "url"
                      },
                      "username": "username"
                    },
                    "owner_email": "owner_email",
                    "owner_phone": "owner_phone",
                    "revenue_band": "revenue_band",
                    "setup_steps": [
                      {
                        "action": "kyc",
                        "status": "incomplete"
                      },
                      {
                        "action": "kyc",
                        "status": "incomplete"
                      }
                    ],
                    "signed_up_at": "signed_up_at",
                    "website": "website"
                  },
                  "max_redemptions": 1,
                  "member_id": "member_id",
                  "message": "message",
                  "name": "name",
                  "partner": {
                    "badges": [
                      {
                        "type": "whop_team"
                      },
                      {
                        "type": "whop_team"
                      }
                    ],
                    "id": "id",
                    "name": "name",
                    "profile_picture": {
                      "url": "url"
                    },
                    "username": "username"
                  },
                  "referring_account": {
                    "id": "id",
                    "title": "title"
                  },
                  "request_type": "manual",
                  "rewards": [
                    {
                      "bot_qualification_type": "sales",
                      "id": "id",
                      "qualification_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "recipient": "business",
                      "recipient_id": "recipient_id",
                      "reward_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      }
                    },
                    {
                      "bot_qualification_type": "sales",
                      "id": "id",
                      "qualification_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "recipient": "business",
                      "recipient_id": "recipient_id",
                      "reward_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      }
                    }
                  ],
                  "status": "not_started",
                  "status_reason": "expired",
                  "updated_at": "updated_at",
                  "user": {
                    "badges": [
                      {
                        "type": "whop_team"
                      },
                      {
                        "type": "whop_team"
                      }
                    ],
                    "id": "id",
                    "name": "name",
                    "profile_picture": {
                      "url": "url"
                    },
                    "username": "username"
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
        let expectedResponse = PartnerReferralRequest(
            account: Nullable<StorefrontAccount>.value(StorefrontAccount(
                bannerImageUrl: Nullable<String>.value("banner_image_url"),
                id: "id",
                logoUrl: Nullable<String>.value("logo_url"),
                route: "route",
                title: "title"
            )),
            authorizedUserId: Nullable<String>.value("authorized_user_id"),
            code: Nullable<String>.value("code"),
            createdAt: "created_at",
            expiresAt: Nullable<String>.value("expires_at"),
            id: "id",
            lead: Nullable<PartnerReferralRequestLead>.value(PartnerReferralRequestLead(
                businessType: Nullable<String>.value("business_type"),
                country: Nullable<String>.value("country"),
                industryType: Nullable<IndustryTypeReference>.value(IndustryTypeReference(
                    businessType: BusinessTypeReference(
                        id: "id",
                        name: "name"
                    ),
                    id: "id",
                    name: "name"
                )),
                migratingFrom: Nullable<String>.value("migrating_from"),
                owner: UserSummary(
                    badges: [
                        UserBadge(
                            type: UserBadgeType.whopTeam
                        ),
                        UserBadge(
                            type: UserBadgeType.whopTeam
                        )
                    ],
                    id: "id",
                    name: Nullable<String>.value("name"),
                    profilePicture: UserProfilePicture(
                        url: "url"
                    ),
                    username: "username"
                ),
                ownerEmail: Nullable<String>.value("owner_email"),
                ownerPhone: Nullable<String>.value("owner_phone"),
                revenueBand: Nullable<String>.value("revenue_band"),
                setupSteps: [
                    PartnerReferralRequestLeadSetupStep(
                        action: PartnerReferralRequestLeadSetupStepAction.kyc,
                        status: PartnerReferralRequestLeadSetupStepStatus.incomplete
                    ),
                    PartnerReferralRequestLeadSetupStep(
                        action: PartnerReferralRequestLeadSetupStepAction.kyc,
                        status: PartnerReferralRequestLeadSetupStepStatus.incomplete
                    )
                ],
                signedUpAt: "signed_up_at",
                website: Nullable<String>.value("website")
            )),
            maxRedemptions: Nullable<Int>.value(1),
            memberId: Nullable<String>.value("member_id"),
            message: Nullable<String>.value("message"),
            name: Nullable<String>.value("name"),
            partner: UserSummary(
                badges: [
                    UserBadge(
                        type: UserBadgeType.whopTeam
                    ),
                    UserBadge(
                        type: UserBadgeType.whopTeam
                    )
                ],
                id: "id",
                name: Nullable<String>.value("name"),
                profilePicture: UserProfilePicture(
                    url: "url"
                ),
                username: "username"
            ),
            referringAccount: Nullable<AccountSummary>.value(AccountSummary(
                id: "id",
                title: "title"
            )),
            requestType: PartnerReferralRequestRequestType.manual,
            rewards: [
                PartnerReferralReward(
                    botQualificationType: Nullable<PartnerReferralRewardBotQualificationType>.value(PartnerReferralRewardBotQualificationType.sales),
                    id: "id",
                    qualificationAmount: Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    ),
                    recipient: Nullable<PartnerReferralRewardRecipient>.value(PartnerReferralRewardRecipient.business),
                    recipientId: Nullable<String>.value("recipient_id"),
                    rewardAmount: Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    )
                ),
                PartnerReferralReward(
                    botQualificationType: Nullable<PartnerReferralRewardBotQualificationType>.value(PartnerReferralRewardBotQualificationType.sales),
                    id: "id",
                    qualificationAmount: Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    ),
                    recipient: Nullable<PartnerReferralRewardRecipient>.value(PartnerReferralRewardRecipient.business),
                    recipientId: Nullable<String>.value("recipient_id"),
                    rewardAmount: Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    )
                )
            ],
            status: Nullable<PartnerReferralRequestStatus>.value(PartnerReferralRequestStatus.notStarted),
            statusReason: Nullable<PartnerReferralRequestStatusReason>.value(PartnerReferralRequestStatusReason.expired),
            updatedAt: "updated_at",
            user: Nullable<UserSummary>.value(UserSummary(
                badges: [
                    UserBadge(
                        type: UserBadgeType.whopTeam
                    ),
                    UserBadge(
                        type: UserBadgeType.whopTeam
                    )
                ],
                id: "id",
                name: Nullable<String>.value("name"),
                profilePicture: UserProfilePicture(
                    url: "url"
                ),
                username: "username"
            ))
        )
        let response = try await client.partnerReferralRequests.decline(
            id: "id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }
}
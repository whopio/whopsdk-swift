import Foundation
import Testing
import WhopSDK

@Suite("MembersClient Wire Tests") struct MembersClientWireTests {
    @Test func list1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "data": [
                    {
                      "access_level": "no_access",
                      "account_id": "biz_xxxxxxxxxxxxxx",
                      "ban_reason": "spamming",
                      "banned_at": "2026-01-01T12:00:00.000Z",
                      "banned_product_ids": [
                        "banned_product_ids"
                      ],
                      "buyer_account_id": "biz_xxxxxxxxxxxxxx",
                      "created_at": "2026-01-01T12:00:00.000Z",
                      "display_name": "Dana Whitfield",
                      "earnings_usd": {
                        "last_24_hours": "0.00",
                        "last_30_days": "0.00",
                        "last_7_days": "0.00",
                        "lifetime": "0.00"
                      },
                      "email": "marcus@shinetime.example",
                      "external_resources": [
                        {
                          "external_account_id": "external_account_id",
                          "external_id": "external_id",
                          "linked_by_user_id": null,
                          "name": null,
                          "type": "chat"
                        }
                      ],
                      "id": "mber_xxxxxxxxxxxxxx",
                      "joined_at": "2026-01-01T12:00:00.000Z",
                      "last_accessed_at": "2026-01-01T12:00:00.000Z",
                      "last_activity": {
                        "event_name": "payment.completed",
                        "id": "id",
                        "type": "event"
                      },
                      "last_activity_at": "2026-01-01T12:00:00.000Z",
                      "metadata": {
                        "key": "value"
                      },
                      "most_recent_action": "canceling",
                      "most_recent_action_at": "2026-01-01T12:00:00.000Z",
                      "name": "Austin Fleet Care",
                      "phone_number": "+xxxxxxxxxxx",
                      "status": "joined",
                      "token_balance": 70.25,
                      "unsubscribe_status": "unsubscribed",
                      "usd_total_spent": {
                        "amount": "-1234.56",
                        "currency": "usd",
                        "decimals": 2,
                        "display_decimals": 2
                      },
                      "user": {
                        "badges": [
                          {
                            "type": "whop_team"
                          }
                        ],
                        "city": "Austin",
                        "country": "US",
                        "id": "user_xxxxxxxxxxxxxx",
                        "locale": "en",
                        "name": "Dana Whitfield",
                        "profile_picture": {
                          "url": "https://ui-avatars.com/api/"
                        },
                        "state": "TX",
                        "time_zone": "America/Chicago",
                        "username": "danawhitfield"
                      }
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
        let expectedResponse = ListMembersResponse(
            data: [
                Member(
                    accessLevel: MemberAccessLevel.noAccess,
                    accountId: "biz_xxxxxxxxxxxxxx",
                    banReason: Nullable<MemberBanReason>.value(MemberBanReason.spamming),
                    bannedAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
                    bannedProductIds: [
                        "banned_product_ids"
                    ],
                    buyerAccountId: Nullable<String>.value("biz_xxxxxxxxxxxxxx"),
                    createdAt: "2026-01-01T12:00:00.000Z",
                    displayName: "Dana Whitfield",
                    earningsUsd: Nullable<UserEarningsAmount>.value(UserEarningsAmount(
                        last24Hours: "0.00",
                        last30Days: "0.00",
                        last7Days: "0.00",
                        lifetime: "0.00"
                    )),
                    email: Nullable<String>.value("marcus@shinetime.example"),
                    externalResources: Nullable<[MemberExternalResource]>.value([
                        MemberExternalResource(
                            externalAccountId: "external_account_id",
                            externalId: "external_id",
                            linkedByUserId: .null,
                            name: .null,
                            type: MemberExternalResourceType.chat
                        )
                    ]),
                    id: "mber_xxxxxxxxxxxxxx",
                    joinedAt: "2026-01-01T12:00:00.000Z",
                    lastAccessedAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
                    lastActivity: Nullable<MemberLastActivity>.value(MemberLastActivity.event(
                        .init(
                            eventName: MemberLastActivityEventEventName.paymentCompleted,
                            id: "id",
                            additionalProperties: [
                                "type": JSONValue.string("event")
                            ]
                        )
                    )),
                    lastActivityAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
                    metadata: Nullable<[String: JSONValue]>.value([
                        "key": JSONValue.string("value")
                    ]),
                    mostRecentAction: Nullable<MemberMostRecentAction>.value(MemberMostRecentAction.canceling),
                    mostRecentActionAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
                    name: Nullable<String>.value("Austin Fleet Care"),
                    phoneNumber: Nullable<String>.value("+xxxxxxxxxxx"),
                    status: MemberStatus.joined,
                    tokenBalance: 70.25,
                    unsubscribeStatus: Nullable<MemberUnsubscribeStatus>.value(MemberUnsubscribeStatus.unsubscribed),
                    usdTotalSpent: Money(
                        amount: "-1234.56",
                        currency: "usd",
                        decimals: 2,
                        displayDecimals: 2
                    ),
                    user: Nullable<MemberUser>.value(MemberUser(
                        badges: [
                            UserBadge(
                                type: UserBadgeType.whopTeam
                            )
                        ],
                        city: Nullable<String>.value("Austin"),
                        country: Nullable<String>.value("US"),
                        id: "user_xxxxxxxxxxxxxx",
                        locale: Optional(Nullable<String>.value("en")),
                        name: Nullable<String>.value("Dana Whitfield"),
                        profilePicture: UserProfilePicture(
                            url: "https://ui-avatars.com/api/"
                        ),
                        state: Nullable<String>.value("TX"),
                        timeZone: Optional(Nullable<String>.value("America/Chicago")),
                        username: "danawhitfield"
                    ))
                )
            ],
            pageInfo: ListMembersResponsePageInfo(
                endCursor: Nullable<String>.value("end_cursor"),
                hasNextPage: false,
                hasPreviousPage: false,
                startCursor: Nullable<String>.value("WyJjdXJzb3IiLDFd"),
                totalCount: Nullable<Int>.value(1),
                totalCountCapped: true
            )
        )
        let response = try await client.members.list(
            userIds: [
                "user_xxxxxxxxxxxxxx"
            ],
            countries: [
                "CR"
            ],
            states: [
                "TX"
            ],
            cities: [
                "San José"
            ],
            timeZone: "America/Costa_Rica",
            locale: "es",
            usdTotalSpent: 0,
            usdTotalSpentMin: 10.5,
            usdTotalSpentMax: 100,
            productIds: [
                "prod_xxxxxxxxxxxxx"
            ],
            variantIds: [
                "plan_xxxxxxxxxxxxx"
            ],
            promoCodeIds: [
                "promo_xxxxxxxxxxxx"
            ],
            affiliateId: "aff_xxxxxxxxxxxxxx",
            buyerAccountIds: [
                "biz_xxxxxxxxxxxxxx"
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
                      "access_level": "no_access",
                      "account_id": "account_id",
                      "ban_reason": "spamming",
                      "banned_at": "banned_at",
                      "banned_product_ids": [
                        "banned_product_ids",
                        "banned_product_ids"
                      ],
                      "buyer_account_id": "buyer_account_id",
                      "created_at": "created_at",
                      "display_name": "display_name",
                      "earnings_usd": {
                        "last_24_hours": "last_24_hours",
                        "last_30_days": "last_30_days",
                        "last_7_days": "last_7_days",
                        "lifetime": "lifetime"
                      },
                      "email": "email",
                      "external_resources": [
                        {
                          "external_account_id": "external_account_id",
                          "external_id": "external_id",
                          "linked_by_user_id": "linked_by_user_id",
                          "name": "name",
                          "type": "chat"
                        },
                        {
                          "external_account_id": "external_account_id",
                          "external_id": "external_id",
                          "linked_by_user_id": "linked_by_user_id",
                          "name": "name",
                          "type": "chat"
                        }
                      ],
                      "id": "id",
                      "joined_at": "joined_at",
                      "last_accessed_at": "last_accessed_at",
                      "last_activity": {
                        "type": "event",
                        "event_name": "payment.completed",
                        "id": "id"
                      },
                      "last_activity_at": "last_activity_at",
                      "metadata": {
                        "metadata": {
                          "key": "value"
                        }
                      },
                      "most_recent_action": "canceling",
                      "most_recent_action_at": "most_recent_action_at",
                      "name": "name",
                      "phone_number": "phone_number",
                      "status": "joined",
                      "token_balance": 1.1,
                      "unsubscribe_status": "unsubscribed",
                      "usd_total_spent": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "user": {
                        "badges": [
                          {
                            "type": "whop_team"
                          },
                          {
                            "type": "whop_team"
                          }
                        ],
                        "city": "city",
                        "country": "country",
                        "id": "id",
                        "locale": "locale",
                        "name": "name",
                        "profile_picture": {
                          "url": "url"
                        },
                        "state": "state",
                        "time_zone": "time_zone",
                        "username": "username"
                      }
                    },
                    {
                      "access_level": "no_access",
                      "account_id": "account_id",
                      "ban_reason": "spamming",
                      "banned_at": "banned_at",
                      "banned_product_ids": [
                        "banned_product_ids",
                        "banned_product_ids"
                      ],
                      "buyer_account_id": "buyer_account_id",
                      "created_at": "created_at",
                      "display_name": "display_name",
                      "earnings_usd": {
                        "last_24_hours": "last_24_hours",
                        "last_30_days": "last_30_days",
                        "last_7_days": "last_7_days",
                        "lifetime": "lifetime"
                      },
                      "email": "email",
                      "external_resources": [
                        {
                          "external_account_id": "external_account_id",
                          "external_id": "external_id",
                          "linked_by_user_id": "linked_by_user_id",
                          "name": "name",
                          "type": "chat"
                        },
                        {
                          "external_account_id": "external_account_id",
                          "external_id": "external_id",
                          "linked_by_user_id": "linked_by_user_id",
                          "name": "name",
                          "type": "chat"
                        }
                      ],
                      "id": "id",
                      "joined_at": "joined_at",
                      "last_accessed_at": "last_accessed_at",
                      "last_activity": {
                        "type": "event",
                        "event_name": "payment.completed",
                        "id": "id"
                      },
                      "last_activity_at": "last_activity_at",
                      "metadata": {
                        "metadata": {
                          "key": "value"
                        }
                      },
                      "most_recent_action": "canceling",
                      "most_recent_action_at": "most_recent_action_at",
                      "name": "name",
                      "phone_number": "phone_number",
                      "status": "joined",
                      "token_balance": 1.1,
                      "unsubscribe_status": "unsubscribed",
                      "usd_total_spent": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "user": {
                        "badges": [
                          {
                            "type": "whop_team"
                          },
                          {
                            "type": "whop_team"
                          }
                        ],
                        "city": "city",
                        "country": "country",
                        "id": "id",
                        "locale": "locale",
                        "name": "name",
                        "profile_picture": {
                          "url": "url"
                        },
                        "state": "state",
                        "time_zone": "time_zone",
                        "username": "username"
                      }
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
        let expectedResponse = ListMembersResponse(
            data: [
                Member(
                    accessLevel: MemberAccessLevel.noAccess,
                    accountId: "account_id",
                    banReason: Nullable<MemberBanReason>.value(MemberBanReason.spamming),
                    bannedAt: Nullable<String>.value("banned_at"),
                    bannedProductIds: [
                        "banned_product_ids",
                        "banned_product_ids"
                    ],
                    buyerAccountId: Nullable<String>.value("buyer_account_id"),
                    createdAt: "created_at",
                    displayName: "display_name",
                    earningsUsd: Nullable<UserEarningsAmount>.value(UserEarningsAmount(
                        last24Hours: "last_24_hours",
                        last30Days: "last_30_days",
                        last7Days: "last_7_days",
                        lifetime: "lifetime"
                    )),
                    email: Nullable<String>.value("email"),
                    externalResources: Nullable<[MemberExternalResource]>.value([
                        MemberExternalResource(
                            externalAccountId: "external_account_id",
                            externalId: "external_id",
                            linkedByUserId: Nullable<String>.value("linked_by_user_id"),
                            name: Nullable<String>.value("name"),
                            type: MemberExternalResourceType.chat
                        ),
                        MemberExternalResource(
                            externalAccountId: "external_account_id",
                            externalId: "external_id",
                            linkedByUserId: Nullable<String>.value("linked_by_user_id"),
                            name: Nullable<String>.value("name"),
                            type: MemberExternalResourceType.chat
                        )
                    ]),
                    id: "id",
                    joinedAt: "joined_at",
                    lastAccessedAt: Nullable<String>.value("last_accessed_at"),
                    lastActivity: Nullable<MemberLastActivity>.value(MemberLastActivity.event(
                        .init(
                            eventName: MemberLastActivityEventEventName.paymentCompleted,
                            id: "id",
                            additionalProperties: [
                                "type": JSONValue.string("event")
                            ]
                        )
                    )),
                    lastActivityAt: Nullable<String>.value("last_activity_at"),
                    metadata: Nullable<[String: JSONValue]>.value([
                        "metadata": JSONValue.object(
                            [
                                "key": JSONValue.string("value")
                            ]
                        )
                    ]),
                    mostRecentAction: Nullable<MemberMostRecentAction>.value(MemberMostRecentAction.canceling),
                    mostRecentActionAt: Nullable<String>.value("most_recent_action_at"),
                    name: Nullable<String>.value("name"),
                    phoneNumber: Nullable<String>.value("phone_number"),
                    status: MemberStatus.joined,
                    tokenBalance: 1.1,
                    unsubscribeStatus: Nullable<MemberUnsubscribeStatus>.value(MemberUnsubscribeStatus.unsubscribed),
                    usdTotalSpent: Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    ),
                    user: Nullable<MemberUser>.value(MemberUser(
                        badges: [
                            UserBadge(
                                type: UserBadgeType.whopTeam
                            ),
                            UserBadge(
                                type: UserBadgeType.whopTeam
                            )
                        ],
                        city: Nullable<String>.value("city"),
                        country: Nullable<String>.value("country"),
                        id: "id",
                        locale: Optional(Nullable<String>.value("locale")),
                        name: Nullable<String>.value("name"),
                        profilePicture: UserProfilePicture(
                            url: "url"
                        ),
                        state: Nullable<String>.value("state"),
                        timeZone: Optional(Nullable<String>.value("time_zone")),
                        username: "username"
                    ))
                ),
                Member(
                    accessLevel: MemberAccessLevel.noAccess,
                    accountId: "account_id",
                    banReason: Nullable<MemberBanReason>.value(MemberBanReason.spamming),
                    bannedAt: Nullable<String>.value("banned_at"),
                    bannedProductIds: [
                        "banned_product_ids",
                        "banned_product_ids"
                    ],
                    buyerAccountId: Nullable<String>.value("buyer_account_id"),
                    createdAt: "created_at",
                    displayName: "display_name",
                    earningsUsd: Nullable<UserEarningsAmount>.value(UserEarningsAmount(
                        last24Hours: "last_24_hours",
                        last30Days: "last_30_days",
                        last7Days: "last_7_days",
                        lifetime: "lifetime"
                    )),
                    email: Nullable<String>.value("email"),
                    externalResources: Nullable<[MemberExternalResource]>.value([
                        MemberExternalResource(
                            externalAccountId: "external_account_id",
                            externalId: "external_id",
                            linkedByUserId: Nullable<String>.value("linked_by_user_id"),
                            name: Nullable<String>.value("name"),
                            type: MemberExternalResourceType.chat
                        ),
                        MemberExternalResource(
                            externalAccountId: "external_account_id",
                            externalId: "external_id",
                            linkedByUserId: Nullable<String>.value("linked_by_user_id"),
                            name: Nullable<String>.value("name"),
                            type: MemberExternalResourceType.chat
                        )
                    ]),
                    id: "id",
                    joinedAt: "joined_at",
                    lastAccessedAt: Nullable<String>.value("last_accessed_at"),
                    lastActivity: Nullable<MemberLastActivity>.value(MemberLastActivity.event(
                        .init(
                            eventName: MemberLastActivityEventEventName.paymentCompleted,
                            id: "id",
                            additionalProperties: [
                                "type": JSONValue.string("event")
                            ]
                        )
                    )),
                    lastActivityAt: Nullable<String>.value("last_activity_at"),
                    metadata: Nullable<[String: JSONValue]>.value([
                        "metadata": JSONValue.object(
                            [
                                "key": JSONValue.string("value")
                            ]
                        )
                    ]),
                    mostRecentAction: Nullable<MemberMostRecentAction>.value(MemberMostRecentAction.canceling),
                    mostRecentActionAt: Nullable<String>.value("most_recent_action_at"),
                    name: Nullable<String>.value("name"),
                    phoneNumber: Nullable<String>.value("phone_number"),
                    status: MemberStatus.joined,
                    tokenBalance: 1.1,
                    unsubscribeStatus: Nullable<MemberUnsubscribeStatus>.value(MemberUnsubscribeStatus.unsubscribed),
                    usdTotalSpent: Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    ),
                    user: Nullable<MemberUser>.value(MemberUser(
                        badges: [
                            UserBadge(
                                type: UserBadgeType.whopTeam
                            ),
                            UserBadge(
                                type: UserBadgeType.whopTeam
                            )
                        ],
                        city: Nullable<String>.value("city"),
                        country: Nullable<String>.value("country"),
                        id: "id",
                        locale: Optional(Nullable<String>.value("locale")),
                        name: Nullable<String>.value("name"),
                        profilePicture: UserProfilePicture(
                            url: "url"
                        ),
                        state: Nullable<String>.value("state"),
                        timeZone: Optional(Nullable<String>.value("time_zone")),
                        username: "username"
                    ))
                )
            ],
            pageInfo: ListMembersResponsePageInfo(
                endCursor: Nullable<String>.value("end_cursor"),
                hasNextPage: true,
                hasPreviousPage: true,
                startCursor: Nullable<String>.value("start_cursor"),
                totalCount: Nullable<Int>.value(1),
                totalCountCapped: true
            )
        )
        let response = try await client.members.list(requestOptions: RequestOptions(additionalHeaders: stub.headers))
        try #require(response == expectedResponse)
    }

    @Test func create1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "access_level": "no_access",
                  "account_id": "biz_xxxxxxxxxxxxxx",
                  "ban_reason": "spamming",
                  "banned_at": "2026-01-01T12:00:00.000Z",
                  "banned_product_ids": [
                    "banned_product_ids"
                  ],
                  "buyer_account_id": "biz_xxxxxxxxxxxxxx",
                  "created_at": "2026-01-01T12:00:00.000Z",
                  "display_name": "Dana Whitfield",
                  "earnings_usd": {
                    "last_24_hours": "0.00",
                    "last_30_days": "0.00",
                    "last_7_days": "0.00",
                    "lifetime": "0.00"
                  },
                  "email": "marcus@shinetime.example",
                  "external_resources": [
                    {
                      "external_account_id": "external_account_id",
                      "external_id": "external_id",
                      "linked_by_user_id": "linked_by_user_id",
                      "name": "name",
                      "type": "chat"
                    }
                  ],
                  "id": "mber_xxxxxxxxxxxxxx",
                  "joined_at": "2026-01-01T12:00:00.000Z",
                  "last_accessed_at": "2026-01-01T12:00:00.000Z",
                  "last_activity": {
                    "event_name": "payment.completed",
                    "id": "id",
                    "type": "event"
                  },
                  "last_activity_at": "2026-01-01T12:00:00.000Z",
                  "metadata": {
                    "key": "value"
                  },
                  "most_recent_action": "canceling",
                  "most_recent_action_at": "2026-01-01T12:00:00.000Z",
                  "name": "Austin Fleet Care",
                  "phone_number": "+xxxxxxxxxxx",
                  "status": "joined",
                  "token_balance": 70.25,
                  "unsubscribe_status": "unsubscribed",
                  "usd_total_spent": {
                    "amount": "-1234.56",
                    "currency": "usd",
                    "decimals": 2,
                    "display_decimals": 2
                  },
                  "user": {
                    "badges": [
                      {
                        "type": "whop_team"
                      }
                    ],
                    "city": "Austin",
                    "country": "US",
                    "id": "user_xxxxxxxxxxxxxx",
                    "locale": "en",
                    "name": "Dana Whitfield",
                    "profile_picture": {
                      "url": "https://ui-avatars.com/api/"
                    },
                    "state": "TX",
                    "time_zone": "America/Chicago",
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
        let expectedResponse = Member(
            accessLevel: MemberAccessLevel.noAccess,
            accountId: "biz_xxxxxxxxxxxxxx",
            banReason: Nullable<MemberBanReason>.value(MemberBanReason.spamming),
            bannedAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            bannedProductIds: [
                "banned_product_ids"
            ],
            buyerAccountId: Nullable<String>.value("biz_xxxxxxxxxxxxxx"),
            createdAt: "2026-01-01T12:00:00.000Z",
            displayName: "Dana Whitfield",
            earningsUsd: Nullable<UserEarningsAmount>.value(UserEarningsAmount(
                last24Hours: "0.00",
                last30Days: "0.00",
                last7Days: "0.00",
                lifetime: "0.00"
            )),
            email: Nullable<String>.value("marcus@shinetime.example"),
            externalResources: Nullable<[MemberExternalResource]>.value([
                MemberExternalResource(
                    externalAccountId: "external_account_id",
                    externalId: "external_id",
                    linkedByUserId: Nullable<String>.value("linked_by_user_id"),
                    name: Nullable<String>.value("name"),
                    type: MemberExternalResourceType.chat
                )
            ]),
            id: "mber_xxxxxxxxxxxxxx",
            joinedAt: "2026-01-01T12:00:00.000Z",
            lastAccessedAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            lastActivity: Nullable<MemberLastActivity>.value(MemberLastActivity.event(
                .init(
                    eventName: MemberLastActivityEventEventName.paymentCompleted,
                    id: "id",
                    additionalProperties: [
                        "type": JSONValue.string("event")
                    ]
                )
            )),
            lastActivityAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            metadata: Nullable<[String: JSONValue]>.value([
                "key": JSONValue.string("value")
            ]),
            mostRecentAction: Nullable<MemberMostRecentAction>.value(MemberMostRecentAction.canceling),
            mostRecentActionAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            name: Nullable<String>.value("Austin Fleet Care"),
            phoneNumber: Nullable<String>.value("+xxxxxxxxxxx"),
            status: MemberStatus.joined,
            tokenBalance: 70.25,
            unsubscribeStatus: Nullable<MemberUnsubscribeStatus>.value(MemberUnsubscribeStatus.unsubscribed),
            usdTotalSpent: Money(
                amount: "-1234.56",
                currency: "usd",
                decimals: 2,
                displayDecimals: 2
            ),
            user: Nullable<MemberUser>.value(MemberUser(
                badges: [
                    UserBadge(
                        type: UserBadgeType.whopTeam
                    )
                ],
                city: Nullable<String>.value("Austin"),
                country: Nullable<String>.value("US"),
                id: "user_xxxxxxxxxxxxxx",
                locale: Optional(Nullable<String>.value("en")),
                name: Nullable<String>.value("Dana Whitfield"),
                profilePicture: UserProfilePicture(
                    url: "https://ui-avatars.com/api/"
                ),
                state: Nullable<String>.value("TX"),
                timeZone: Optional(Nullable<String>.value("America/Chicago")),
                username: "danawhitfield"
            ))
        )
        let response = try await client.members.create(
            request: .init(email: "dana@shinetime.example"),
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
                  "access_level": "no_access",
                  "account_id": "account_id",
                  "ban_reason": "spamming",
                  "banned_at": "banned_at",
                  "banned_product_ids": [
                    "banned_product_ids",
                    "banned_product_ids"
                  ],
                  "buyer_account_id": "buyer_account_id",
                  "created_at": "created_at",
                  "display_name": "display_name",
                  "earnings_usd": {
                    "last_24_hours": "last_24_hours",
                    "last_30_days": "last_30_days",
                    "last_7_days": "last_7_days",
                    "lifetime": "lifetime"
                  },
                  "email": "email",
                  "external_resources": [
                    {
                      "external_account_id": "external_account_id",
                      "external_id": "external_id",
                      "linked_by_user_id": "linked_by_user_id",
                      "name": "name",
                      "type": "chat"
                    },
                    {
                      "external_account_id": "external_account_id",
                      "external_id": "external_id",
                      "linked_by_user_id": "linked_by_user_id",
                      "name": "name",
                      "type": "chat"
                    }
                  ],
                  "id": "id",
                  "joined_at": "joined_at",
                  "last_accessed_at": "last_accessed_at",
                  "last_activity": {
                    "type": "event",
                    "event_name": "payment.completed",
                    "id": "id"
                  },
                  "last_activity_at": "last_activity_at",
                  "metadata": {
                    "metadata": {
                      "key": "value"
                    }
                  },
                  "most_recent_action": "canceling",
                  "most_recent_action_at": "most_recent_action_at",
                  "name": "name",
                  "phone_number": "phone_number",
                  "status": "joined",
                  "token_balance": 1.1,
                  "unsubscribe_status": "unsubscribed",
                  "usd_total_spent": {
                    "amount": "amount",
                    "currency": "currency",
                    "decimals": 1,
                    "display_decimals": 1
                  },
                  "user": {
                    "badges": [
                      {
                        "type": "whop_team"
                      },
                      {
                        "type": "whop_team"
                      }
                    ],
                    "city": "city",
                    "country": "country",
                    "id": "id",
                    "locale": "locale",
                    "name": "name",
                    "profile_picture": {
                      "url": "url"
                    },
                    "state": "state",
                    "time_zone": "time_zone",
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
        let expectedResponse = Member(
            accessLevel: MemberAccessLevel.noAccess,
            accountId: "account_id",
            banReason: Nullable<MemberBanReason>.value(MemberBanReason.spamming),
            bannedAt: Nullable<String>.value("banned_at"),
            bannedProductIds: [
                "banned_product_ids",
                "banned_product_ids"
            ],
            buyerAccountId: Nullable<String>.value("buyer_account_id"),
            createdAt: "created_at",
            displayName: "display_name",
            earningsUsd: Nullable<UserEarningsAmount>.value(UserEarningsAmount(
                last24Hours: "last_24_hours",
                last30Days: "last_30_days",
                last7Days: "last_7_days",
                lifetime: "lifetime"
            )),
            email: Nullable<String>.value("email"),
            externalResources: Nullable<[MemberExternalResource]>.value([
                MemberExternalResource(
                    externalAccountId: "external_account_id",
                    externalId: "external_id",
                    linkedByUserId: Nullable<String>.value("linked_by_user_id"),
                    name: Nullable<String>.value("name"),
                    type: MemberExternalResourceType.chat
                ),
                MemberExternalResource(
                    externalAccountId: "external_account_id",
                    externalId: "external_id",
                    linkedByUserId: Nullable<String>.value("linked_by_user_id"),
                    name: Nullable<String>.value("name"),
                    type: MemberExternalResourceType.chat
                )
            ]),
            id: "id",
            joinedAt: "joined_at",
            lastAccessedAt: Nullable<String>.value("last_accessed_at"),
            lastActivity: Nullable<MemberLastActivity>.value(MemberLastActivity.event(
                .init(
                    eventName: MemberLastActivityEventEventName.paymentCompleted,
                    id: "id",
                    additionalProperties: [
                        "type": JSONValue.string("event")
                    ]
                )
            )),
            lastActivityAt: Nullable<String>.value("last_activity_at"),
            metadata: Nullable<[String: JSONValue]>.value([
                "metadata": JSONValue.object(
                    [
                        "key": JSONValue.string("value")
                    ]
                )
            ]),
            mostRecentAction: Nullable<MemberMostRecentAction>.value(MemberMostRecentAction.canceling),
            mostRecentActionAt: Nullable<String>.value("most_recent_action_at"),
            name: Nullable<String>.value("name"),
            phoneNumber: Nullable<String>.value("phone_number"),
            status: MemberStatus.joined,
            tokenBalance: 1.1,
            unsubscribeStatus: Nullable<MemberUnsubscribeStatus>.value(MemberUnsubscribeStatus.unsubscribed),
            usdTotalSpent: Money(
                amount: "amount",
                currency: "currency",
                decimals: 1,
                displayDecimals: 1
            ),
            user: Nullable<MemberUser>.value(MemberUser(
                badges: [
                    UserBadge(
                        type: UserBadgeType.whopTeam
                    ),
                    UserBadge(
                        type: UserBadgeType.whopTeam
                    )
                ],
                city: Nullable<String>.value("city"),
                country: Nullable<String>.value("country"),
                id: "id",
                locale: Optional(Nullable<String>.value("locale")),
                name: Nullable<String>.value("name"),
                profilePicture: UserProfilePicture(
                    url: "url"
                ),
                state: Nullable<String>.value("state"),
                timeZone: Optional(Nullable<String>.value("time_zone")),
                username: "username"
            ))
        )
        let response = try await client.members.create(
            request: .init(email: "email"),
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
                  "access_level": "no_access",
                  "account_id": "biz_xxxxxxxxxxxxxx",
                  "ban_reason": "spamming",
                  "banned_at": "2026-01-01T12:00:00.000Z",
                  "banned_product_ids": [
                    "banned_product_ids"
                  ],
                  "buyer_account_id": "biz_xxxxxxxxxxxxxx",
                  "created_at": "2026-01-01T12:00:00.000Z",
                  "display_name": "Dana Whitfield",
                  "earnings_usd": {
                    "last_24_hours": "0.00",
                    "last_30_days": "0.00",
                    "last_7_days": "0.00",
                    "lifetime": "0.00"
                  },
                  "email": "marcus@shinetime.example",
                  "external_resources": [
                    {
                      "external_account_id": "external_account_id",
                      "external_id": "external_id",
                      "linked_by_user_id": "linked_by_user_id",
                      "name": "name",
                      "type": "chat"
                    }
                  ],
                  "id": "mber_xxxxxxxxxxxxxx",
                  "joined_at": "2026-01-01T12:00:00.000Z",
                  "last_accessed_at": "2026-01-01T12:00:00.000Z",
                  "last_activity": {
                    "event_name": "payment.completed",
                    "id": "id",
                    "type": "event"
                  },
                  "last_activity_at": "2026-01-01T12:00:00.000Z",
                  "metadata": {
                    "key": "value"
                  },
                  "most_recent_action": "canceling",
                  "most_recent_action_at": "2026-01-01T12:00:00.000Z",
                  "name": "Austin Fleet Care",
                  "phone_number": "+xxxxxxxxxxx",
                  "status": "joined",
                  "token_balance": 70.25,
                  "unsubscribe_status": "unsubscribed",
                  "usd_total_spent": {
                    "amount": "-1234.56",
                    "currency": "usd",
                    "decimals": 2,
                    "display_decimals": 2
                  },
                  "user": {
                    "badges": [
                      {
                        "type": "whop_team"
                      }
                    ],
                    "city": "Austin",
                    "country": "US",
                    "id": "user_xxxxxxxxxxxxxx",
                    "locale": "en",
                    "name": "Dana Whitfield",
                    "profile_picture": {
                      "url": "https://ui-avatars.com/api/"
                    },
                    "state": "TX",
                    "time_zone": "America/Chicago",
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
        let expectedResponse = Member(
            accessLevel: MemberAccessLevel.noAccess,
            accountId: "biz_xxxxxxxxxxxxxx",
            banReason: Nullable<MemberBanReason>.value(MemberBanReason.spamming),
            bannedAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            bannedProductIds: [
                "banned_product_ids"
            ],
            buyerAccountId: Nullable<String>.value("biz_xxxxxxxxxxxxxx"),
            createdAt: "2026-01-01T12:00:00.000Z",
            displayName: "Dana Whitfield",
            earningsUsd: Nullable<UserEarningsAmount>.value(UserEarningsAmount(
                last24Hours: "0.00",
                last30Days: "0.00",
                last7Days: "0.00",
                lifetime: "0.00"
            )),
            email: Nullable<String>.value("marcus@shinetime.example"),
            externalResources: Nullable<[MemberExternalResource]>.value([
                MemberExternalResource(
                    externalAccountId: "external_account_id",
                    externalId: "external_id",
                    linkedByUserId: Nullable<String>.value("linked_by_user_id"),
                    name: Nullable<String>.value("name"),
                    type: MemberExternalResourceType.chat
                )
            ]),
            id: "mber_xxxxxxxxxxxxxx",
            joinedAt: "2026-01-01T12:00:00.000Z",
            lastAccessedAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            lastActivity: Nullable<MemberLastActivity>.value(MemberLastActivity.event(
                .init(
                    eventName: MemberLastActivityEventEventName.paymentCompleted,
                    id: "id",
                    additionalProperties: [
                        "type": JSONValue.string("event")
                    ]
                )
            )),
            lastActivityAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            metadata: Nullable<[String: JSONValue]>.value([
                "key": JSONValue.string("value")
            ]),
            mostRecentAction: Nullable<MemberMostRecentAction>.value(MemberMostRecentAction.canceling),
            mostRecentActionAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            name: Nullable<String>.value("Austin Fleet Care"),
            phoneNumber: Nullable<String>.value("+xxxxxxxxxxx"),
            status: MemberStatus.joined,
            tokenBalance: 70.25,
            unsubscribeStatus: Nullable<MemberUnsubscribeStatus>.value(MemberUnsubscribeStatus.unsubscribed),
            usdTotalSpent: Money(
                amount: "-1234.56",
                currency: "usd",
                decimals: 2,
                displayDecimals: 2
            ),
            user: Nullable<MemberUser>.value(MemberUser(
                badges: [
                    UserBadge(
                        type: UserBadgeType.whopTeam
                    )
                ],
                city: Nullable<String>.value("Austin"),
                country: Nullable<String>.value("US"),
                id: "user_xxxxxxxxxxxxxx",
                locale: Optional(Nullable<String>.value("en")),
                name: Nullable<String>.value("Dana Whitfield"),
                profilePicture: UserProfilePicture(
                    url: "https://ui-avatars.com/api/"
                ),
                state: Nullable<String>.value("TX"),
                timeZone: Optional(Nullable<String>.value("America/Chicago")),
                username: "danawhitfield"
            ))
        )
        let response = try await client.members.retrieve(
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
                  "access_level": "no_access",
                  "account_id": "account_id",
                  "ban_reason": "spamming",
                  "banned_at": "banned_at",
                  "banned_product_ids": [
                    "banned_product_ids",
                    "banned_product_ids"
                  ],
                  "buyer_account_id": "buyer_account_id",
                  "created_at": "created_at",
                  "display_name": "display_name",
                  "earnings_usd": {
                    "last_24_hours": "last_24_hours",
                    "last_30_days": "last_30_days",
                    "last_7_days": "last_7_days",
                    "lifetime": "lifetime"
                  },
                  "email": "email",
                  "external_resources": [
                    {
                      "external_account_id": "external_account_id",
                      "external_id": "external_id",
                      "linked_by_user_id": "linked_by_user_id",
                      "name": "name",
                      "type": "chat"
                    },
                    {
                      "external_account_id": "external_account_id",
                      "external_id": "external_id",
                      "linked_by_user_id": "linked_by_user_id",
                      "name": "name",
                      "type": "chat"
                    }
                  ],
                  "id": "id",
                  "joined_at": "joined_at",
                  "last_accessed_at": "last_accessed_at",
                  "last_activity": {
                    "type": "event",
                    "event_name": "payment.completed",
                    "id": "id"
                  },
                  "last_activity_at": "last_activity_at",
                  "metadata": {
                    "metadata": {
                      "key": "value"
                    }
                  },
                  "most_recent_action": "canceling",
                  "most_recent_action_at": "most_recent_action_at",
                  "name": "name",
                  "phone_number": "phone_number",
                  "status": "joined",
                  "token_balance": 1.1,
                  "unsubscribe_status": "unsubscribed",
                  "usd_total_spent": {
                    "amount": "amount",
                    "currency": "currency",
                    "decimals": 1,
                    "display_decimals": 1
                  },
                  "user": {
                    "badges": [
                      {
                        "type": "whop_team"
                      },
                      {
                        "type": "whop_team"
                      }
                    ],
                    "city": "city",
                    "country": "country",
                    "id": "id",
                    "locale": "locale",
                    "name": "name",
                    "profile_picture": {
                      "url": "url"
                    },
                    "state": "state",
                    "time_zone": "time_zone",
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
        let expectedResponse = Member(
            accessLevel: MemberAccessLevel.noAccess,
            accountId: "account_id",
            banReason: Nullable<MemberBanReason>.value(MemberBanReason.spamming),
            bannedAt: Nullable<String>.value("banned_at"),
            bannedProductIds: [
                "banned_product_ids",
                "banned_product_ids"
            ],
            buyerAccountId: Nullable<String>.value("buyer_account_id"),
            createdAt: "created_at",
            displayName: "display_name",
            earningsUsd: Nullable<UserEarningsAmount>.value(UserEarningsAmount(
                last24Hours: "last_24_hours",
                last30Days: "last_30_days",
                last7Days: "last_7_days",
                lifetime: "lifetime"
            )),
            email: Nullable<String>.value("email"),
            externalResources: Nullable<[MemberExternalResource]>.value([
                MemberExternalResource(
                    externalAccountId: "external_account_id",
                    externalId: "external_id",
                    linkedByUserId: Nullable<String>.value("linked_by_user_id"),
                    name: Nullable<String>.value("name"),
                    type: MemberExternalResourceType.chat
                ),
                MemberExternalResource(
                    externalAccountId: "external_account_id",
                    externalId: "external_id",
                    linkedByUserId: Nullable<String>.value("linked_by_user_id"),
                    name: Nullable<String>.value("name"),
                    type: MemberExternalResourceType.chat
                )
            ]),
            id: "id",
            joinedAt: "joined_at",
            lastAccessedAt: Nullable<String>.value("last_accessed_at"),
            lastActivity: Nullable<MemberLastActivity>.value(MemberLastActivity.event(
                .init(
                    eventName: MemberLastActivityEventEventName.paymentCompleted,
                    id: "id",
                    additionalProperties: [
                        "type": JSONValue.string("event")
                    ]
                )
            )),
            lastActivityAt: Nullable<String>.value("last_activity_at"),
            metadata: Nullable<[String: JSONValue]>.value([
                "metadata": JSONValue.object(
                    [
                        "key": JSONValue.string("value")
                    ]
                )
            ]),
            mostRecentAction: Nullable<MemberMostRecentAction>.value(MemberMostRecentAction.canceling),
            mostRecentActionAt: Nullable<String>.value("most_recent_action_at"),
            name: Nullable<String>.value("name"),
            phoneNumber: Nullable<String>.value("phone_number"),
            status: MemberStatus.joined,
            tokenBalance: 1.1,
            unsubscribeStatus: Nullable<MemberUnsubscribeStatus>.value(MemberUnsubscribeStatus.unsubscribed),
            usdTotalSpent: Money(
                amount: "amount",
                currency: "currency",
                decimals: 1,
                displayDecimals: 1
            ),
            user: Nullable<MemberUser>.value(MemberUser(
                badges: [
                    UserBadge(
                        type: UserBadgeType.whopTeam
                    ),
                    UserBadge(
                        type: UserBadgeType.whopTeam
                    )
                ],
                city: Nullable<String>.value("city"),
                country: Nullable<String>.value("country"),
                id: "id",
                locale: Optional(Nullable<String>.value("locale")),
                name: Nullable<String>.value("name"),
                profilePicture: UserProfilePicture(
                    url: "url"
                ),
                state: Nullable<String>.value("state"),
                timeZone: Optional(Nullable<String>.value("time_zone")),
                username: "username"
            ))
        )
        let response = try await client.members.retrieve(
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
                  "access_level": "no_access",
                  "account_id": "biz_xxxxxxxxxxxxxx",
                  "ban_reason": "spamming",
                  "banned_at": "2026-01-01T12:00:00.000Z",
                  "banned_product_ids": [
                    "banned_product_ids"
                  ],
                  "buyer_account_id": "biz_xxxxxxxxxxxxxx",
                  "created_at": "2026-01-01T12:00:00.000Z",
                  "display_name": "Dana Whitfield",
                  "earnings_usd": {
                    "last_24_hours": "0.00",
                    "last_30_days": "0.00",
                    "last_7_days": "0.00",
                    "lifetime": "0.00"
                  },
                  "email": "marcus@shinetime.example",
                  "external_resources": [
                    {
                      "external_account_id": "external_account_id",
                      "external_id": "external_id",
                      "linked_by_user_id": "linked_by_user_id",
                      "name": "name",
                      "type": "chat"
                    }
                  ],
                  "id": "mber_xxxxxxxxxxxxxx",
                  "joined_at": "2026-01-01T12:00:00.000Z",
                  "last_accessed_at": "2026-01-01T12:00:00.000Z",
                  "last_activity": {
                    "event_name": "payment.completed",
                    "id": "id",
                    "type": "event"
                  },
                  "last_activity_at": "2026-01-01T12:00:00.000Z",
                  "metadata": {
                    "key": "value"
                  },
                  "most_recent_action": "canceling",
                  "most_recent_action_at": "2026-01-01T12:00:00.000Z",
                  "name": "Austin Fleet Care",
                  "phone_number": "+xxxxxxxxxxx",
                  "status": "joined",
                  "token_balance": 70.25,
                  "unsubscribe_status": "unsubscribed",
                  "usd_total_spent": {
                    "amount": "-1234.56",
                    "currency": "usd",
                    "decimals": 2,
                    "display_decimals": 2
                  },
                  "user": {
                    "badges": [
                      {
                        "type": "whop_team"
                      }
                    ],
                    "city": "Austin",
                    "country": "US",
                    "id": "user_xxxxxxxxxxxxxx",
                    "locale": "en",
                    "name": "Dana Whitfield",
                    "profile_picture": {
                      "url": "https://ui-avatars.com/api/"
                    },
                    "state": "TX",
                    "time_zone": "America/Chicago",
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
        let expectedResponse = Member(
            accessLevel: MemberAccessLevel.noAccess,
            accountId: "biz_xxxxxxxxxxxxxx",
            banReason: Nullable<MemberBanReason>.value(MemberBanReason.spamming),
            bannedAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            bannedProductIds: [
                "banned_product_ids"
            ],
            buyerAccountId: Nullable<String>.value("biz_xxxxxxxxxxxxxx"),
            createdAt: "2026-01-01T12:00:00.000Z",
            displayName: "Dana Whitfield",
            earningsUsd: Nullable<UserEarningsAmount>.value(UserEarningsAmount(
                last24Hours: "0.00",
                last30Days: "0.00",
                last7Days: "0.00",
                lifetime: "0.00"
            )),
            email: Nullable<String>.value("marcus@shinetime.example"),
            externalResources: Nullable<[MemberExternalResource]>.value([
                MemberExternalResource(
                    externalAccountId: "external_account_id",
                    externalId: "external_id",
                    linkedByUserId: Nullable<String>.value("linked_by_user_id"),
                    name: Nullable<String>.value("name"),
                    type: MemberExternalResourceType.chat
                )
            ]),
            id: "mber_xxxxxxxxxxxxxx",
            joinedAt: "2026-01-01T12:00:00.000Z",
            lastAccessedAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            lastActivity: Nullable<MemberLastActivity>.value(MemberLastActivity.event(
                .init(
                    eventName: MemberLastActivityEventEventName.paymentCompleted,
                    id: "id",
                    additionalProperties: [
                        "type": JSONValue.string("event")
                    ]
                )
            )),
            lastActivityAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            metadata: Nullable<[String: JSONValue]>.value([
                "key": JSONValue.string("value")
            ]),
            mostRecentAction: Nullable<MemberMostRecentAction>.value(MemberMostRecentAction.canceling),
            mostRecentActionAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            name: Nullable<String>.value("Austin Fleet Care"),
            phoneNumber: Nullable<String>.value("+xxxxxxxxxxx"),
            status: MemberStatus.joined,
            tokenBalance: 70.25,
            unsubscribeStatus: Nullable<MemberUnsubscribeStatus>.value(MemberUnsubscribeStatus.unsubscribed),
            usdTotalSpent: Money(
                amount: "-1234.56",
                currency: "usd",
                decimals: 2,
                displayDecimals: 2
            ),
            user: Nullable<MemberUser>.value(MemberUser(
                badges: [
                    UserBadge(
                        type: UserBadgeType.whopTeam
                    )
                ],
                city: Nullable<String>.value("Austin"),
                country: Nullable<String>.value("US"),
                id: "user_xxxxxxxxxxxxxx",
                locale: Optional(Nullable<String>.value("en")),
                name: Nullable<String>.value("Dana Whitfield"),
                profilePicture: UserProfilePicture(
                    url: "https://ui-avatars.com/api/"
                ),
                state: Nullable<String>.value("TX"),
                timeZone: Optional(Nullable<String>.value("America/Chicago")),
                username: "danawhitfield"
            ))
        )
        let response = try await client.members.update(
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
                  "access_level": "no_access",
                  "account_id": "account_id",
                  "ban_reason": "spamming",
                  "banned_at": "banned_at",
                  "banned_product_ids": [
                    "banned_product_ids",
                    "banned_product_ids"
                  ],
                  "buyer_account_id": "buyer_account_id",
                  "created_at": "created_at",
                  "display_name": "display_name",
                  "earnings_usd": {
                    "last_24_hours": "last_24_hours",
                    "last_30_days": "last_30_days",
                    "last_7_days": "last_7_days",
                    "lifetime": "lifetime"
                  },
                  "email": "email",
                  "external_resources": [
                    {
                      "external_account_id": "external_account_id",
                      "external_id": "external_id",
                      "linked_by_user_id": "linked_by_user_id",
                      "name": "name",
                      "type": "chat"
                    },
                    {
                      "external_account_id": "external_account_id",
                      "external_id": "external_id",
                      "linked_by_user_id": "linked_by_user_id",
                      "name": "name",
                      "type": "chat"
                    }
                  ],
                  "id": "id",
                  "joined_at": "joined_at",
                  "last_accessed_at": "last_accessed_at",
                  "last_activity": {
                    "type": "event",
                    "event_name": "payment.completed",
                    "id": "id"
                  },
                  "last_activity_at": "last_activity_at",
                  "metadata": {
                    "metadata": {
                      "key": "value"
                    }
                  },
                  "most_recent_action": "canceling",
                  "most_recent_action_at": "most_recent_action_at",
                  "name": "name",
                  "phone_number": "phone_number",
                  "status": "joined",
                  "token_balance": 1.1,
                  "unsubscribe_status": "unsubscribed",
                  "usd_total_spent": {
                    "amount": "amount",
                    "currency": "currency",
                    "decimals": 1,
                    "display_decimals": 1
                  },
                  "user": {
                    "badges": [
                      {
                        "type": "whop_team"
                      },
                      {
                        "type": "whop_team"
                      }
                    ],
                    "city": "city",
                    "country": "country",
                    "id": "id",
                    "locale": "locale",
                    "name": "name",
                    "profile_picture": {
                      "url": "url"
                    },
                    "state": "state",
                    "time_zone": "time_zone",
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
        let expectedResponse = Member(
            accessLevel: MemberAccessLevel.noAccess,
            accountId: "account_id",
            banReason: Nullable<MemberBanReason>.value(MemberBanReason.spamming),
            bannedAt: Nullable<String>.value("banned_at"),
            bannedProductIds: [
                "banned_product_ids",
                "banned_product_ids"
            ],
            buyerAccountId: Nullable<String>.value("buyer_account_id"),
            createdAt: "created_at",
            displayName: "display_name",
            earningsUsd: Nullable<UserEarningsAmount>.value(UserEarningsAmount(
                last24Hours: "last_24_hours",
                last30Days: "last_30_days",
                last7Days: "last_7_days",
                lifetime: "lifetime"
            )),
            email: Nullable<String>.value("email"),
            externalResources: Nullable<[MemberExternalResource]>.value([
                MemberExternalResource(
                    externalAccountId: "external_account_id",
                    externalId: "external_id",
                    linkedByUserId: Nullable<String>.value("linked_by_user_id"),
                    name: Nullable<String>.value("name"),
                    type: MemberExternalResourceType.chat
                ),
                MemberExternalResource(
                    externalAccountId: "external_account_id",
                    externalId: "external_id",
                    linkedByUserId: Nullable<String>.value("linked_by_user_id"),
                    name: Nullable<String>.value("name"),
                    type: MemberExternalResourceType.chat
                )
            ]),
            id: "id",
            joinedAt: "joined_at",
            lastAccessedAt: Nullable<String>.value("last_accessed_at"),
            lastActivity: Nullable<MemberLastActivity>.value(MemberLastActivity.event(
                .init(
                    eventName: MemberLastActivityEventEventName.paymentCompleted,
                    id: "id",
                    additionalProperties: [
                        "type": JSONValue.string("event")
                    ]
                )
            )),
            lastActivityAt: Nullable<String>.value("last_activity_at"),
            metadata: Nullable<[String: JSONValue]>.value([
                "metadata": JSONValue.object(
                    [
                        "key": JSONValue.string("value")
                    ]
                )
            ]),
            mostRecentAction: Nullable<MemberMostRecentAction>.value(MemberMostRecentAction.canceling),
            mostRecentActionAt: Nullable<String>.value("most_recent_action_at"),
            name: Nullable<String>.value("name"),
            phoneNumber: Nullable<String>.value("phone_number"),
            status: MemberStatus.joined,
            tokenBalance: 1.1,
            unsubscribeStatus: Nullable<MemberUnsubscribeStatus>.value(MemberUnsubscribeStatus.unsubscribed),
            usdTotalSpent: Money(
                amount: "amount",
                currency: "currency",
                decimals: 1,
                displayDecimals: 1
            ),
            user: Nullable<MemberUser>.value(MemberUser(
                badges: [
                    UserBadge(
                        type: UserBadgeType.whopTeam
                    ),
                    UserBadge(
                        type: UserBadgeType.whopTeam
                    )
                ],
                city: Nullable<String>.value("city"),
                country: Nullable<String>.value("country"),
                id: "id",
                locale: Optional(Nullable<String>.value("locale")),
                name: Nullable<String>.value("name"),
                profilePicture: UserProfilePicture(
                    url: "url"
                ),
                state: Nullable<String>.value("state"),
                timeZone: Optional(Nullable<String>.value("time_zone")),
                username: "username"
            ))
        )
        let response = try await client.members.update(
            id: "id",
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func ban1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "access_level": "no_access",
                  "account_id": "biz_xxxxxxxxxxxxxx",
                  "ban_reason": "spamming",
                  "banned_at": "2026-01-01T12:00:00.000Z",
                  "banned_product_ids": [
                    "banned_product_ids"
                  ],
                  "buyer_account_id": "biz_xxxxxxxxxxxxxx",
                  "created_at": "2026-01-01T12:00:00.000Z",
                  "display_name": "Dana Whitfield",
                  "earnings_usd": {
                    "last_24_hours": "0.00",
                    "last_30_days": "0.00",
                    "last_7_days": "0.00",
                    "lifetime": "0.00"
                  },
                  "email": "marcus@shinetime.example",
                  "external_resources": [
                    {
                      "external_account_id": "external_account_id",
                      "external_id": "external_id",
                      "linked_by_user_id": "linked_by_user_id",
                      "name": "name",
                      "type": "chat"
                    }
                  ],
                  "id": "mber_xxxxxxxxxxxxxx",
                  "joined_at": "2026-01-01T12:00:00.000Z",
                  "last_accessed_at": "2026-01-01T12:00:00.000Z",
                  "last_activity": {
                    "event_name": "payment.completed",
                    "id": "id",
                    "type": "event"
                  },
                  "last_activity_at": "2026-01-01T12:00:00.000Z",
                  "metadata": {
                    "key": "value"
                  },
                  "most_recent_action": "canceling",
                  "most_recent_action_at": "2026-01-01T12:00:00.000Z",
                  "name": "Austin Fleet Care",
                  "phone_number": "+xxxxxxxxxxx",
                  "status": "joined",
                  "token_balance": 70.25,
                  "unsubscribe_status": "unsubscribed",
                  "usd_total_spent": {
                    "amount": "-1234.56",
                    "currency": "usd",
                    "decimals": 2,
                    "display_decimals": 2
                  },
                  "user": {
                    "badges": [
                      {
                        "type": "whop_team"
                      }
                    ],
                    "city": "Austin",
                    "country": "US",
                    "id": "user_xxxxxxxxxxxxxx",
                    "locale": "en",
                    "name": "Dana Whitfield",
                    "profile_picture": {
                      "url": "https://ui-avatars.com/api/"
                    },
                    "state": "TX",
                    "time_zone": "America/Chicago",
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
        let expectedResponse = Member(
            accessLevel: MemberAccessLevel.noAccess,
            accountId: "biz_xxxxxxxxxxxxxx",
            banReason: Nullable<MemberBanReason>.value(MemberBanReason.spamming),
            bannedAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            bannedProductIds: [
                "banned_product_ids"
            ],
            buyerAccountId: Nullable<String>.value("biz_xxxxxxxxxxxxxx"),
            createdAt: "2026-01-01T12:00:00.000Z",
            displayName: "Dana Whitfield",
            earningsUsd: Nullable<UserEarningsAmount>.value(UserEarningsAmount(
                last24Hours: "0.00",
                last30Days: "0.00",
                last7Days: "0.00",
                lifetime: "0.00"
            )),
            email: Nullable<String>.value("marcus@shinetime.example"),
            externalResources: Nullable<[MemberExternalResource]>.value([
                MemberExternalResource(
                    externalAccountId: "external_account_id",
                    externalId: "external_id",
                    linkedByUserId: Nullable<String>.value("linked_by_user_id"),
                    name: Nullable<String>.value("name"),
                    type: MemberExternalResourceType.chat
                )
            ]),
            id: "mber_xxxxxxxxxxxxxx",
            joinedAt: "2026-01-01T12:00:00.000Z",
            lastAccessedAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            lastActivity: Nullable<MemberLastActivity>.value(MemberLastActivity.event(
                .init(
                    eventName: MemberLastActivityEventEventName.paymentCompleted,
                    id: "id",
                    additionalProperties: [
                        "type": JSONValue.string("event")
                    ]
                )
            )),
            lastActivityAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            metadata: Nullable<[String: JSONValue]>.value([
                "key": JSONValue.string("value")
            ]),
            mostRecentAction: Nullable<MemberMostRecentAction>.value(MemberMostRecentAction.canceling),
            mostRecentActionAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            name: Nullable<String>.value("Austin Fleet Care"),
            phoneNumber: Nullable<String>.value("+xxxxxxxxxxx"),
            status: MemberStatus.joined,
            tokenBalance: 70.25,
            unsubscribeStatus: Nullable<MemberUnsubscribeStatus>.value(MemberUnsubscribeStatus.unsubscribed),
            usdTotalSpent: Money(
                amount: "-1234.56",
                currency: "usd",
                decimals: 2,
                displayDecimals: 2
            ),
            user: Nullable<MemberUser>.value(MemberUser(
                badges: [
                    UserBadge(
                        type: UserBadgeType.whopTeam
                    )
                ],
                city: Nullable<String>.value("Austin"),
                country: Nullable<String>.value("US"),
                id: "user_xxxxxxxxxxxxxx",
                locale: Optional(Nullable<String>.value("en")),
                name: Nullable<String>.value("Dana Whitfield"),
                profilePicture: UserProfilePicture(
                    url: "https://ui-avatars.com/api/"
                ),
                state: Nullable<String>.value("TX"),
                timeZone: Optional(Nullable<String>.value("America/Chicago")),
                username: "danawhitfield"
            ))
        )
        let response = try await client.members.ban(
            id: "id",
            request: .init(
                customReason: "Posted the same link in every channel.",
                reason: .spamming
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func ban2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "access_level": "no_access",
                  "account_id": "biz_xxxxxxxxxxxxxx",
                  "ban_reason": "spamming",
                  "banned_at": "2026-01-01T12:00:00.000Z",
                  "banned_product_ids": [
                    "banned_product_ids"
                  ],
                  "buyer_account_id": "biz_xxxxxxxxxxxxxx",
                  "created_at": "2026-01-01T12:00:00.000Z",
                  "display_name": "Dana Whitfield",
                  "earnings_usd": {
                    "last_24_hours": "0.00",
                    "last_30_days": "0.00",
                    "last_7_days": "0.00",
                    "lifetime": "0.00"
                  },
                  "email": "marcus@shinetime.example",
                  "external_resources": [
                    {
                      "external_account_id": "external_account_id",
                      "external_id": "external_id",
                      "linked_by_user_id": "linked_by_user_id",
                      "name": "name",
                      "type": "chat"
                    }
                  ],
                  "id": "mber_xxxxxxxxxxxxxx",
                  "joined_at": "2026-01-01T12:00:00.000Z",
                  "last_accessed_at": "2026-01-01T12:00:00.000Z",
                  "last_activity": {
                    "event_name": "payment.completed",
                    "id": "id",
                    "type": "event"
                  },
                  "last_activity_at": "2026-01-01T12:00:00.000Z",
                  "metadata": {
                    "key": "value"
                  },
                  "most_recent_action": "canceling",
                  "most_recent_action_at": "2026-01-01T12:00:00.000Z",
                  "name": "Austin Fleet Care",
                  "phone_number": "+xxxxxxxxxxx",
                  "status": "joined",
                  "token_balance": 70.25,
                  "unsubscribe_status": "unsubscribed",
                  "usd_total_spent": {
                    "amount": "-1234.56",
                    "currency": "usd",
                    "decimals": 2,
                    "display_decimals": 2
                  },
                  "user": {
                    "badges": [
                      {
                        "type": "whop_team"
                      }
                    ],
                    "city": "Austin",
                    "country": "US",
                    "id": "user_xxxxxxxxxxxxxx",
                    "locale": "en",
                    "name": "Dana Whitfield",
                    "profile_picture": {
                      "url": "https://ui-avatars.com/api/"
                    },
                    "state": "TX",
                    "time_zone": "America/Chicago",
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
        let expectedResponse = Member(
            accessLevel: MemberAccessLevel.noAccess,
            accountId: "biz_xxxxxxxxxxxxxx",
            banReason: Nullable<MemberBanReason>.value(MemberBanReason.spamming),
            bannedAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            bannedProductIds: [
                "banned_product_ids"
            ],
            buyerAccountId: Nullable<String>.value("biz_xxxxxxxxxxxxxx"),
            createdAt: "2026-01-01T12:00:00.000Z",
            displayName: "Dana Whitfield",
            earningsUsd: Nullable<UserEarningsAmount>.value(UserEarningsAmount(
                last24Hours: "0.00",
                last30Days: "0.00",
                last7Days: "0.00",
                lifetime: "0.00"
            )),
            email: Nullable<String>.value("marcus@shinetime.example"),
            externalResources: Nullable<[MemberExternalResource]>.value([
                MemberExternalResource(
                    externalAccountId: "external_account_id",
                    externalId: "external_id",
                    linkedByUserId: Nullable<String>.value("linked_by_user_id"),
                    name: Nullable<String>.value("name"),
                    type: MemberExternalResourceType.chat
                )
            ]),
            id: "mber_xxxxxxxxxxxxxx",
            joinedAt: "2026-01-01T12:00:00.000Z",
            lastAccessedAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            lastActivity: Nullable<MemberLastActivity>.value(MemberLastActivity.event(
                .init(
                    eventName: MemberLastActivityEventEventName.paymentCompleted,
                    id: "id",
                    additionalProperties: [
                        "type": JSONValue.string("event")
                    ]
                )
            )),
            lastActivityAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            metadata: Nullable<[String: JSONValue]>.value([
                "key": JSONValue.string("value")
            ]),
            mostRecentAction: Nullable<MemberMostRecentAction>.value(MemberMostRecentAction.canceling),
            mostRecentActionAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            name: Nullable<String>.value("Austin Fleet Care"),
            phoneNumber: Nullable<String>.value("+xxxxxxxxxxx"),
            status: MemberStatus.joined,
            tokenBalance: 70.25,
            unsubscribeStatus: Nullable<MemberUnsubscribeStatus>.value(MemberUnsubscribeStatus.unsubscribed),
            usdTotalSpent: Money(
                amount: "-1234.56",
                currency: "usd",
                decimals: 2,
                displayDecimals: 2
            ),
            user: Nullable<MemberUser>.value(MemberUser(
                badges: [
                    UserBadge(
                        type: UserBadgeType.whopTeam
                    )
                ],
                city: Nullable<String>.value("Austin"),
                country: Nullable<String>.value("US"),
                id: "user_xxxxxxxxxxxxxx",
                locale: Optional(Nullable<String>.value("en")),
                name: Nullable<String>.value("Dana Whitfield"),
                profilePicture: UserProfilePicture(
                    url: "https://ui-avatars.com/api/"
                ),
                state: Nullable<String>.value("TX"),
                timeZone: Optional(Nullable<String>.value("America/Chicago")),
                username: "danawhitfield"
            ))
        )
        let response = try await client.members.ban(
            id: "id",
            request: .init(productId: "prod_xxxxxxxxxxxxx"),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func ban3() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "access_level": "no_access",
                  "account_id": "account_id",
                  "ban_reason": "spamming",
                  "banned_at": "banned_at",
                  "banned_product_ids": [
                    "banned_product_ids",
                    "banned_product_ids"
                  ],
                  "buyer_account_id": "buyer_account_id",
                  "created_at": "created_at",
                  "display_name": "display_name",
                  "earnings_usd": {
                    "last_24_hours": "last_24_hours",
                    "last_30_days": "last_30_days",
                    "last_7_days": "last_7_days",
                    "lifetime": "lifetime"
                  },
                  "email": "email",
                  "external_resources": [
                    {
                      "external_account_id": "external_account_id",
                      "external_id": "external_id",
                      "linked_by_user_id": "linked_by_user_id",
                      "name": "name",
                      "type": "chat"
                    },
                    {
                      "external_account_id": "external_account_id",
                      "external_id": "external_id",
                      "linked_by_user_id": "linked_by_user_id",
                      "name": "name",
                      "type": "chat"
                    }
                  ],
                  "id": "id",
                  "joined_at": "joined_at",
                  "last_accessed_at": "last_accessed_at",
                  "last_activity": {
                    "type": "event",
                    "event_name": "payment.completed",
                    "id": "id"
                  },
                  "last_activity_at": "last_activity_at",
                  "metadata": {
                    "metadata": {
                      "key": "value"
                    }
                  },
                  "most_recent_action": "canceling",
                  "most_recent_action_at": "most_recent_action_at",
                  "name": "name",
                  "phone_number": "phone_number",
                  "status": "joined",
                  "token_balance": 1.1,
                  "unsubscribe_status": "unsubscribed",
                  "usd_total_spent": {
                    "amount": "amount",
                    "currency": "currency",
                    "decimals": 1,
                    "display_decimals": 1
                  },
                  "user": {
                    "badges": [
                      {
                        "type": "whop_team"
                      },
                      {
                        "type": "whop_team"
                      }
                    ],
                    "city": "city",
                    "country": "country",
                    "id": "id",
                    "locale": "locale",
                    "name": "name",
                    "profile_picture": {
                      "url": "url"
                    },
                    "state": "state",
                    "time_zone": "time_zone",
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
        let expectedResponse = Member(
            accessLevel: MemberAccessLevel.noAccess,
            accountId: "account_id",
            banReason: Nullable<MemberBanReason>.value(MemberBanReason.spamming),
            bannedAt: Nullable<String>.value("banned_at"),
            bannedProductIds: [
                "banned_product_ids",
                "banned_product_ids"
            ],
            buyerAccountId: Nullable<String>.value("buyer_account_id"),
            createdAt: "created_at",
            displayName: "display_name",
            earningsUsd: Nullable<UserEarningsAmount>.value(UserEarningsAmount(
                last24Hours: "last_24_hours",
                last30Days: "last_30_days",
                last7Days: "last_7_days",
                lifetime: "lifetime"
            )),
            email: Nullable<String>.value("email"),
            externalResources: Nullable<[MemberExternalResource]>.value([
                MemberExternalResource(
                    externalAccountId: "external_account_id",
                    externalId: "external_id",
                    linkedByUserId: Nullable<String>.value("linked_by_user_id"),
                    name: Nullable<String>.value("name"),
                    type: MemberExternalResourceType.chat
                ),
                MemberExternalResource(
                    externalAccountId: "external_account_id",
                    externalId: "external_id",
                    linkedByUserId: Nullable<String>.value("linked_by_user_id"),
                    name: Nullable<String>.value("name"),
                    type: MemberExternalResourceType.chat
                )
            ]),
            id: "id",
            joinedAt: "joined_at",
            lastAccessedAt: Nullable<String>.value("last_accessed_at"),
            lastActivity: Nullable<MemberLastActivity>.value(MemberLastActivity.event(
                .init(
                    eventName: MemberLastActivityEventEventName.paymentCompleted,
                    id: "id",
                    additionalProperties: [
                        "type": JSONValue.string("event")
                    ]
                )
            )),
            lastActivityAt: Nullable<String>.value("last_activity_at"),
            metadata: Nullable<[String: JSONValue]>.value([
                "metadata": JSONValue.object(
                    [
                        "key": JSONValue.string("value")
                    ]
                )
            ]),
            mostRecentAction: Nullable<MemberMostRecentAction>.value(MemberMostRecentAction.canceling),
            mostRecentActionAt: Nullable<String>.value("most_recent_action_at"),
            name: Nullable<String>.value("name"),
            phoneNumber: Nullable<String>.value("phone_number"),
            status: MemberStatus.joined,
            tokenBalance: 1.1,
            unsubscribeStatus: Nullable<MemberUnsubscribeStatus>.value(MemberUnsubscribeStatus.unsubscribed),
            usdTotalSpent: Money(
                amount: "amount",
                currency: "currency",
                decimals: 1,
                displayDecimals: 1
            ),
            user: Nullable<MemberUser>.value(MemberUser(
                badges: [
                    UserBadge(
                        type: UserBadgeType.whopTeam
                    ),
                    UserBadge(
                        type: UserBadgeType.whopTeam
                    )
                ],
                city: Nullable<String>.value("city"),
                country: Nullable<String>.value("country"),
                id: "id",
                locale: Optional(Nullable<String>.value("locale")),
                name: Nullable<String>.value("name"),
                profilePicture: UserProfilePicture(
                    url: "url"
                ),
                state: Nullable<String>.value("state"),
                timeZone: Optional(Nullable<String>.value("time_zone")),
                username: "username"
            ))
        )
        let response = try await client.members.ban(
            id: "id",
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func unban1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "access_level": "no_access",
                  "account_id": "biz_xxxxxxxxxxxxxx",
                  "ban_reason": "spamming",
                  "banned_at": "2026-01-01T12:00:00.000Z",
                  "banned_product_ids": [
                    "banned_product_ids"
                  ],
                  "buyer_account_id": "biz_xxxxxxxxxxxxxx",
                  "created_at": "2026-01-01T12:00:00.000Z",
                  "display_name": "Dana Whitfield",
                  "earnings_usd": {
                    "last_24_hours": "0.00",
                    "last_30_days": "0.00",
                    "last_7_days": "0.00",
                    "lifetime": "0.00"
                  },
                  "email": "marcus@shinetime.example",
                  "external_resources": [
                    {
                      "external_account_id": "external_account_id",
                      "external_id": "external_id",
                      "linked_by_user_id": "linked_by_user_id",
                      "name": "name",
                      "type": "chat"
                    }
                  ],
                  "id": "mber_xxxxxxxxxxxxxx",
                  "joined_at": "2026-01-01T12:00:00.000Z",
                  "last_accessed_at": "2026-01-01T12:00:00.000Z",
                  "last_activity": {
                    "event_name": "payment.completed",
                    "id": "id",
                    "type": "event"
                  },
                  "last_activity_at": "2026-01-01T12:00:00.000Z",
                  "metadata": {
                    "key": "value"
                  },
                  "most_recent_action": "canceling",
                  "most_recent_action_at": "2026-01-01T12:00:00.000Z",
                  "name": "Austin Fleet Care",
                  "phone_number": "+xxxxxxxxxxx",
                  "status": "joined",
                  "token_balance": 70.25,
                  "unsubscribe_status": "unsubscribed",
                  "usd_total_spent": {
                    "amount": "-1234.56",
                    "currency": "usd",
                    "decimals": 2,
                    "display_decimals": 2
                  },
                  "user": {
                    "badges": [
                      {
                        "type": "whop_team"
                      }
                    ],
                    "city": "Austin",
                    "country": "US",
                    "id": "user_xxxxxxxxxxxxxx",
                    "locale": "en",
                    "name": "Dana Whitfield",
                    "profile_picture": {
                      "url": "https://ui-avatars.com/api/"
                    },
                    "state": "TX",
                    "time_zone": "America/Chicago",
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
        let expectedResponse = Member(
            accessLevel: MemberAccessLevel.noAccess,
            accountId: "biz_xxxxxxxxxxxxxx",
            banReason: Nullable<MemberBanReason>.value(MemberBanReason.spamming),
            bannedAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            bannedProductIds: [
                "banned_product_ids"
            ],
            buyerAccountId: Nullable<String>.value("biz_xxxxxxxxxxxxxx"),
            createdAt: "2026-01-01T12:00:00.000Z",
            displayName: "Dana Whitfield",
            earningsUsd: Nullable<UserEarningsAmount>.value(UserEarningsAmount(
                last24Hours: "0.00",
                last30Days: "0.00",
                last7Days: "0.00",
                lifetime: "0.00"
            )),
            email: Nullable<String>.value("marcus@shinetime.example"),
            externalResources: Nullable<[MemberExternalResource]>.value([
                MemberExternalResource(
                    externalAccountId: "external_account_id",
                    externalId: "external_id",
                    linkedByUserId: Nullable<String>.value("linked_by_user_id"),
                    name: Nullable<String>.value("name"),
                    type: MemberExternalResourceType.chat
                )
            ]),
            id: "mber_xxxxxxxxxxxxxx",
            joinedAt: "2026-01-01T12:00:00.000Z",
            lastAccessedAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            lastActivity: Nullable<MemberLastActivity>.value(MemberLastActivity.event(
                .init(
                    eventName: MemberLastActivityEventEventName.paymentCompleted,
                    id: "id",
                    additionalProperties: [
                        "type": JSONValue.string("event")
                    ]
                )
            )),
            lastActivityAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            metadata: Nullable<[String: JSONValue]>.value([
                "key": JSONValue.string("value")
            ]),
            mostRecentAction: Nullable<MemberMostRecentAction>.value(MemberMostRecentAction.canceling),
            mostRecentActionAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            name: Nullable<String>.value("Austin Fleet Care"),
            phoneNumber: Nullable<String>.value("+xxxxxxxxxxx"),
            status: MemberStatus.joined,
            tokenBalance: 70.25,
            unsubscribeStatus: Nullable<MemberUnsubscribeStatus>.value(MemberUnsubscribeStatus.unsubscribed),
            usdTotalSpent: Money(
                amount: "-1234.56",
                currency: "usd",
                decimals: 2,
                displayDecimals: 2
            ),
            user: Nullable<MemberUser>.value(MemberUser(
                badges: [
                    UserBadge(
                        type: UserBadgeType.whopTeam
                    )
                ],
                city: Nullable<String>.value("Austin"),
                country: Nullable<String>.value("US"),
                id: "user_xxxxxxxxxxxxxx",
                locale: Optional(Nullable<String>.value("en")),
                name: Nullable<String>.value("Dana Whitfield"),
                profilePicture: UserProfilePicture(
                    url: "https://ui-avatars.com/api/"
                ),
                state: Nullable<String>.value("TX"),
                timeZone: Optional(Nullable<String>.value("America/Chicago")),
                username: "danawhitfield"
            ))
        )
        let response = try await client.members.unban(
            id: "id",
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func unban2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "access_level": "no_access",
                  "account_id": "account_id",
                  "ban_reason": "spamming",
                  "banned_at": "banned_at",
                  "banned_product_ids": [
                    "banned_product_ids",
                    "banned_product_ids"
                  ],
                  "buyer_account_id": "buyer_account_id",
                  "created_at": "created_at",
                  "display_name": "display_name",
                  "earnings_usd": {
                    "last_24_hours": "last_24_hours",
                    "last_30_days": "last_30_days",
                    "last_7_days": "last_7_days",
                    "lifetime": "lifetime"
                  },
                  "email": "email",
                  "external_resources": [
                    {
                      "external_account_id": "external_account_id",
                      "external_id": "external_id",
                      "linked_by_user_id": "linked_by_user_id",
                      "name": "name",
                      "type": "chat"
                    },
                    {
                      "external_account_id": "external_account_id",
                      "external_id": "external_id",
                      "linked_by_user_id": "linked_by_user_id",
                      "name": "name",
                      "type": "chat"
                    }
                  ],
                  "id": "id",
                  "joined_at": "joined_at",
                  "last_accessed_at": "last_accessed_at",
                  "last_activity": {
                    "type": "event",
                    "event_name": "payment.completed",
                    "id": "id"
                  },
                  "last_activity_at": "last_activity_at",
                  "metadata": {
                    "metadata": {
                      "key": "value"
                    }
                  },
                  "most_recent_action": "canceling",
                  "most_recent_action_at": "most_recent_action_at",
                  "name": "name",
                  "phone_number": "phone_number",
                  "status": "joined",
                  "token_balance": 1.1,
                  "unsubscribe_status": "unsubscribed",
                  "usd_total_spent": {
                    "amount": "amount",
                    "currency": "currency",
                    "decimals": 1,
                    "display_decimals": 1
                  },
                  "user": {
                    "badges": [
                      {
                        "type": "whop_team"
                      },
                      {
                        "type": "whop_team"
                      }
                    ],
                    "city": "city",
                    "country": "country",
                    "id": "id",
                    "locale": "locale",
                    "name": "name",
                    "profile_picture": {
                      "url": "url"
                    },
                    "state": "state",
                    "time_zone": "time_zone",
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
        let expectedResponse = Member(
            accessLevel: MemberAccessLevel.noAccess,
            accountId: "account_id",
            banReason: Nullable<MemberBanReason>.value(MemberBanReason.spamming),
            bannedAt: Nullable<String>.value("banned_at"),
            bannedProductIds: [
                "banned_product_ids",
                "banned_product_ids"
            ],
            buyerAccountId: Nullable<String>.value("buyer_account_id"),
            createdAt: "created_at",
            displayName: "display_name",
            earningsUsd: Nullable<UserEarningsAmount>.value(UserEarningsAmount(
                last24Hours: "last_24_hours",
                last30Days: "last_30_days",
                last7Days: "last_7_days",
                lifetime: "lifetime"
            )),
            email: Nullable<String>.value("email"),
            externalResources: Nullable<[MemberExternalResource]>.value([
                MemberExternalResource(
                    externalAccountId: "external_account_id",
                    externalId: "external_id",
                    linkedByUserId: Nullable<String>.value("linked_by_user_id"),
                    name: Nullable<String>.value("name"),
                    type: MemberExternalResourceType.chat
                ),
                MemberExternalResource(
                    externalAccountId: "external_account_id",
                    externalId: "external_id",
                    linkedByUserId: Nullable<String>.value("linked_by_user_id"),
                    name: Nullable<String>.value("name"),
                    type: MemberExternalResourceType.chat
                )
            ]),
            id: "id",
            joinedAt: "joined_at",
            lastAccessedAt: Nullable<String>.value("last_accessed_at"),
            lastActivity: Nullable<MemberLastActivity>.value(MemberLastActivity.event(
                .init(
                    eventName: MemberLastActivityEventEventName.paymentCompleted,
                    id: "id",
                    additionalProperties: [
                        "type": JSONValue.string("event")
                    ]
                )
            )),
            lastActivityAt: Nullable<String>.value("last_activity_at"),
            metadata: Nullable<[String: JSONValue]>.value([
                "metadata": JSONValue.object(
                    [
                        "key": JSONValue.string("value")
                    ]
                )
            ]),
            mostRecentAction: Nullable<MemberMostRecentAction>.value(MemberMostRecentAction.canceling),
            mostRecentActionAt: Nullable<String>.value("most_recent_action_at"),
            name: Nullable<String>.value("name"),
            phoneNumber: Nullable<String>.value("phone_number"),
            status: MemberStatus.joined,
            tokenBalance: 1.1,
            unsubscribeStatus: Nullable<MemberUnsubscribeStatus>.value(MemberUnsubscribeStatus.unsubscribed),
            usdTotalSpent: Money(
                amount: "amount",
                currency: "currency",
                decimals: 1,
                displayDecimals: 1
            ),
            user: Nullable<MemberUser>.value(MemberUser(
                badges: [
                    UserBadge(
                        type: UserBadgeType.whopTeam
                    ),
                    UserBadge(
                        type: UserBadgeType.whopTeam
                    )
                ],
                city: Nullable<String>.value("city"),
                country: Nullable<String>.value("country"),
                id: "id",
                locale: Optional(Nullable<String>.value("locale")),
                name: Nullable<String>.value("name"),
                profilePicture: UserProfilePicture(
                    url: "url"
                ),
                state: Nullable<String>.value("state"),
                timeZone: Optional(Nullable<String>.value("time_zone")),
                username: "username"
            ))
        )
        let response = try await client.members.unban(
            id: "id",
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }
}
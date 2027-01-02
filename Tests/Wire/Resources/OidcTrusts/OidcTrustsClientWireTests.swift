import Foundation
import Testing
import WhopSDK

@Suite("OidcTrustsClient Wire Tests") struct OidcTrustsClientWireTests {
    @Test func list1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "data": [
                    {
                      "account_id": "biz_xxxxxxxxxxxxxx",
                      "assumable_role_ids": [
                        "aurl_xxxxxxxxxxxxxx"
                      ],
                      "audience": "https://api.whop.com",
                      "claim_conditions": [
                        {
                          "claim": "environment",
                          "match": "exact",
                          "values": [
                            "staging"
                          ]
                        }
                      ],
                      "created_at": "2026-01-01T12:00:00.000Z",
                      "id": "oidct_xxxxxxxxxxxxxx",
                      "ip_allowlist": [
                        "198.51.100.0/24"
                      ],
                      "issuer": "https://token.actions.githubusercontent.com",
                      "name": "Renamed CI",
                      "subject_patterns": [
                        {
                          "match": "exact",
                          "value": "repo:shinetime/deploy:ref:refs/heads/main"
                        }
                      ],
                      "updated_at": "2026-01-01T12:00:00.000Z"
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
        let expectedResponse = ListOidcTrustsResponse(
            data: [
                OidcTrust(
                    accountId: "biz_xxxxxxxxxxxxxx",
                    assumableRoleIds: [
                        "aurl_xxxxxxxxxxxxxx"
                    ],
                    audience: "https://api.whop.com",
                    claimConditions: [
                        OidcTrustClaimCondition(
                            claim: "environment",
                            match: OidcTrustClaimConditionMatch.exact,
                            values: [
                                "staging"
                            ]
                        )
                    ],
                    createdAt: "2026-01-01T12:00:00.000Z",
                    id: "oidct_xxxxxxxxxxxxxx",
                    ipAllowlist: Nullable<[String]>.value([
                        "198.51.100.0/24"
                    ]),
                    issuer: "https://token.actions.githubusercontent.com",
                    name: Nullable<String>.value("Renamed CI"),
                    subjectPatterns: [
                        OidcTrustSubjectPattern(
                            match: OidcTrustSubjectPatternMatch.exact,
                            value: "repo:shinetime/deploy:ref:refs/heads/main"
                        )
                    ],
                    updatedAt: "2026-01-01T12:00:00.000Z"
                )
            ],
            pageInfo: ListOidcTrustsResponsePageInfo(
                endCursor: Nullable<String>.value("end_cursor"),
                hasNextPage: false,
                hasPreviousPage: false,
                startCursor: Nullable<String>.value("WyJjdXJzb3IiLDFd")
            )
        )
        let response = try await client.oidcTrusts.list(requestOptions: RequestOptions(additionalHeaders: stub.headers))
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
                      "account_id": "account_id",
                      "assumable_role_ids": [
                        "assumable_role_ids",
                        "assumable_role_ids"
                      ],
                      "audience": "audience",
                      "claim_conditions": [
                        {
                          "claim": "claim",
                          "match": "exact",
                          "values": [
                            "values",
                            "values"
                          ]
                        },
                        {
                          "claim": "claim",
                          "match": "exact",
                          "values": [
                            "values",
                            "values"
                          ]
                        }
                      ],
                      "created_at": "created_at",
                      "id": "id",
                      "ip_allowlist": [
                        "ip_allowlist",
                        "ip_allowlist"
                      ],
                      "issuer": "issuer",
                      "name": "name",
                      "subject_patterns": [
                        {
                          "match": "exact",
                          "value": "value"
                        },
                        {
                          "match": "exact",
                          "value": "value"
                        }
                      ],
                      "updated_at": "updated_at"
                    },
                    {
                      "account_id": "account_id",
                      "assumable_role_ids": [
                        "assumable_role_ids",
                        "assumable_role_ids"
                      ],
                      "audience": "audience",
                      "claim_conditions": [
                        {
                          "claim": "claim",
                          "match": "exact",
                          "values": [
                            "values",
                            "values"
                          ]
                        },
                        {
                          "claim": "claim",
                          "match": "exact",
                          "values": [
                            "values",
                            "values"
                          ]
                        }
                      ],
                      "created_at": "created_at",
                      "id": "id",
                      "ip_allowlist": [
                        "ip_allowlist",
                        "ip_allowlist"
                      ],
                      "issuer": "issuer",
                      "name": "name",
                      "subject_patterns": [
                        {
                          "match": "exact",
                          "value": "value"
                        },
                        {
                          "match": "exact",
                          "value": "value"
                        }
                      ],
                      "updated_at": "updated_at"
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
        let expectedResponse = ListOidcTrustsResponse(
            data: [
                OidcTrust(
                    accountId: "account_id",
                    assumableRoleIds: [
                        "assumable_role_ids",
                        "assumable_role_ids"
                    ],
                    audience: "audience",
                    claimConditions: [
                        OidcTrustClaimCondition(
                            claim: "claim",
                            match: OidcTrustClaimConditionMatch.exact,
                            values: [
                                "values",
                                "values"
                            ]
                        ),
                        OidcTrustClaimCondition(
                            claim: "claim",
                            match: OidcTrustClaimConditionMatch.exact,
                            values: [
                                "values",
                                "values"
                            ]
                        )
                    ],
                    createdAt: "created_at",
                    id: "id",
                    ipAllowlist: Nullable<[String]>.value([
                        "ip_allowlist",
                        "ip_allowlist"
                    ]),
                    issuer: "issuer",
                    name: Nullable<String>.value("name"),
                    subjectPatterns: [
                        OidcTrustSubjectPattern(
                            match: OidcTrustSubjectPatternMatch.exact,
                            value: "value"
                        ),
                        OidcTrustSubjectPattern(
                            match: OidcTrustSubjectPatternMatch.exact,
                            value: "value"
                        )
                    ],
                    updatedAt: "updated_at"
                ),
                OidcTrust(
                    accountId: "account_id",
                    assumableRoleIds: [
                        "assumable_role_ids",
                        "assumable_role_ids"
                    ],
                    audience: "audience",
                    claimConditions: [
                        OidcTrustClaimCondition(
                            claim: "claim",
                            match: OidcTrustClaimConditionMatch.exact,
                            values: [
                                "values",
                                "values"
                            ]
                        ),
                        OidcTrustClaimCondition(
                            claim: "claim",
                            match: OidcTrustClaimConditionMatch.exact,
                            values: [
                                "values",
                                "values"
                            ]
                        )
                    ],
                    createdAt: "created_at",
                    id: "id",
                    ipAllowlist: Nullable<[String]>.value([
                        "ip_allowlist",
                        "ip_allowlist"
                    ]),
                    issuer: "issuer",
                    name: Nullable<String>.value("name"),
                    subjectPatterns: [
                        OidcTrustSubjectPattern(
                            match: OidcTrustSubjectPatternMatch.exact,
                            value: "value"
                        ),
                        OidcTrustSubjectPattern(
                            match: OidcTrustSubjectPatternMatch.exact,
                            value: "value"
                        )
                    ],
                    updatedAt: "updated_at"
                )
            ],
            pageInfo: ListOidcTrustsResponsePageInfo(
                endCursor: Nullable<String>.value("end_cursor"),
                hasNextPage: true,
                hasPreviousPage: true,
                startCursor: Nullable<String>.value("start_cursor")
            )
        )
        let response = try await client.oidcTrusts.list(requestOptions: RequestOptions(additionalHeaders: stub.headers))
        try #require(response == expectedResponse)
    }

    @Test func create1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "account_id": "biz_xxxxxxxxxxxxxx",
                  "assumable_role_ids": [
                    "aurl_xxxxxxxxxxxxxx"
                  ],
                  "audience": "https://api.whop.com",
                  "claim_conditions": [
                    {
                      "claim": "environment",
                      "match": "exact",
                      "values": [
                        "staging"
                      ]
                    }
                  ],
                  "created_at": "2026-01-01T12:00:00.000Z",
                  "id": "oidct_xxxxxxxxxxxxxx",
                  "ip_allowlist": [
                    "198.51.100.0/24"
                  ],
                  "issuer": "https://token.actions.githubusercontent.com",
                  "name": "Renamed CI",
                  "subject_patterns": [
                    {
                      "match": "exact",
                      "value": "repo:shinetime/deploy:ref:refs/heads/main"
                    }
                  ],
                  "updated_at": "2026-01-01T12:00:00.000Z"
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = OidcTrust(
            accountId: "biz_xxxxxxxxxxxxxx",
            assumableRoleIds: [
                "aurl_xxxxxxxxxxxxxx"
            ],
            audience: "https://api.whop.com",
            claimConditions: [
                OidcTrustClaimCondition(
                    claim: "environment",
                    match: OidcTrustClaimConditionMatch.exact,
                    values: [
                        "staging"
                    ]
                )
            ],
            createdAt: "2026-01-01T12:00:00.000Z",
            id: "oidct_xxxxxxxxxxxxxx",
            ipAllowlist: Nullable<[String]>.value([
                "198.51.100.0/24"
            ]),
            issuer: "https://token.actions.githubusercontent.com",
            name: Nullable<String>.value("Renamed CI"),
            subjectPatterns: [
                OidcTrustSubjectPattern(
                    match: OidcTrustSubjectPatternMatch.exact,
                    value: "repo:shinetime/deploy:ref:refs/heads/main"
                )
            ],
            updatedAt: "2026-01-01T12:00:00.000Z"
        )
        let response = try await client.oidcTrusts.create(
            request: .init(
                accountId: "biz_xxxxxxxxxxxxxx",
                assumableRoleIds: [
                    "aurl_xxxxxxxxxxxxxx"
                ],
                audience: "https://api.whop.com",
                issuer: "https://token.actions.githubusercontent.com",
                subjectPatterns: [
                    CreateOidcTrustsRequestSubjectPatternsItem(
                        match: .exact,
                        value: "repo:shinetime/deploy:ref:refs/tags/v?*"
                    )
                ]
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
                  "account_id": "account_id",
                  "assumable_role_ids": [
                    "assumable_role_ids",
                    "assumable_role_ids"
                  ],
                  "audience": "audience",
                  "claim_conditions": [
                    {
                      "claim": "claim",
                      "match": "exact",
                      "values": [
                        "values",
                        "values"
                      ]
                    },
                    {
                      "claim": "claim",
                      "match": "exact",
                      "values": [
                        "values",
                        "values"
                      ]
                    }
                  ],
                  "created_at": "created_at",
                  "id": "id",
                  "ip_allowlist": [
                    "ip_allowlist",
                    "ip_allowlist"
                  ],
                  "issuer": "issuer",
                  "name": "name",
                  "subject_patterns": [
                    {
                      "match": "exact",
                      "value": "value"
                    },
                    {
                      "match": "exact",
                      "value": "value"
                    }
                  ],
                  "updated_at": "updated_at"
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = OidcTrust(
            accountId: "account_id",
            assumableRoleIds: [
                "assumable_role_ids",
                "assumable_role_ids"
            ],
            audience: "audience",
            claimConditions: [
                OidcTrustClaimCondition(
                    claim: "claim",
                    match: OidcTrustClaimConditionMatch.exact,
                    values: [
                        "values",
                        "values"
                    ]
                ),
                OidcTrustClaimCondition(
                    claim: "claim",
                    match: OidcTrustClaimConditionMatch.exact,
                    values: [
                        "values",
                        "values"
                    ]
                )
            ],
            createdAt: "created_at",
            id: "id",
            ipAllowlist: Nullable<[String]>.value([
                "ip_allowlist",
                "ip_allowlist"
            ]),
            issuer: "issuer",
            name: Nullable<String>.value("name"),
            subjectPatterns: [
                OidcTrustSubjectPattern(
                    match: OidcTrustSubjectPatternMatch.exact,
                    value: "value"
                ),
                OidcTrustSubjectPattern(
                    match: OidcTrustSubjectPatternMatch.exact,
                    value: "value"
                )
            ],
            updatedAt: "updated_at"
        )
        let response = try await client.oidcTrusts.create(
            request: .init(
                accountId: "account_id",
                assumableRoleIds: [
                    "assumable_role_ids",
                    "assumable_role_ids"
                ],
                audience: "audience",
                issuer: "issuer",
                subjectPatterns: [
                    CreateOidcTrustsRequestSubjectPatternsItem(
                        match: .exact,
                        value: "value"
                    ),
                    CreateOidcTrustsRequestSubjectPatternsItem(
                        match: .exact,
                        value: "value"
                    )
                ]
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func listAssumableRoles1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "data": [
                    {
                      "grantable": true,
                      "id": "aurl_xxxxxxxxxxxxxx",
                      "name": "deployer"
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
        let expectedResponse = ListAssumableRolesOidcTrustsResponse(
            data: [
                OidcTrustAssumableRole(
                    grantable: true,
                    id: "aurl_xxxxxxxxxxxxxx",
                    name: "deployer"
                )
            ],
            pageInfo: ListAssumableRolesOidcTrustsResponsePageInfo(
                endCursor: Nullable<String>.value("end_cursor"),
                hasNextPage: false,
                hasPreviousPage: false,
                startCursor: Nullable<String>.value("WyJjdXJzb3IiLDFd")
            )
        )
        let response = try await client.oidcTrusts.listAssumableRoles(
            accountId: "account_id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func listAssumableRoles2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "data": [
                    {
                      "grantable": true,
                      "id": "id",
                      "name": "name"
                    },
                    {
                      "grantable": true,
                      "id": "id",
                      "name": "name"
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
        let expectedResponse = ListAssumableRolesOidcTrustsResponse(
            data: [
                OidcTrustAssumableRole(
                    grantable: true,
                    id: "id",
                    name: "name"
                ),
                OidcTrustAssumableRole(
                    grantable: true,
                    id: "id",
                    name: "name"
                )
            ],
            pageInfo: ListAssumableRolesOidcTrustsResponsePageInfo(
                endCursor: Nullable<String>.value("end_cursor"),
                hasNextPage: true,
                hasPreviousPage: true,
                startCursor: Nullable<String>.value("start_cursor")
            )
        )
        let response = try await client.oidcTrusts.listAssumableRoles(
            accountId: "account_id",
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
                  "account_id": "biz_xxxxxxxxxxxxxx",
                  "assumable_role_ids": [
                    "aurl_xxxxxxxxxxxxxx"
                  ],
                  "audience": "https://api.whop.com",
                  "claim_conditions": [
                    {
                      "claim": "environment",
                      "match": "exact",
                      "values": [
                        "staging"
                      ]
                    }
                  ],
                  "created_at": "2026-01-01T12:00:00.000Z",
                  "id": "oidct_xxxxxxxxxxxxxx",
                  "ip_allowlist": [
                    "198.51.100.0/24"
                  ],
                  "issuer": "https://token.actions.githubusercontent.com",
                  "name": "Renamed CI",
                  "subject_patterns": [
                    {
                      "match": "exact",
                      "value": "repo:shinetime/deploy:ref:refs/heads/main"
                    }
                  ],
                  "updated_at": "2026-01-01T12:00:00.000Z"
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = OidcTrust(
            accountId: "biz_xxxxxxxxxxxxxx",
            assumableRoleIds: [
                "aurl_xxxxxxxxxxxxxx"
            ],
            audience: "https://api.whop.com",
            claimConditions: [
                OidcTrustClaimCondition(
                    claim: "environment",
                    match: OidcTrustClaimConditionMatch.exact,
                    values: [
                        "staging"
                    ]
                )
            ],
            createdAt: "2026-01-01T12:00:00.000Z",
            id: "oidct_xxxxxxxxxxxxxx",
            ipAllowlist: Nullable<[String]>.value([
                "198.51.100.0/24"
            ]),
            issuer: "https://token.actions.githubusercontent.com",
            name: Nullable<String>.value("Renamed CI"),
            subjectPatterns: [
                OidcTrustSubjectPattern(
                    match: OidcTrustSubjectPatternMatch.exact,
                    value: "repo:shinetime/deploy:ref:refs/heads/main"
                )
            ],
            updatedAt: "2026-01-01T12:00:00.000Z"
        )
        let response = try await client.oidcTrusts.retrieve(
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
                  "account_id": "account_id",
                  "assumable_role_ids": [
                    "assumable_role_ids",
                    "assumable_role_ids"
                  ],
                  "audience": "audience",
                  "claim_conditions": [
                    {
                      "claim": "claim",
                      "match": "exact",
                      "values": [
                        "values",
                        "values"
                      ]
                    },
                    {
                      "claim": "claim",
                      "match": "exact",
                      "values": [
                        "values",
                        "values"
                      ]
                    }
                  ],
                  "created_at": "created_at",
                  "id": "id",
                  "ip_allowlist": [
                    "ip_allowlist",
                    "ip_allowlist"
                  ],
                  "issuer": "issuer",
                  "name": "name",
                  "subject_patterns": [
                    {
                      "match": "exact",
                      "value": "value"
                    },
                    {
                      "match": "exact",
                      "value": "value"
                    }
                  ],
                  "updated_at": "updated_at"
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = OidcTrust(
            accountId: "account_id",
            assumableRoleIds: [
                "assumable_role_ids",
                "assumable_role_ids"
            ],
            audience: "audience",
            claimConditions: [
                OidcTrustClaimCondition(
                    claim: "claim",
                    match: OidcTrustClaimConditionMatch.exact,
                    values: [
                        "values",
                        "values"
                    ]
                ),
                OidcTrustClaimCondition(
                    claim: "claim",
                    match: OidcTrustClaimConditionMatch.exact,
                    values: [
                        "values",
                        "values"
                    ]
                )
            ],
            createdAt: "created_at",
            id: "id",
            ipAllowlist: Nullable<[String]>.value([
                "ip_allowlist",
                "ip_allowlist"
            ]),
            issuer: "issuer",
            name: Nullable<String>.value("name"),
            subjectPatterns: [
                OidcTrustSubjectPattern(
                    match: OidcTrustSubjectPatternMatch.exact,
                    value: "value"
                ),
                OidcTrustSubjectPattern(
                    match: OidcTrustSubjectPatternMatch.exact,
                    value: "value"
                )
            ],
            updatedAt: "updated_at"
        )
        let response = try await client.oidcTrusts.retrieve(
            id: "id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func delete1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "deleted": true,
                  "id": "oidct_xxxxxxxxxxxxxx"
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = DeleteOidcTrustsResponse(
            deleted: true,
            id: "oidct_xxxxxxxxxxxxxx"
        )
        let response = try await client.oidcTrusts.delete(
            id: "id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func delete2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "deleted": true,
                  "id": "id"
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = DeleteOidcTrustsResponse(
            deleted: true,
            id: "id"
        )
        let response = try await client.oidcTrusts.delete(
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
                  "account_id": "biz_xxxxxxxxxxxxxx",
                  "assumable_role_ids": [
                    "aurl_xxxxxxxxxxxxxx"
                  ],
                  "audience": "https://api.whop.com",
                  "claim_conditions": [
                    {
                      "claim": "environment",
                      "match": "exact",
                      "values": [
                        "staging"
                      ]
                    }
                  ],
                  "created_at": "2026-01-01T12:00:00.000Z",
                  "id": "oidct_xxxxxxxxxxxxxx",
                  "ip_allowlist": [
                    "198.51.100.0/24"
                  ],
                  "issuer": "https://token.actions.githubusercontent.com",
                  "name": "Renamed CI",
                  "subject_patterns": [
                    {
                      "match": "exact",
                      "value": "repo:shinetime/deploy:ref:refs/heads/main"
                    }
                  ],
                  "updated_at": "2026-01-01T12:00:00.000Z"
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = OidcTrust(
            accountId: "biz_xxxxxxxxxxxxxx",
            assumableRoleIds: [
                "aurl_xxxxxxxxxxxxxx"
            ],
            audience: "https://api.whop.com",
            claimConditions: [
                OidcTrustClaimCondition(
                    claim: "environment",
                    match: OidcTrustClaimConditionMatch.exact,
                    values: [
                        "staging"
                    ]
                )
            ],
            createdAt: "2026-01-01T12:00:00.000Z",
            id: "oidct_xxxxxxxxxxxxxx",
            ipAllowlist: Nullable<[String]>.value([
                "198.51.100.0/24"
            ]),
            issuer: "https://token.actions.githubusercontent.com",
            name: Nullable<String>.value("Renamed CI"),
            subjectPatterns: [
                OidcTrustSubjectPattern(
                    match: OidcTrustSubjectPatternMatch.exact,
                    value: "repo:shinetime/deploy:ref:refs/heads/main"
                )
            ],
            updatedAt: "2026-01-01T12:00:00.000Z"
        )
        let response = try await client.oidcTrusts.update(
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
                  "account_id": "account_id",
                  "assumable_role_ids": [
                    "assumable_role_ids",
                    "assumable_role_ids"
                  ],
                  "audience": "audience",
                  "claim_conditions": [
                    {
                      "claim": "claim",
                      "match": "exact",
                      "values": [
                        "values",
                        "values"
                      ]
                    },
                    {
                      "claim": "claim",
                      "match": "exact",
                      "values": [
                        "values",
                        "values"
                      ]
                    }
                  ],
                  "created_at": "created_at",
                  "id": "id",
                  "ip_allowlist": [
                    "ip_allowlist",
                    "ip_allowlist"
                  ],
                  "issuer": "issuer",
                  "name": "name",
                  "subject_patterns": [
                    {
                      "match": "exact",
                      "value": "value"
                    },
                    {
                      "match": "exact",
                      "value": "value"
                    }
                  ],
                  "updated_at": "updated_at"
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = OidcTrust(
            accountId: "account_id",
            assumableRoleIds: [
                "assumable_role_ids",
                "assumable_role_ids"
            ],
            audience: "audience",
            claimConditions: [
                OidcTrustClaimCondition(
                    claim: "claim",
                    match: OidcTrustClaimConditionMatch.exact,
                    values: [
                        "values",
                        "values"
                    ]
                ),
                OidcTrustClaimCondition(
                    claim: "claim",
                    match: OidcTrustClaimConditionMatch.exact,
                    values: [
                        "values",
                        "values"
                    ]
                )
            ],
            createdAt: "created_at",
            id: "id",
            ipAllowlist: Nullable<[String]>.value([
                "ip_allowlist",
                "ip_allowlist"
            ]),
            issuer: "issuer",
            name: Nullable<String>.value("name"),
            subjectPatterns: [
                OidcTrustSubjectPattern(
                    match: OidcTrustSubjectPatternMatch.exact,
                    value: "value"
                ),
                OidcTrustSubjectPattern(
                    match: OidcTrustSubjectPatternMatch.exact,
                    value: "value"
                )
            ],
            updatedAt: "updated_at"
        )
        let response = try await client.oidcTrusts.update(
            id: "id",
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }
}
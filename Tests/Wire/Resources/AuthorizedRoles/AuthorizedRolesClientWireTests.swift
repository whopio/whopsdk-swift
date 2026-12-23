import Foundation
import Testing
import WhopSDK

@Suite("AuthorizedRolesClient Wire Tests") struct AuthorizedRolesClientWireTests {
    @Test func list1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "data": [
                    {
                      "account_id": "biz_xxxxxxxxxxxxxx",
                      "created_at": "2026-01-01T12:00:00.000Z",
                      "id": "aurl_xxxxxxxxxxxxxx",
                      "name": "escalations",
                      "permissions": {
                        "statements": [
                          {
                            "actions": [
                              "*"
                            ],
                            "grant": true,
                            "resources": [
                              "biz_xxxxxxxxxxxxxx"
                            ]
                          }
                        ],
                        "system_role": null
                      },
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
        let expectedResponse = ListAuthorizedRolesResponse(
            data: [
                AuthorizedRole(
                    accountId: "biz_xxxxxxxxxxxxxx",
                    createdAt: "2026-01-01T12:00:00.000Z",
                    id: "aurl_xxxxxxxxxxxxxx",
                    name: "escalations",
                    permissions: AuthorizedRolePermissions(
                        statements: [
                            PermissionStatement(
                                actions: [
                                    "*"
                                ],
                                grant: true,
                                resources: [
                                    "biz_xxxxxxxxxxxxxx"
                                ]
                            )
                        ],
                        systemRole: .null
                    ),
                    updatedAt: "2026-01-01T12:00:00.000Z"
                )
            ],
            pageInfo: ListAuthorizedRolesResponsePageInfo(
                endCursor: Nullable<String>.value("end_cursor"),
                hasNextPage: false,
                hasPreviousPage: false,
                startCursor: Nullable<String>.value("WyJjdXJzb3IiLDFd")
            )
        )
        let response = try await client.authorizedRoles.list(requestOptions: RequestOptions(additionalHeaders: stub.headers))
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
                      "created_at": "created_at",
                      "id": "id",
                      "name": "name",
                      "permissions": {
                        "statements": [
                          {
                            "actions": [
                              "actions",
                              "actions"
                            ],
                            "grant": true,
                            "resources": [
                              "resources",
                              "resources"
                            ]
                          },
                          {
                            "actions": [
                              "actions",
                              "actions"
                            ],
                            "grant": true,
                            "resources": [
                              "resources",
                              "resources"
                            ]
                          }
                        ],
                        "system_role": "owner"
                      },
                      "updated_at": "updated_at"
                    },
                    {
                      "account_id": "account_id",
                      "created_at": "created_at",
                      "id": "id",
                      "name": "name",
                      "permissions": {
                        "statements": [
                          {
                            "actions": [
                              "actions",
                              "actions"
                            ],
                            "grant": true,
                            "resources": [
                              "resources",
                              "resources"
                            ]
                          },
                          {
                            "actions": [
                              "actions",
                              "actions"
                            ],
                            "grant": true,
                            "resources": [
                              "resources",
                              "resources"
                            ]
                          }
                        ],
                        "system_role": "owner"
                      },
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
        let expectedResponse = ListAuthorizedRolesResponse(
            data: [
                AuthorizedRole(
                    accountId: "account_id",
                    createdAt: "created_at",
                    id: "id",
                    name: "name",
                    permissions: AuthorizedRolePermissions(
                        statements: [
                            PermissionStatement(
                                actions: [
                                    "actions",
                                    "actions"
                                ],
                                grant: true,
                                resources: [
                                    "resources",
                                    "resources"
                                ]
                            ),
                            PermissionStatement(
                                actions: [
                                    "actions",
                                    "actions"
                                ],
                                grant: true,
                                resources: [
                                    "resources",
                                    "resources"
                                ]
                            )
                        ],
                        systemRole: Nullable<AuthorizedRolePermissionsSystemRole>.value(AuthorizedRolePermissionsSystemRole.owner)
                    ),
                    updatedAt: "updated_at"
                ),
                AuthorizedRole(
                    accountId: "account_id",
                    createdAt: "created_at",
                    id: "id",
                    name: "name",
                    permissions: AuthorizedRolePermissions(
                        statements: [
                            PermissionStatement(
                                actions: [
                                    "actions",
                                    "actions"
                                ],
                                grant: true,
                                resources: [
                                    "resources",
                                    "resources"
                                ]
                            ),
                            PermissionStatement(
                                actions: [
                                    "actions",
                                    "actions"
                                ],
                                grant: true,
                                resources: [
                                    "resources",
                                    "resources"
                                ]
                            )
                        ],
                        systemRole: Nullable<AuthorizedRolePermissionsSystemRole>.value(AuthorizedRolePermissionsSystemRole.owner)
                    ),
                    updatedAt: "updated_at"
                )
            ],
            pageInfo: ListAuthorizedRolesResponsePageInfo(
                endCursor: Nullable<String>.value("end_cursor"),
                hasNextPage: true,
                hasPreviousPage: true,
                startCursor: Nullable<String>.value("start_cursor")
            )
        )
        let response = try await client.authorizedRoles.list(requestOptions: RequestOptions(additionalHeaders: stub.headers))
        try #require(response == expectedResponse)
    }

    @Test func create1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "account_id": "biz_xxxxxxxxxxxxxx",
                  "created_at": "2026-01-01T12:00:00.000Z",
                  "id": "aurl_xxxxxxxxxxxxxx",
                  "name": "escalations",
                  "permissions": {
                    "statements": [
                      {
                        "actions": [
                          "*"
                        ],
                        "grant": true,
                        "resources": [
                          "biz_xxxxxxxxxxxxxx"
                        ]
                      }
                    ],
                    "system_role": "owner"
                  },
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
        let expectedResponse = AuthorizedRole(
            accountId: "biz_xxxxxxxxxxxxxx",
            createdAt: "2026-01-01T12:00:00.000Z",
            id: "aurl_xxxxxxxxxxxxxx",
            name: "escalations",
            permissions: AuthorizedRolePermissions(
                statements: [
                    PermissionStatement(
                        actions: [
                            "*"
                        ],
                        grant: true,
                        resources: [
                            "biz_xxxxxxxxxxxxxx"
                        ]
                    )
                ],
                systemRole: Nullable<AuthorizedRolePermissionsSystemRole>.value(AuthorizedRolePermissionsSystemRole.owner)
            ),
            updatedAt: "2026-01-01T12:00:00.000Z"
        )
        let response = try await client.authorizedRoles.create(
            request: .init(
                accountId: "biz_xxxxxxxxxxxxxx",
                name: "Support-Lead",
                permissions: CreateAuthorizedRolesRequestPermissions(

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
                  "account_id": "account_id",
                  "created_at": "created_at",
                  "id": "id",
                  "name": "name",
                  "permissions": {
                    "statements": [
                      {
                        "actions": [
                          "actions",
                          "actions"
                        ],
                        "grant": true,
                        "resources": [
                          "resources",
                          "resources"
                        ]
                      },
                      {
                        "actions": [
                          "actions",
                          "actions"
                        ],
                        "grant": true,
                        "resources": [
                          "resources",
                          "resources"
                        ]
                      }
                    ],
                    "system_role": "owner"
                  },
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
        let expectedResponse = AuthorizedRole(
            accountId: "account_id",
            createdAt: "created_at",
            id: "id",
            name: "name",
            permissions: AuthorizedRolePermissions(
                statements: [
                    PermissionStatement(
                        actions: [
                            "actions",
                            "actions"
                        ],
                        grant: true,
                        resources: [
                            "resources",
                            "resources"
                        ]
                    ),
                    PermissionStatement(
                        actions: [
                            "actions",
                            "actions"
                        ],
                        grant: true,
                        resources: [
                            "resources",
                            "resources"
                        ]
                    )
                ],
                systemRole: Nullable<AuthorizedRolePermissionsSystemRole>.value(AuthorizedRolePermissionsSystemRole.owner)
            ),
            updatedAt: "updated_at"
        )
        let response = try await client.authorizedRoles.create(
            request: .init(
                accountId: "account_id",
                name: "name",
                permissions: CreateAuthorizedRolesRequestPermissions(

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
                  "account_id": "biz_xxxxxxxxxxxxxx",
                  "created_at": "2026-01-01T12:00:00.000Z",
                  "id": "aurl_xxxxxxxxxxxxxx",
                  "name": "escalations",
                  "permissions": {
                    "statements": [
                      {
                        "actions": [
                          "*"
                        ],
                        "grant": true,
                        "resources": [
                          "biz_xxxxxxxxxxxxxx"
                        ]
                      }
                    ],
                    "system_role": "owner"
                  },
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
        let expectedResponse = AuthorizedRole(
            accountId: "biz_xxxxxxxxxxxxxx",
            createdAt: "2026-01-01T12:00:00.000Z",
            id: "aurl_xxxxxxxxxxxxxx",
            name: "escalations",
            permissions: AuthorizedRolePermissions(
                statements: [
                    PermissionStatement(
                        actions: [
                            "*"
                        ],
                        grant: true,
                        resources: [
                            "biz_xxxxxxxxxxxxxx"
                        ]
                    )
                ],
                systemRole: Nullable<AuthorizedRolePermissionsSystemRole>.value(AuthorizedRolePermissionsSystemRole.owner)
            ),
            updatedAt: "2026-01-01T12:00:00.000Z"
        )
        let response = try await client.authorizedRoles.retrieve(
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
                  "created_at": "created_at",
                  "id": "id",
                  "name": "name",
                  "permissions": {
                    "statements": [
                      {
                        "actions": [
                          "actions",
                          "actions"
                        ],
                        "grant": true,
                        "resources": [
                          "resources",
                          "resources"
                        ]
                      },
                      {
                        "actions": [
                          "actions",
                          "actions"
                        ],
                        "grant": true,
                        "resources": [
                          "resources",
                          "resources"
                        ]
                      }
                    ],
                    "system_role": "owner"
                  },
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
        let expectedResponse = AuthorizedRole(
            accountId: "account_id",
            createdAt: "created_at",
            id: "id",
            name: "name",
            permissions: AuthorizedRolePermissions(
                statements: [
                    PermissionStatement(
                        actions: [
                            "actions",
                            "actions"
                        ],
                        grant: true,
                        resources: [
                            "resources",
                            "resources"
                        ]
                    ),
                    PermissionStatement(
                        actions: [
                            "actions",
                            "actions"
                        ],
                        grant: true,
                        resources: [
                            "resources",
                            "resources"
                        ]
                    )
                ],
                systemRole: Nullable<AuthorizedRolePermissionsSystemRole>.value(AuthorizedRolePermissionsSystemRole.owner)
            ),
            updatedAt: "updated_at"
        )
        let response = try await client.authorizedRoles.retrieve(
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
                  "id": "aurl_xxxxxxxxxxxxxx"
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = DeleteAuthorizedRolesResponse(
            deleted: true,
            id: "aurl_xxxxxxxxxxxxxx"
        )
        let response = try await client.authorizedRoles.delete(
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
        let expectedResponse = DeleteAuthorizedRolesResponse(
            deleted: true,
            id: "id"
        )
        let response = try await client.authorizedRoles.delete(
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
                  "created_at": "2026-01-01T12:00:00.000Z",
                  "id": "aurl_xxxxxxxxxxxxxx",
                  "name": "escalations",
                  "permissions": {
                    "statements": [
                      {
                        "actions": [
                          "*"
                        ],
                        "grant": true,
                        "resources": [
                          "biz_xxxxxxxxxxxxxx"
                        ]
                      }
                    ],
                    "system_role": "owner"
                  },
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
        let expectedResponse = AuthorizedRole(
            accountId: "biz_xxxxxxxxxxxxxx",
            createdAt: "2026-01-01T12:00:00.000Z",
            id: "aurl_xxxxxxxxxxxxxx",
            name: "escalations",
            permissions: AuthorizedRolePermissions(
                statements: [
                    PermissionStatement(
                        actions: [
                            "*"
                        ],
                        grant: true,
                        resources: [
                            "biz_xxxxxxxxxxxxxx"
                        ]
                    )
                ],
                systemRole: Nullable<AuthorizedRolePermissionsSystemRole>.value(AuthorizedRolePermissionsSystemRole.owner)
            ),
            updatedAt: "2026-01-01T12:00:00.000Z"
        )
        let response = try await client.authorizedRoles.update(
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
                  "created_at": "created_at",
                  "id": "id",
                  "name": "name",
                  "permissions": {
                    "statements": [
                      {
                        "actions": [
                          "actions",
                          "actions"
                        ],
                        "grant": true,
                        "resources": [
                          "resources",
                          "resources"
                        ]
                      },
                      {
                        "actions": [
                          "actions",
                          "actions"
                        ],
                        "grant": true,
                        "resources": [
                          "resources",
                          "resources"
                        ]
                      }
                    ],
                    "system_role": "owner"
                  },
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
        let expectedResponse = AuthorizedRole(
            accountId: "account_id",
            createdAt: "created_at",
            id: "id",
            name: "name",
            permissions: AuthorizedRolePermissions(
                statements: [
                    PermissionStatement(
                        actions: [
                            "actions",
                            "actions"
                        ],
                        grant: true,
                        resources: [
                            "resources",
                            "resources"
                        ]
                    ),
                    PermissionStatement(
                        actions: [
                            "actions",
                            "actions"
                        ],
                        grant: true,
                        resources: [
                            "resources",
                            "resources"
                        ]
                    )
                ],
                systemRole: Nullable<AuthorizedRolePermissionsSystemRole>.value(AuthorizedRolePermissionsSystemRole.owner)
            ),
            updatedAt: "updated_at"
        )
        let response = try await client.authorizedRoles.update(
            id: "id",
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }
}
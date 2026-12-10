import Foundation
import Testing
import WhopSDK

@Suite("ExternalAccountsClient Wire Tests") struct ExternalAccountsClientWireTests {
    @Test func list1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "data": [
                    {
                      "connection_status": "active",
                      "external_id": "creator-id",
                      "id": "sacc_xxxxxxxxxxxxxx",
                      "name": "Shine Time Auto Detailing",
                      "parent_external_account": {
                        "external_id": "555111",
                        "id": "sacc_xxxxxxxxxxxxxx",
                        "name": "Shine Time Auto Detailing",
                        "platform": "x",
                        "profile_picture_url": "https://shinetime.example/logo.png",
                        "username": "shinetimedetailing",
                        "verified": true
                      },
                      "partnership_status": "partnership_status",
                      "platform": "x",
                      "profile_picture_url": "https://shinetime.example/tiktok-profile.png",
                      "scopes": [
                        "advertise"
                      ],
                      "url": "https://tiktok.com/@shinetimedetail",
                      "username": "shinetimedetail",
                      "verified": false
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
        let expectedResponse = ListExternalAccountsResponse(
            data: [
                ExternalAccount(
                    connectionStatus: Nullable<ExternalAccountConnectionStatus>.value(ExternalAccountConnectionStatus.active),
                    externalId: Nullable<String>.value("creator-id"),
                    id: "sacc_xxxxxxxxxxxxxx",
                    name: Nullable<String>.value("Shine Time Auto Detailing"),
                    parentExternalAccount: Nullable<ExternalAccountParent>.value(ExternalAccountParent(
                        externalId: Nullable<String>.value("555111"),
                        id: "sacc_xxxxxxxxxxxxxx",
                        name: Nullable<String>.value("Shine Time Auto Detailing"),
                        platform: ExternalAccountParentPlatform.x,
                        profilePictureUrl: Nullable<String>.value("https://shinetime.example/logo.png"),
                        username: Nullable<String>.value("shinetimedetailing"),
                        verified: true
                    )),
                    partnershipStatus: Nullable<String>.value("partnership_status"),
                    platform: ExternalAccountPlatform.x,
                    profilePictureUrl: Nullable<String>.value("https://shinetime.example/tiktok-profile.png"),
                    scopes: [
                        "advertise"
                    ],
                    url: Nullable<String>.value("https://tiktok.com/@shinetimedetail"),
                    username: Nullable<String>.value("shinetimedetail"),
                    verified: false
                )
            ],
            pageInfo: ListExternalAccountsResponsePageInfo(
                endCursor: Nullable<String>.value("end_cursor"),
                hasNextPage: false,
                hasPreviousPage: false,
                startCursor: Nullable<String>.value("WyJjdXJzb3IiLDFd")
            )
        )
        let response = try await client.externalAccounts.list(requestOptions: RequestOptions(additionalHeaders: stub.headers))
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
                      "connection_status": "active",
                      "external_id": "external_id",
                      "id": "id",
                      "name": "name",
                      "parent_external_account": {
                        "external_id": "external_id",
                        "id": "id",
                        "name": "name",
                        "platform": "x",
                        "profile_picture_url": "profile_picture_url",
                        "username": "username",
                        "verified": true
                      },
                      "partnership_status": "partnership_status",
                      "platform": "x",
                      "profile_picture_url": "profile_picture_url",
                      "scopes": [
                        "scopes",
                        "scopes"
                      ],
                      "url": "url",
                      "username": "username",
                      "verified": true
                    },
                    {
                      "connection_status": "active",
                      "external_id": "external_id",
                      "id": "id",
                      "name": "name",
                      "parent_external_account": {
                        "external_id": "external_id",
                        "id": "id",
                        "name": "name",
                        "platform": "x",
                        "profile_picture_url": "profile_picture_url",
                        "username": "username",
                        "verified": true
                      },
                      "partnership_status": "partnership_status",
                      "platform": "x",
                      "profile_picture_url": "profile_picture_url",
                      "scopes": [
                        "scopes",
                        "scopes"
                      ],
                      "url": "url",
                      "username": "username",
                      "verified": true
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
        let expectedResponse = ListExternalAccountsResponse(
            data: [
                ExternalAccount(
                    connectionStatus: Nullable<ExternalAccountConnectionStatus>.value(ExternalAccountConnectionStatus.active),
                    externalId: Nullable<String>.value("external_id"),
                    id: "id",
                    name: Nullable<String>.value("name"),
                    parentExternalAccount: Nullable<ExternalAccountParent>.value(ExternalAccountParent(
                        externalId: Nullable<String>.value("external_id"),
                        id: "id",
                        name: Nullable<String>.value("name"),
                        platform: ExternalAccountParentPlatform.x,
                        profilePictureUrl: Nullable<String>.value("profile_picture_url"),
                        username: Nullable<String>.value("username"),
                        verified: true
                    )),
                    partnershipStatus: Nullable<String>.value("partnership_status"),
                    platform: ExternalAccountPlatform.x,
                    profilePictureUrl: Nullable<String>.value("profile_picture_url"),
                    scopes: [
                        "scopes",
                        "scopes"
                    ],
                    url: Nullable<String>.value("url"),
                    username: Nullable<String>.value("username"),
                    verified: true
                ),
                ExternalAccount(
                    connectionStatus: Nullable<ExternalAccountConnectionStatus>.value(ExternalAccountConnectionStatus.active),
                    externalId: Nullable<String>.value("external_id"),
                    id: "id",
                    name: Nullable<String>.value("name"),
                    parentExternalAccount: Nullable<ExternalAccountParent>.value(ExternalAccountParent(
                        externalId: Nullable<String>.value("external_id"),
                        id: "id",
                        name: Nullable<String>.value("name"),
                        platform: ExternalAccountParentPlatform.x,
                        profilePictureUrl: Nullable<String>.value("profile_picture_url"),
                        username: Nullable<String>.value("username"),
                        verified: true
                    )),
                    partnershipStatus: Nullable<String>.value("partnership_status"),
                    platform: ExternalAccountPlatform.x,
                    profilePictureUrl: Nullable<String>.value("profile_picture_url"),
                    scopes: [
                        "scopes",
                        "scopes"
                    ],
                    url: Nullable<String>.value("url"),
                    username: Nullable<String>.value("username"),
                    verified: true
                )
            ],
            pageInfo: ListExternalAccountsResponsePageInfo(
                endCursor: Nullable<String>.value("end_cursor"),
                hasNextPage: true,
                hasPreviousPage: true,
                startCursor: Nullable<String>.value("start_cursor")
            )
        )
        let response = try await client.externalAccounts.list(requestOptions: RequestOptions(additionalHeaders: stub.headers))
        try #require(response == expectedResponse)
    }

    @Test func create1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "connection_status": "active",
                  "external_id": "creator-id",
                  "id": "sacc_xxxxxxxxxxxxxx",
                  "name": "Shine Time Auto Detailing",
                  "parent_external_account": {
                    "external_id": "555111",
                    "id": "sacc_xxxxxxxxxxxxxx",
                    "name": "Shine Time Auto Detailing",
                    "platform": "x",
                    "profile_picture_url": "https://shinetime.example/logo.png",
                    "username": "shinetimedetailing",
                    "verified": true
                  },
                  "partnership_status": "partnership_status",
                  "platform": "x",
                  "profile_picture_url": "https://shinetime.example/tiktok-profile.png",
                  "scopes": [
                    "advertise"
                  ],
                  "url": "https://tiktok.com/@shinetimedetail",
                  "username": "shinetimedetail",
                  "verified": false
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = ExternalAccount(
            connectionStatus: Nullable<ExternalAccountConnectionStatus>.value(ExternalAccountConnectionStatus.active),
            externalId: Nullable<String>.value("creator-id"),
            id: "sacc_xxxxxxxxxxxxxx",
            name: Nullable<String>.value("Shine Time Auto Detailing"),
            parentExternalAccount: Nullable<ExternalAccountParent>.value(ExternalAccountParent(
                externalId: Nullable<String>.value("555111"),
                id: "sacc_xxxxxxxxxxxxxx",
                name: Nullable<String>.value("Shine Time Auto Detailing"),
                platform: ExternalAccountParentPlatform.x,
                profilePictureUrl: Nullable<String>.value("https://shinetime.example/logo.png"),
                username: Nullable<String>.value("shinetimedetailing"),
                verified: true
            )),
            partnershipStatus: Nullable<String>.value("partnership_status"),
            platform: ExternalAccountPlatform.x,
            profilePictureUrl: Nullable<String>.value("https://shinetime.example/tiktok-profile.png"),
            scopes: [
                "advertise"
            ],
            url: Nullable<String>.value("https://tiktok.com/@shinetimedetail"),
            username: Nullable<String>.value("shinetimedetail"),
            verified: false
        )
        let response = try await client.externalAccounts.create(
            request: CreateExternalAccountsRequestBody.aimerce(
                CreateAimerceExternalAccount(
                    apiKey: "api_key"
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
                  "connection_status": "active",
                  "external_id": "external_id",
                  "id": "id",
                  "name": "name",
                  "parent_external_account": {
                    "external_id": "external_id",
                    "id": "id",
                    "name": "name",
                    "platform": "x",
                    "profile_picture_url": "profile_picture_url",
                    "username": "username",
                    "verified": true
                  },
                  "partnership_status": "partnership_status",
                  "platform": "x",
                  "profile_picture_url": "profile_picture_url",
                  "scopes": [
                    "scopes",
                    "scopes"
                  ],
                  "url": "url",
                  "username": "username",
                  "verified": true
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = ExternalAccount(
            connectionStatus: Nullable<ExternalAccountConnectionStatus>.value(ExternalAccountConnectionStatus.active),
            externalId: Nullable<String>.value("external_id"),
            id: "id",
            name: Nullable<String>.value("name"),
            parentExternalAccount: Nullable<ExternalAccountParent>.value(ExternalAccountParent(
                externalId: Nullable<String>.value("external_id"),
                id: "id",
                name: Nullable<String>.value("name"),
                platform: ExternalAccountParentPlatform.x,
                profilePictureUrl: Nullable<String>.value("profile_picture_url"),
                username: Nullable<String>.value("username"),
                verified: true
            )),
            partnershipStatus: Nullable<String>.value("partnership_status"),
            platform: ExternalAccountPlatform.x,
            profilePictureUrl: Nullable<String>.value("profile_picture_url"),
            scopes: [
                "scopes",
                "scopes"
            ],
            url: Nullable<String>.value("url"),
            username: Nullable<String>.value("username"),
            verified: true
        )
        let response = try await client.externalAccounts.create(
            request: CreateExternalAccountsRequestBody.aimerce(
                CreateAimerceExternalAccount(
                    apiKey: "api_key"
                )
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func connect1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "authorize_url": "https://marketplace.stripe.com/oauth/v2/authorize"
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = ConnectExternalAccountsResponse(
            authorizeUrl: "https://marketplace.stripe.com/oauth/v2/authorize"
        )
        let response = try await client.externalAccounts.connect(
            request: .init(
                platform: .tiktok,
                redirectUrl: "https://whop.com/dashboard/biz_xxxxxxxxxxxxxx/settings"
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func connect2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "authorize_url": "authorize_url"
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = ConnectExternalAccountsResponse(
            authorizeUrl: "authorize_url"
        )
        let response = try await client.externalAccounts.connect(
            request: .init(
                platform: .tiktok,
                redirectUrl: "redirect_url"
            ),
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
                  "id": "sacc_xxxxxxxxxxxxxx"
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = DeleteExternalAccountsResponse(
            deleted: true,
            id: "sacc_xxxxxxxxxxxxxx"
        )
        let response = try await client.externalAccounts.delete(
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
        let expectedResponse = DeleteExternalAccountsResponse(
            deleted: true,
            id: "id"
        )
        let response = try await client.externalAccounts.delete(
            id: "id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func refresh1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "connection_status": "active",
                  "external_id": "creator-id",
                  "id": "sacc_xxxxxxxxxxxxxx",
                  "name": "Shine Time Auto Detailing",
                  "parent_external_account": {
                    "external_id": "555111",
                    "id": "sacc_xxxxxxxxxxxxxx",
                    "name": "Shine Time Auto Detailing",
                    "platform": "x",
                    "profile_picture_url": "https://shinetime.example/logo.png",
                    "username": "shinetimedetailing",
                    "verified": true
                  },
                  "partnership_status": "partnership_status",
                  "platform": "x",
                  "profile_picture_url": "https://shinetime.example/tiktok-profile.png",
                  "scopes": [
                    "advertise"
                  ],
                  "url": "https://tiktok.com/@shinetimedetail",
                  "username": "shinetimedetail",
                  "verified": false
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = ExternalAccount(
            connectionStatus: Nullable<ExternalAccountConnectionStatus>.value(ExternalAccountConnectionStatus.active),
            externalId: Nullable<String>.value("creator-id"),
            id: "sacc_xxxxxxxxxxxxxx",
            name: Nullable<String>.value("Shine Time Auto Detailing"),
            parentExternalAccount: Nullable<ExternalAccountParent>.value(ExternalAccountParent(
                externalId: Nullable<String>.value("555111"),
                id: "sacc_xxxxxxxxxxxxxx",
                name: Nullable<String>.value("Shine Time Auto Detailing"),
                platform: ExternalAccountParentPlatform.x,
                profilePictureUrl: Nullable<String>.value("https://shinetime.example/logo.png"),
                username: Nullable<String>.value("shinetimedetailing"),
                verified: true
            )),
            partnershipStatus: Nullable<String>.value("partnership_status"),
            platform: ExternalAccountPlatform.x,
            profilePictureUrl: Nullable<String>.value("https://shinetime.example/tiktok-profile.png"),
            scopes: [
                "advertise"
            ],
            url: Nullable<String>.value("https://tiktok.com/@shinetimedetail"),
            username: Nullable<String>.value("shinetimedetail"),
            verified: false
        )
        let response = try await client.externalAccounts.refresh(
            id: "id",
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func refresh2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "connection_status": "active",
                  "external_id": "external_id",
                  "id": "id",
                  "name": "name",
                  "parent_external_account": {
                    "external_id": "external_id",
                    "id": "id",
                    "name": "name",
                    "platform": "x",
                    "profile_picture_url": "profile_picture_url",
                    "username": "username",
                    "verified": true
                  },
                  "partnership_status": "partnership_status",
                  "platform": "x",
                  "profile_picture_url": "profile_picture_url",
                  "scopes": [
                    "scopes",
                    "scopes"
                  ],
                  "url": "url",
                  "username": "username",
                  "verified": true
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = ExternalAccount(
            connectionStatus: Nullable<ExternalAccountConnectionStatus>.value(ExternalAccountConnectionStatus.active),
            externalId: Nullable<String>.value("external_id"),
            id: "id",
            name: Nullable<String>.value("name"),
            parentExternalAccount: Nullable<ExternalAccountParent>.value(ExternalAccountParent(
                externalId: Nullable<String>.value("external_id"),
                id: "id",
                name: Nullable<String>.value("name"),
                platform: ExternalAccountParentPlatform.x,
                profilePictureUrl: Nullable<String>.value("profile_picture_url"),
                username: Nullable<String>.value("username"),
                verified: true
            )),
            partnershipStatus: Nullable<String>.value("partnership_status"),
            platform: ExternalAccountPlatform.x,
            profilePictureUrl: Nullable<String>.value("profile_picture_url"),
            scopes: [
                "scopes",
                "scopes"
            ],
            url: Nullable<String>.value("url"),
            username: Nullable<String>.value("username"),
            verified: true
        )
        let response = try await client.externalAccounts.refresh(
            id: "id",
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }
}
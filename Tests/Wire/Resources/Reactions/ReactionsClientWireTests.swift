import Foundation
import Testing
import WhopSDK

@Suite("ReactionsClient Wire Tests") struct ReactionsClientWireTests {
    @Test func list1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "data": [
                    {
                      "emoji": ":heart:",
                      "id": "reac_xxxxxxxxxxxxxxxxxxxxxx",
                      "resource_id": "resource_id",
                      "user": {
                        "id": "user_xxxxxxxxxxxxx",
                        "name": "Marcus Webb",
                        "username": "marcuswebb"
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
        let expectedResponse = ListReactionsResponse(
            data: [
                ReactionListItem(
                    emoji: Nullable<String>.value(":heart:"),
                    id: "reac_xxxxxxxxxxxxxxxxxxxxxx",
                    resourceId: "resource_id",
                    user: ReactionListItemUser(
                        id: "user_xxxxxxxxxxxxx",
                        name: Nullable<String>.value("Marcus Webb"),
                        username: "marcuswebb"
                    )
                )
            ],
            pageInfo: PageInfo(
                endCursor: Nullable<String>.value("end_cursor"),
                hasNextPage: true,
                hasPreviousPage: true,
                startCursor: Nullable<String>.value("start_cursor")
            )
        )
        let response = try await client.reactions.list(
            first: 42,
            last: 42,
            resourceId: "resource_id",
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
                      "emoji": "emoji",
                      "id": "id",
                      "resource_id": "resource_id",
                      "user": {
                        "id": "id",
                        "name": "name",
                        "username": "username"
                      }
                    },
                    {
                      "emoji": "emoji",
                      "id": "id",
                      "resource_id": "resource_id",
                      "user": {
                        "id": "id",
                        "name": "name",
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
        let expectedResponse = ListReactionsResponse(
            data: [
                ReactionListItem(
                    emoji: Nullable<String>.value("emoji"),
                    id: "id",
                    resourceId: "resource_id",
                    user: ReactionListItemUser(
                        id: "id",
                        name: Nullable<String>.value("name"),
                        username: "username"
                    )
                ),
                ReactionListItem(
                    emoji: Nullable<String>.value("emoji"),
                    id: "id",
                    resourceId: "resource_id",
                    user: ReactionListItemUser(
                        id: "id",
                        name: Nullable<String>.value("name"),
                        username: "username"
                    )
                )
            ],
            pageInfo: PageInfo(
                endCursor: Nullable<String>.value("end_cursor"),
                hasNextPage: true,
                hasPreviousPage: true,
                startCursor: Nullable<String>.value("start_cursor")
            )
        )
        let response = try await client.reactions.list(
            resourceId: "resource_id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func create1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "emoji": ":heart:",
                  "id": "reac_xxxxxxxxxxxxxxxxxxxxxx",
                  "resource_id": "resource_id",
                  "user": {
                    "id": "user_xxxxxxxxxxxxx",
                    "name": "Marcus Webb",
                    "username": "marcuswebb"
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
        let expectedResponse = Reaction(
            emoji: Nullable<String>.value(":heart:"),
            id: "reac_xxxxxxxxxxxxxxxxxxxxxx",
            resourceId: "resource_id",
            user: ReactionUser(
                id: "user_xxxxxxxxxxxxx",
                name: Nullable<String>.value("Marcus Webb"),
                username: "marcuswebb"
            )
        )
        let response = try await client.reactions.create(
            request: .init(resourceId: "resource_id"),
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
                  "emoji": "emoji",
                  "id": "id",
                  "resource_id": "resource_id",
                  "user": {
                    "id": "id",
                    "name": "name",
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
        let expectedResponse = Reaction(
            emoji: Nullable<String>.value("emoji"),
            id: "id",
            resourceId: "resource_id",
            user: ReactionUser(
                id: "id",
                name: Nullable<String>.value("name"),
                username: "username"
            )
        )
        let response = try await client.reactions.create(
            request: .init(resourceId: "resource_id"),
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
                  "emoji": ":heart:",
                  "id": "reac_xxxxxxxxxxxxxxxxxxxxxx",
                  "resource_id": "resource_id",
                  "user": {
                    "id": "user_xxxxxxxxxxxxx",
                    "name": "Marcus Webb",
                    "username": "marcuswebb"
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
        let expectedResponse = Reaction(
            emoji: Nullable<String>.value(":heart:"),
            id: "reac_xxxxxxxxxxxxxxxxxxxxxx",
            resourceId: "resource_id",
            user: ReactionUser(
                id: "user_xxxxxxxxxxxxx",
                name: Nullable<String>.value("Marcus Webb"),
                username: "marcuswebb"
            )
        )
        let response = try await client.reactions.retrieve(
            id: "reac_xxxxxxxxxxxxxxxxxxxxxx",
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
                  "emoji": "emoji",
                  "id": "id",
                  "resource_id": "resource_id",
                  "user": {
                    "id": "id",
                    "name": "name",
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
        let expectedResponse = Reaction(
            emoji: Nullable<String>.value("emoji"),
            id: "id",
            resourceId: "resource_id",
            user: ReactionUser(
                id: "id",
                name: Nullable<String>.value("name"),
                username: "username"
            )
        )
        let response = try await client.reactions.retrieve(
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
                true
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = true
        let response = try await client.reactions.delete(
            id: "reac_xxxxxxxxxxxxxxxxxxxxxx",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func delete2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                true
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = true
        let response = try await client.reactions.delete(
            id: "id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }
}
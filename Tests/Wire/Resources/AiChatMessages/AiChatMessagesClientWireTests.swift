import Foundation
import Testing
import WhopSDK

@Suite("AiChatMessagesClient Wire Tests") struct AiChatMessagesClientWireTests {
    @Test func list1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "data": [
                    {
                      "ai_chat_id": "aich_xxxxxxxxxxxxxx",
                      "created_at": "2026-01-01T12:00:00.000Z",
                      "id": "msg_1",
                      "role": "user",
                      "text": "Cancel both my subscriptions"
                    }
                  ],
                  "page_info": {
                    "end_cursor": "end_cursor",
                    "has_next_page": false,
                    "has_previous_page": false,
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
        let expectedResponse = ListAiChatMessagesResponse(
            data: [
                AiChatMessage(
                    aiChatId: "aich_xxxxxxxxxxxxxx",
                    createdAt: "2026-01-01T12:00:00.000Z",
                    id: "msg_1",
                    role: AiChatMessageRole.user,
                    text: Nullable<String>.value("Cancel both my subscriptions")
                )
            ],
            pageInfo: ListAiChatMessagesResponsePageInfo(
                endCursor: Nullable<String>.value("end_cursor"),
                hasNextPage: false,
                hasPreviousPage: false,
                startCursor: Nullable<String>.value("start_cursor")
            )
        )
        let response = try await client.aiChatMessages.list(
            aiChatId: "ai_chat_id",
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
                      "ai_chat_id": "ai_chat_id",
                      "created_at": "created_at",
                      "id": "id",
                      "role": "user",
                      "text": "text"
                    },
                    {
                      "ai_chat_id": "ai_chat_id",
                      "created_at": "created_at",
                      "id": "id",
                      "role": "user",
                      "text": "text"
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
        let expectedResponse = ListAiChatMessagesResponse(
            data: [
                AiChatMessage(
                    aiChatId: "ai_chat_id",
                    createdAt: "created_at",
                    id: "id",
                    role: AiChatMessageRole.user,
                    text: Nullable<String>.value("text")
                ),
                AiChatMessage(
                    aiChatId: "ai_chat_id",
                    createdAt: "created_at",
                    id: "id",
                    role: AiChatMessageRole.user,
                    text: Nullable<String>.value("text")
                )
            ],
            pageInfo: ListAiChatMessagesResponsePageInfo(
                endCursor: Nullable<String>.value("end_cursor"),
                hasNextPage: true,
                hasPreviousPage: true,
                startCursor: Nullable<String>.value("start_cursor")
            )
        )
        let response = try await client.aiChatMessages.list(
            aiChatId: "ai_chat_id",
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
                  "ai_chat_id": "aich_xxxxxxxxxxxxxx",
                  "created_at": "2026-01-01T12:00:00.000Z",
                  "id": "msg_1",
                  "role": "user",
                  "text": "Cancel both my subscriptions"
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = AiChatMessage(
            aiChatId: "aich_xxxxxxxxxxxxxx",
            createdAt: "2026-01-01T12:00:00.000Z",
            id: "msg_1",
            role: AiChatMessageRole.user,
            text: Nullable<String>.value("Cancel both my subscriptions")
        )
        let response = try await client.aiChatMessages.create(
            request: .init(
                aiChatId: "aich_xxxxxxxxxxxxxx",
                text: "Can you check my payout status?"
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
                  "ai_chat_id": "ai_chat_id",
                  "created_at": "created_at",
                  "id": "id",
                  "role": "user",
                  "text": "text"
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = AiChatMessage(
            aiChatId: "ai_chat_id",
            createdAt: "created_at",
            id: "id",
            role: AiChatMessageRole.user,
            text: Nullable<String>.value("text")
        )
        let response = try await client.aiChatMessages.create(
            request: .init(
                aiChatId: "ai_chat_id",
                text: "x"
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }
}
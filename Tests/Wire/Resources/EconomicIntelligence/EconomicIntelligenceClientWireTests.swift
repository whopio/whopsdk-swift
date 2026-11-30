import Foundation
import Testing
import WhopSDK

@Suite("EconomicIntelligenceClient Wire Tests") struct EconomicIntelligenceClientWireTests {
    @Test func list1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "data": [
                    {
                      "account_id": "biz_xxxxxxxxxxxxxx",
                      "action_type": "improve_landing_page",
                      "created_at": "2026-01-01T12:00:00.000Z",
                      "executed_at": "executed_at",
                      "id": "reca_xxxxxxxxxxxxxx",
                      "reasoning": "Capped 9 of 14 days.",
                      "result_url": "result_url",
                      "run_by_user_id": "user_xxxxxxxxxxxxxx",
                      "run_ended_at": "2026-01-01T12:00:00.000Z",
                      "run_started_at": "2026-01-01T12:00:00.000Z",
                      "status": "queued",
                      "superseded_at": "2026-01-01T12:00:00.000Z",
                      "title": "Move $180 from 3 dead ad groups into BATCH#3, +1.7x return"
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
        let expectedResponse = ListEconomicIntelligenceResponse(
            data: [
                EconomicIntelligence(
                    accountId: "biz_xxxxxxxxxxxxxx",
                    actionType: Nullable<String>.value("improve_landing_page"),
                    createdAt: "2026-01-01T12:00:00.000Z",
                    executedAt: Nullable<String>.value("executed_at"),
                    id: "reca_xxxxxxxxxxxxxx",
                    reasoning: Nullable<String>.value("Capped 9 of 14 days."),
                    resultUrl: Nullable<String>.value("result_url"),
                    runByUserId: Nullable<String>.value("user_xxxxxxxxxxxxxx"),
                    runEndedAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
                    runStartedAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
                    status: EconomicIntelligenceStatus.queued,
                    supersededAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
                    title: Nullable<String>.value("Move $180 from 3 dead ad groups into BATCH#3, +1.7x return")
                )
            ],
            pageInfo: ListEconomicIntelligenceResponsePageInfo(
                endCursor: Nullable<String>.value("end_cursor"),
                hasNextPage: false,
                hasPreviousPage: false,
                startCursor: Nullable<String>.value("WyJjdXJzb3IiLDFd")
            )
        )
        let response = try await client.economicIntelligence.list(requestOptions: RequestOptions(additionalHeaders: stub.headers))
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
                      "action_type": "action_type",
                      "created_at": "created_at",
                      "executed_at": "executed_at",
                      "id": "id",
                      "reasoning": "reasoning",
                      "result_url": "result_url",
                      "run_by_user_id": "run_by_user_id",
                      "run_ended_at": "run_ended_at",
                      "run_started_at": "run_started_at",
                      "status": "queued",
                      "superseded_at": "superseded_at",
                      "title": "title"
                    },
                    {
                      "account_id": "account_id",
                      "action_type": "action_type",
                      "created_at": "created_at",
                      "executed_at": "executed_at",
                      "id": "id",
                      "reasoning": "reasoning",
                      "result_url": "result_url",
                      "run_by_user_id": "run_by_user_id",
                      "run_ended_at": "run_ended_at",
                      "run_started_at": "run_started_at",
                      "status": "queued",
                      "superseded_at": "superseded_at",
                      "title": "title"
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
        let expectedResponse = ListEconomicIntelligenceResponse(
            data: [
                EconomicIntelligence(
                    accountId: "account_id",
                    actionType: Nullable<String>.value("action_type"),
                    createdAt: "created_at",
                    executedAt: Nullable<String>.value("executed_at"),
                    id: "id",
                    reasoning: Nullable<String>.value("reasoning"),
                    resultUrl: Nullable<String>.value("result_url"),
                    runByUserId: Nullable<String>.value("run_by_user_id"),
                    runEndedAt: Nullable<String>.value("run_ended_at"),
                    runStartedAt: Nullable<String>.value("run_started_at"),
                    status: EconomicIntelligenceStatus.queued,
                    supersededAt: Nullable<String>.value("superseded_at"),
                    title: Nullable<String>.value("title")
                ),
                EconomicIntelligence(
                    accountId: "account_id",
                    actionType: Nullable<String>.value("action_type"),
                    createdAt: "created_at",
                    executedAt: Nullable<String>.value("executed_at"),
                    id: "id",
                    reasoning: Nullable<String>.value("reasoning"),
                    resultUrl: Nullable<String>.value("result_url"),
                    runByUserId: Nullable<String>.value("run_by_user_id"),
                    runEndedAt: Nullable<String>.value("run_ended_at"),
                    runStartedAt: Nullable<String>.value("run_started_at"),
                    status: EconomicIntelligenceStatus.queued,
                    supersededAt: Nullable<String>.value("superseded_at"),
                    title: Nullable<String>.value("title")
                )
            ],
            pageInfo: ListEconomicIntelligenceResponsePageInfo(
                endCursor: Nullable<String>.value("end_cursor"),
                hasNextPage: true,
                hasPreviousPage: true,
                startCursor: Nullable<String>.value("start_cursor")
            )
        )
        let response = try await client.economicIntelligence.list(requestOptions: RequestOptions(additionalHeaders: stub.headers))
        try #require(response == expectedResponse)
    }

    @Test func update1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "account_id": "biz_xxxxxxxxxxxxxx",
                  "action_type": "improve_landing_page",
                  "created_at": "2026-01-01T12:00:00.000Z",
                  "executed_at": "executed_at",
                  "id": "reca_xxxxxxxxxxxxxx",
                  "reasoning": "Capped 9 of 14 days.",
                  "result_url": "result_url",
                  "run_by_user_id": "user_xxxxxxxxxxxxxx",
                  "run_ended_at": "2026-01-01T12:00:00.000Z",
                  "run_started_at": "2026-01-01T12:00:00.000Z",
                  "status": "queued",
                  "superseded_at": "2026-01-01T12:00:00.000Z",
                  "title": "Move $180 from 3 dead ad groups into BATCH#3, +1.7x return"
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = EconomicIntelligence(
            accountId: "biz_xxxxxxxxxxxxxx",
            actionType: Nullable<String>.value("improve_landing_page"),
            createdAt: "2026-01-01T12:00:00.000Z",
            executedAt: Nullable<String>.value("executed_at"),
            id: "reca_xxxxxxxxxxxxxx",
            reasoning: Nullable<String>.value("Capped 9 of 14 days."),
            resultUrl: Nullable<String>.value("result_url"),
            runByUserId: Nullable<String>.value("user_xxxxxxxxxxxxxx"),
            runEndedAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            runStartedAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            status: EconomicIntelligenceStatus.queued,
            supersededAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            title: Nullable<String>.value("Move $180 from 3 dead ad groups into BATCH#3, +1.7x return")
        )
        let response = try await client.economicIntelligence.update(
            id: "id",
            request: .init(status: .superseded),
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
                  "action_type": "action_type",
                  "created_at": "created_at",
                  "executed_at": "executed_at",
                  "id": "id",
                  "reasoning": "reasoning",
                  "result_url": "result_url",
                  "run_by_user_id": "run_by_user_id",
                  "run_ended_at": "run_ended_at",
                  "run_started_at": "run_started_at",
                  "status": "queued",
                  "superseded_at": "superseded_at",
                  "title": "title"
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = EconomicIntelligence(
            accountId: "account_id",
            actionType: Nullable<String>.value("action_type"),
            createdAt: "created_at",
            executedAt: Nullable<String>.value("executed_at"),
            id: "id",
            reasoning: Nullable<String>.value("reasoning"),
            resultUrl: Nullable<String>.value("result_url"),
            runByUserId: Nullable<String>.value("run_by_user_id"),
            runEndedAt: Nullable<String>.value("run_ended_at"),
            runStartedAt: Nullable<String>.value("run_started_at"),
            status: EconomicIntelligenceStatus.queued,
            supersededAt: Nullable<String>.value("superseded_at"),
            title: Nullable<String>.value("title")
        )
        let response = try await client.economicIntelligence.update(
            id: "id",
            request: .init(status: .superseded),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }
}
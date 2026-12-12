import Foundation
import Testing
import WhopSDK

@Suite("ResourcesClient Wire Tests") struct ResourcesClientWireTests {
    @Test func list1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "data": [
                    {
                      "external_id": "C1",
                      "name": "acme-support",
                      "shared": true,
                      "type": "chat"
                    }
                  ],
                  "page_info": {
                    "end_cursor": null,
                    "has_next_page": false,
                    "has_previous_page": true,
                    "start_cursor": null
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
        let expectedResponse = ListResourcesResponse(
            data: [
                ExternalAccountResource(
                    externalId: "C1",
                    name: Nullable<String>.value("acme-support"),
                    shared: Nullable<Bool>.value(true),
                    type: ExternalAccountResourceType.chat
                )
            ],
            pageInfo: [
                "end_cursor": JSONValue.value, 
                "has_next_page": JSONValue.bool(false), 
                "has_previous_page": JSONValue.bool(true), 
                "start_cursor": JSONValue.value
            ]
        )
        let response = try await client.externalAccounts.resources.list(
            id: "id",
            accountId: "account_id",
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
                      "external_id": "external_id",
                      "name": "name",
                      "shared": true,
                      "type": "chat"
                    },
                    {
                      "external_id": "external_id",
                      "name": "name",
                      "shared": true,
                      "type": "chat"
                    }
                  ],
                  "page_info": {
                    "page_info": {
                      "key": "value"
                    }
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
        let expectedResponse = ListResourcesResponse(
            data: [
                ExternalAccountResource(
                    externalId: "external_id",
                    name: Nullable<String>.value("name"),
                    shared: Nullable<Bool>.value(true),
                    type: ExternalAccountResourceType.chat
                ),
                ExternalAccountResource(
                    externalId: "external_id",
                    name: Nullable<String>.value("name"),
                    shared: Nullable<Bool>.value(true),
                    type: ExternalAccountResourceType.chat
                )
            ],
            pageInfo: [
                "page_info": JSONValue.object(
                    [
                        "key": JSONValue.string("value")
                    ]
                )
            ]
        )
        let response = try await client.externalAccounts.resources.list(
            id: "id",
            accountId: "account_id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }
}
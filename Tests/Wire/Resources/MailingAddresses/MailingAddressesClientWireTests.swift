import Foundation
import Testing
import WhopSDK

@Suite("MailingAddressesClient Wire Tests") struct MailingAddressesClientWireTests {
    @Test func list1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "data": [
                    {
                      "city": "New York",
                      "country": "US",
                      "created_at": "2026-01-01T12:00:00.000Z",
                      "id": "ma_xxxxxxxxxxxxxx",
                      "line1": "123 Main St",
                      "line2": "Apt 3",
                      "name": "Marcus Webb",
                      "phone": "+xxxxxxxxxxx",
                      "postal_code": "10001",
                      "state": "NY",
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
        let expectedResponse = ListMailingAddressesResponse(
            data: [
                MailingAddress(
                    city: Nullable<String>.value("New York"),
                    country: Nullable<String>.value("US"),
                    createdAt: "2026-01-01T12:00:00.000Z",
                    id: "ma_xxxxxxxxxxxxxx",
                    line1: Nullable<String>.value("123 Main St"),
                    line2: Nullable<String>.value("Apt 3"),
                    name: Nullable<String>.value("Marcus Webb"),
                    phone: Nullable<String>.value("+xxxxxxxxxxx"),
                    postalCode: Nullable<String>.value("10001"),
                    state: Nullable<String>.value("NY"),
                    updatedAt: "2026-01-01T12:00:00.000Z"
                )
            ],
            pageInfo: ListMailingAddressesResponsePageInfo(
                endCursor: Nullable<String>.value("end_cursor"),
                hasNextPage: false,
                hasPreviousPage: false,
                startCursor: Nullable<String>.value("WyJjdXJzb3IiLDFd")
            )
        )
        let response = try await client.mailingAddresses.list(requestOptions: RequestOptions(additionalHeaders: stub.headers))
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
                      "city": "city",
                      "country": "country",
                      "created_at": "created_at",
                      "id": "id",
                      "line1": "line1",
                      "line2": "line2",
                      "name": "name",
                      "phone": "phone",
                      "postal_code": "postal_code",
                      "state": "state",
                      "updated_at": "updated_at"
                    },
                    {
                      "city": "city",
                      "country": "country",
                      "created_at": "created_at",
                      "id": "id",
                      "line1": "line1",
                      "line2": "line2",
                      "name": "name",
                      "phone": "phone",
                      "postal_code": "postal_code",
                      "state": "state",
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
        let expectedResponse = ListMailingAddressesResponse(
            data: [
                MailingAddress(
                    city: Nullable<String>.value("city"),
                    country: Nullable<String>.value("country"),
                    createdAt: "created_at",
                    id: "id",
                    line1: Nullable<String>.value("line1"),
                    line2: Nullable<String>.value("line2"),
                    name: Nullable<String>.value("name"),
                    phone: Nullable<String>.value("phone"),
                    postalCode: Nullable<String>.value("postal_code"),
                    state: Nullable<String>.value("state"),
                    updatedAt: "updated_at"
                ),
                MailingAddress(
                    city: Nullable<String>.value("city"),
                    country: Nullable<String>.value("country"),
                    createdAt: "created_at",
                    id: "id",
                    line1: Nullable<String>.value("line1"),
                    line2: Nullable<String>.value("line2"),
                    name: Nullable<String>.value("name"),
                    phone: Nullable<String>.value("phone"),
                    postalCode: Nullable<String>.value("postal_code"),
                    state: Nullable<String>.value("state"),
                    updatedAt: "updated_at"
                )
            ],
            pageInfo: ListMailingAddressesResponsePageInfo(
                endCursor: Nullable<String>.value("end_cursor"),
                hasNextPage: true,
                hasPreviousPage: true,
                startCursor: Nullable<String>.value("start_cursor")
            )
        )
        let response = try await client.mailingAddresses.list(requestOptions: RequestOptions(additionalHeaders: stub.headers))
        try #require(response == expectedResponse)
    }

    @Test func create1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "city": "New York",
                  "country": "US",
                  "created_at": "2026-01-01T12:00:00.000Z",
                  "id": "ma_xxxxxxxxxxxxxx",
                  "line1": "123 Main St",
                  "line2": "Apt 3",
                  "name": "Marcus Webb",
                  "phone": "+xxxxxxxxxxx",
                  "postal_code": "10001",
                  "state": "NY",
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
        let expectedResponse = MailingAddress(
            city: Nullable<String>.value("New York"),
            country: Nullable<String>.value("US"),
            createdAt: "2026-01-01T12:00:00.000Z",
            id: "ma_xxxxxxxxxxxxxx",
            line1: Nullable<String>.value("123 Main St"),
            line2: Nullable<String>.value("Apt 3"),
            name: Nullable<String>.value("Marcus Webb"),
            phone: Nullable<String>.value("+xxxxxxxxxxx"),
            postalCode: Nullable<String>.value("10001"),
            state: Nullable<String>.value("NY"),
            updatedAt: "2026-01-01T12:00:00.000Z"
        )
        let response = try await client.mailingAddresses.create(
            request: .init(
                city: "San Francisco",
                country: "US",
                line1: "500 Howard St",
                memberId: "mber_xxxxxxxxxxxxx"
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
                  "city": "city",
                  "country": "country",
                  "created_at": "created_at",
                  "id": "id",
                  "line1": "line1",
                  "line2": "line2",
                  "name": "name",
                  "phone": "phone",
                  "postal_code": "postal_code",
                  "state": "state",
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
        let expectedResponse = MailingAddress(
            city: Nullable<String>.value("city"),
            country: Nullable<String>.value("country"),
            createdAt: "created_at",
            id: "id",
            line1: Nullable<String>.value("line1"),
            line2: Nullable<String>.value("line2"),
            name: Nullable<String>.value("name"),
            phone: Nullable<String>.value("phone"),
            postalCode: Nullable<String>.value("postal_code"),
            state: Nullable<String>.value("state"),
            updatedAt: "updated_at"
        )
        let response = try await client.mailingAddresses.create(
            request: .init(
                city: "city",
                country: "country",
                line1: "line1",
                memberId: "member_id"
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }
}
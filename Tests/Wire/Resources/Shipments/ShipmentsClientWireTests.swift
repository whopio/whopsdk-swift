import Foundation
import Testing
import WhopSDK

@Suite("ShipmentsClient Wire Tests") struct ShipmentsClientWireTests {
    @Test func list1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "data": [
                    {
                      "account_id": "biz_xxxxxxxxxxxxxx",
                      "carrier": "ups",
                      "checkpoints": [
                        {
                          "location": "PHILADELPHIA, PA",
                          "message": "Picked up",
                          "status": "unknown",
                          "timestamp": "2026-01-01T12:00:00.000Z"
                        }
                      ],
                      "created_at": "2026-01-01T12:00:00.000Z",
                      "id": "ship_xxxxxxxxxxxxxx",
                      "payment_id": "pay_xxxxxxxxxxxxxx",
                      "product": {
                        "id": "prod_xxxxxxxxxxxxxx",
                        "image_url": null,
                        "title": "Persevering actuating local..."
                      },
                      "status": "unknown",
                      "tracking_number": "1Z999AA10123456784",
                      "tracking_url": "https://track.aftership.com/xxxxxxxxxxxxxxxxxx",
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
        let expectedResponse = ListShipmentsResponse(
            data: [
                Shipment(
                    accountId: "biz_xxxxxxxxxxxxxx",
                    carrier: Nullable<String>.value("ups"),
                    checkpoints: [
                        ShipmentCheckpoint(
                            location: Nullable<String>.value("PHILADELPHIA, PA"),
                            message: Nullable<String>.value("Picked up"),
                            status: ShipmentCheckpointStatus.unknown,
                            timestamp: Nullable<String>.value("2026-01-01T12:00:00.000Z")
                        )
                    ],
                    createdAt: "2026-01-01T12:00:00.000Z",
                    id: "ship_xxxxxxxxxxxxxx",
                    paymentId: "pay_xxxxxxxxxxxxxx",
                    product: Nullable<ShipmentProduct>.value(ShipmentProduct(
                        id: "prod_xxxxxxxxxxxxxx",
                        imageUrl: .null,
                        title: "Persevering actuating local..."
                    )),
                    status: ShipmentStatus.unknown,
                    trackingNumber: "1Z999AA10123456784",
                    trackingUrl: "https://track.aftership.com/xxxxxxxxxxxxxxxxxx",
                    updatedAt: "2026-01-01T12:00:00.000Z"
                )
            ],
            pageInfo: ListShipmentsResponsePageInfo(
                endCursor: Nullable<String>.value("end_cursor"),
                hasNextPage: false,
                hasPreviousPage: false,
                startCursor: Nullable<String>.value("WyJjdXJzb3IiLDFd")
            )
        )
        let response = try await client.shipments.list(
            paymentId: [
                "pay_xxxxxxxxxxxxxx"
            ],
            userId: "me",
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
                      "account_id": "account_id",
                      "carrier": "carrier",
                      "checkpoints": [
                        {
                          "location": "location",
                          "message": "message",
                          "status": "unknown",
                          "timestamp": "timestamp"
                        },
                        {
                          "location": "location",
                          "message": "message",
                          "status": "unknown",
                          "timestamp": "timestamp"
                        }
                      ],
                      "created_at": "created_at",
                      "id": "id",
                      "payment_id": "payment_id",
                      "product": {
                        "id": "id",
                        "image_url": "image_url",
                        "title": "title"
                      },
                      "status": "unknown",
                      "tracking_number": "tracking_number",
                      "tracking_url": "tracking_url",
                      "updated_at": "updated_at"
                    },
                    {
                      "account_id": "account_id",
                      "carrier": "carrier",
                      "checkpoints": [
                        {
                          "location": "location",
                          "message": "message",
                          "status": "unknown",
                          "timestamp": "timestamp"
                        },
                        {
                          "location": "location",
                          "message": "message",
                          "status": "unknown",
                          "timestamp": "timestamp"
                        }
                      ],
                      "created_at": "created_at",
                      "id": "id",
                      "payment_id": "payment_id",
                      "product": {
                        "id": "id",
                        "image_url": "image_url",
                        "title": "title"
                      },
                      "status": "unknown",
                      "tracking_number": "tracking_number",
                      "tracking_url": "tracking_url",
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
        let expectedResponse = ListShipmentsResponse(
            data: [
                Shipment(
                    accountId: "account_id",
                    carrier: Nullable<String>.value("carrier"),
                    checkpoints: [
                        ShipmentCheckpoint(
                            location: Nullable<String>.value("location"),
                            message: Nullable<String>.value("message"),
                            status: ShipmentCheckpointStatus.unknown,
                            timestamp: Nullable<String>.value("timestamp")
                        ),
                        ShipmentCheckpoint(
                            location: Nullable<String>.value("location"),
                            message: Nullable<String>.value("message"),
                            status: ShipmentCheckpointStatus.unknown,
                            timestamp: Nullable<String>.value("timestamp")
                        )
                    ],
                    createdAt: "created_at",
                    id: "id",
                    paymentId: "payment_id",
                    product: Nullable<ShipmentProduct>.value(ShipmentProduct(
                        id: "id",
                        imageUrl: Nullable<String>.value("image_url"),
                        title: "title"
                    )),
                    status: ShipmentStatus.unknown,
                    trackingNumber: "tracking_number",
                    trackingUrl: "tracking_url",
                    updatedAt: "updated_at"
                ),
                Shipment(
                    accountId: "account_id",
                    carrier: Nullable<String>.value("carrier"),
                    checkpoints: [
                        ShipmentCheckpoint(
                            location: Nullable<String>.value("location"),
                            message: Nullable<String>.value("message"),
                            status: ShipmentCheckpointStatus.unknown,
                            timestamp: Nullable<String>.value("timestamp")
                        ),
                        ShipmentCheckpoint(
                            location: Nullable<String>.value("location"),
                            message: Nullable<String>.value("message"),
                            status: ShipmentCheckpointStatus.unknown,
                            timestamp: Nullable<String>.value("timestamp")
                        )
                    ],
                    createdAt: "created_at",
                    id: "id",
                    paymentId: "payment_id",
                    product: Nullable<ShipmentProduct>.value(ShipmentProduct(
                        id: "id",
                        imageUrl: Nullable<String>.value("image_url"),
                        title: "title"
                    )),
                    status: ShipmentStatus.unknown,
                    trackingNumber: "tracking_number",
                    trackingUrl: "tracking_url",
                    updatedAt: "updated_at"
                )
            ],
            pageInfo: ListShipmentsResponsePageInfo(
                endCursor: Nullable<String>.value("end_cursor"),
                hasNextPage: true,
                hasPreviousPage: true,
                startCursor: Nullable<String>.value("start_cursor")
            )
        )
        let response = try await client.shipments.list(requestOptions: RequestOptions(additionalHeaders: stub.headers))
        try #require(response == expectedResponse)
    }

    @Test func create1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "account_id": "biz_xxxxxxxxxxxxxx",
                  "carrier": "ups",
                  "checkpoints": [
                    {
                      "location": "PHILADELPHIA, PA",
                      "message": "Picked up",
                      "status": "unknown",
                      "timestamp": "2026-01-01T12:00:00.000Z"
                    }
                  ],
                  "created_at": "2026-01-01T12:00:00.000Z",
                  "id": "ship_xxxxxxxxxxxxxx",
                  "payment_id": "pay_xxxxxxxxxxxxxx",
                  "product": {
                    "id": "prod_xxxxxxxxxxxxxx",
                    "image_url": "image_url",
                    "title": "Persevering actuating local..."
                  },
                  "status": "unknown",
                  "tracking_number": "1Z999AA10123456784",
                  "tracking_url": "https://track.aftership.com/xxxxxxxxxxxxxxxxxx",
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
        let expectedResponse = Shipment(
            accountId: "biz_xxxxxxxxxxxxxx",
            carrier: Nullable<String>.value("ups"),
            checkpoints: [
                ShipmentCheckpoint(
                    location: Nullable<String>.value("PHILADELPHIA, PA"),
                    message: Nullable<String>.value("Picked up"),
                    status: ShipmentCheckpointStatus.unknown,
                    timestamp: Nullable<String>.value("2026-01-01T12:00:00.000Z")
                )
            ],
            createdAt: "2026-01-01T12:00:00.000Z",
            id: "ship_xxxxxxxxxxxxxx",
            paymentId: "pay_xxxxxxxxxxxxxx",
            product: Nullable<ShipmentProduct>.value(ShipmentProduct(
                id: "prod_xxxxxxxxxxxxxx",
                imageUrl: Nullable<String>.value("image_url"),
                title: "Persevering actuating local..."
            )),
            status: ShipmentStatus.unknown,
            trackingNumber: "1Z999AA10123456784",
            trackingUrl: "https://track.aftership.com/xxxxxxxxxxxxxxxxxx",
            updatedAt: "2026-01-01T12:00:00.000Z"
        )
        let response = try await client.shipments.create(
            request: .init(
                paymentId: "pay_xxxxxxxxxxxxxx",
                trackingNumber: "1Z999AA10123456784"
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
                  "carrier": "carrier",
                  "checkpoints": [
                    {
                      "location": "location",
                      "message": "message",
                      "status": "unknown",
                      "timestamp": "timestamp"
                    },
                    {
                      "location": "location",
                      "message": "message",
                      "status": "unknown",
                      "timestamp": "timestamp"
                    }
                  ],
                  "created_at": "created_at",
                  "id": "id",
                  "payment_id": "payment_id",
                  "product": {
                    "id": "id",
                    "image_url": "image_url",
                    "title": "title"
                  },
                  "status": "unknown",
                  "tracking_number": "tracking_number",
                  "tracking_url": "tracking_url",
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
        let expectedResponse = Shipment(
            accountId: "account_id",
            carrier: Nullable<String>.value("carrier"),
            checkpoints: [
                ShipmentCheckpoint(
                    location: Nullable<String>.value("location"),
                    message: Nullable<String>.value("message"),
                    status: ShipmentCheckpointStatus.unknown,
                    timestamp: Nullable<String>.value("timestamp")
                ),
                ShipmentCheckpoint(
                    location: Nullable<String>.value("location"),
                    message: Nullable<String>.value("message"),
                    status: ShipmentCheckpointStatus.unknown,
                    timestamp: Nullable<String>.value("timestamp")
                )
            ],
            createdAt: "created_at",
            id: "id",
            paymentId: "payment_id",
            product: Nullable<ShipmentProduct>.value(ShipmentProduct(
                id: "id",
                imageUrl: Nullable<String>.value("image_url"),
                title: "title"
            )),
            status: ShipmentStatus.unknown,
            trackingNumber: "tracking_number",
            trackingUrl: "tracking_url",
            updatedAt: "updated_at"
        )
        let response = try await client.shipments.create(
            request: .init(
                paymentId: "payment_id",
                trackingNumber: "tracking_number"
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func lookup1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "payment_id": "pay_xxxxxxxxxxxxxx",
                  "shipment": {
                    "account_id": "biz_xxxxxxxxxxxxxx",
                    "carrier": "ups",
                    "checkpoints": [
                      {
                        "location": "PHILADELPHIA, PA",
                        "message": "Picked up",
                        "status": "unknown",
                        "timestamp": "2026-01-01T12:00:00.000Z"
                      }
                    ],
                    "created_at": "2026-01-01T12:00:00.000Z",
                    "id": "ship_xxxxxxxxxxxxxx",
                    "payment_id": "pay_xxxxxxxxxxxxxx",
                    "product": {
                      "id": "prod_xxxxxxxxxxxxxx",
                      "image_url": "image_url",
                      "title": "Persevering actuating local..."
                    },
                    "status": "unknown",
                    "tracking_number": "1Z999AA10123456784",
                    "tracking_url": "https://track.aftership.com/xxxxxxxxxxxxxxxxxx",
                    "updated_at": "2026-01-01T12:00:00.000Z"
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
        let expectedResponse = ShipmentLookup(
            paymentId: "pay_xxxxxxxxxxxxxx",
            shipment: Nullable<Shipment>.value(Shipment(
                accountId: "biz_xxxxxxxxxxxxxx",
                carrier: Nullable<String>.value("ups"),
                checkpoints: [
                    ShipmentCheckpoint(
                        location: Nullable<String>.value("PHILADELPHIA, PA"),
                        message: Nullable<String>.value("Picked up"),
                        status: ShipmentCheckpointStatus.unknown,
                        timestamp: Nullable<String>.value("2026-01-01T12:00:00.000Z")
                    )
                ],
                createdAt: "2026-01-01T12:00:00.000Z",
                id: "ship_xxxxxxxxxxxxxx",
                paymentId: "pay_xxxxxxxxxxxxxx",
                product: Nullable<ShipmentProduct>.value(ShipmentProduct(
                    id: "prod_xxxxxxxxxxxxxx",
                    imageUrl: Nullable<String>.value("image_url"),
                    title: "Persevering actuating local..."
                )),
                status: ShipmentStatus.unknown,
                trackingNumber: "1Z999AA10123456784",
                trackingUrl: "https://track.aftership.com/xxxxxxxxxxxxxxxxxx",
                updatedAt: "2026-01-01T12:00:00.000Z"
            ))
        )
        let response = try await client.shipments.lookup(
            request: .init(
                accountId: "biz_xxxxxxxxxxxxxx",
                email: "marcus@shinetime.example"
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func lookup2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "payment_id": "payment_id",
                  "shipment": {
                    "account_id": "account_id",
                    "carrier": "carrier",
                    "checkpoints": [
                      {
                        "location": "location",
                        "message": "message",
                        "status": "unknown",
                        "timestamp": "timestamp"
                      },
                      {
                        "location": "location",
                        "message": "message",
                        "status": "unknown",
                        "timestamp": "timestamp"
                      }
                    ],
                    "created_at": "created_at",
                    "id": "id",
                    "payment_id": "payment_id",
                    "product": {
                      "id": "id",
                      "image_url": "image_url",
                      "title": "title"
                    },
                    "status": "unknown",
                    "tracking_number": "tracking_number",
                    "tracking_url": "tracking_url",
                    "updated_at": "updated_at"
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
        let expectedResponse = ShipmentLookup(
            paymentId: "payment_id",
            shipment: Nullable<Shipment>.value(Shipment(
                accountId: "account_id",
                carrier: Nullable<String>.value("carrier"),
                checkpoints: [
                    ShipmentCheckpoint(
                        location: Nullable<String>.value("location"),
                        message: Nullable<String>.value("message"),
                        status: ShipmentCheckpointStatus.unknown,
                        timestamp: Nullable<String>.value("timestamp")
                    ),
                    ShipmentCheckpoint(
                        location: Nullable<String>.value("location"),
                        message: Nullable<String>.value("message"),
                        status: ShipmentCheckpointStatus.unknown,
                        timestamp: Nullable<String>.value("timestamp")
                    )
                ],
                createdAt: "created_at",
                id: "id",
                paymentId: "payment_id",
                product: Nullable<ShipmentProduct>.value(ShipmentProduct(
                    id: "id",
                    imageUrl: Nullable<String>.value("image_url"),
                    title: "title"
                )),
                status: ShipmentStatus.unknown,
                trackingNumber: "tracking_number",
                trackingUrl: "tracking_url",
                updatedAt: "updated_at"
            ))
        )
        let response = try await client.shipments.lookup(
            request: .init(
                accountId: "account_id",
                email: "email"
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
                  "carrier": "ups",
                  "checkpoints": [
                    {
                      "location": "PHILADELPHIA, PA",
                      "message": "Picked up",
                      "status": "unknown",
                      "timestamp": "2026-01-01T12:00:00.000Z"
                    }
                  ],
                  "created_at": "2026-01-01T12:00:00.000Z",
                  "id": "ship_xxxxxxxxxxxxxx",
                  "payment_id": "pay_xxxxxxxxxxxxxx",
                  "product": {
                    "id": "prod_xxxxxxxxxxxxxx",
                    "image_url": "image_url",
                    "title": "Persevering actuating local..."
                  },
                  "status": "unknown",
                  "tracking_number": "1Z999AA10123456784",
                  "tracking_url": "https://track.aftership.com/xxxxxxxxxxxxxxxxxx",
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
        let expectedResponse = Shipment(
            accountId: "biz_xxxxxxxxxxxxxx",
            carrier: Nullable<String>.value("ups"),
            checkpoints: [
                ShipmentCheckpoint(
                    location: Nullable<String>.value("PHILADELPHIA, PA"),
                    message: Nullable<String>.value("Picked up"),
                    status: ShipmentCheckpointStatus.unknown,
                    timestamp: Nullable<String>.value("2026-01-01T12:00:00.000Z")
                )
            ],
            createdAt: "2026-01-01T12:00:00.000Z",
            id: "ship_xxxxxxxxxxxxxx",
            paymentId: "pay_xxxxxxxxxxxxxx",
            product: Nullable<ShipmentProduct>.value(ShipmentProduct(
                id: "prod_xxxxxxxxxxxxxx",
                imageUrl: Nullable<String>.value("image_url"),
                title: "Persevering actuating local..."
            )),
            status: ShipmentStatus.unknown,
            trackingNumber: "1Z999AA10123456784",
            trackingUrl: "https://track.aftership.com/xxxxxxxxxxxxxxxxxx",
            updatedAt: "2026-01-01T12:00:00.000Z"
        )
        let response = try await client.shipments.retrieve(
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
                  "carrier": "carrier",
                  "checkpoints": [
                    {
                      "location": "location",
                      "message": "message",
                      "status": "unknown",
                      "timestamp": "timestamp"
                    },
                    {
                      "location": "location",
                      "message": "message",
                      "status": "unknown",
                      "timestamp": "timestamp"
                    }
                  ],
                  "created_at": "created_at",
                  "id": "id",
                  "payment_id": "payment_id",
                  "product": {
                    "id": "id",
                    "image_url": "image_url",
                    "title": "title"
                  },
                  "status": "unknown",
                  "tracking_number": "tracking_number",
                  "tracking_url": "tracking_url",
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
        let expectedResponse = Shipment(
            accountId: "account_id",
            carrier: Nullable<String>.value("carrier"),
            checkpoints: [
                ShipmentCheckpoint(
                    location: Nullable<String>.value("location"),
                    message: Nullable<String>.value("message"),
                    status: ShipmentCheckpointStatus.unknown,
                    timestamp: Nullable<String>.value("timestamp")
                ),
                ShipmentCheckpoint(
                    location: Nullable<String>.value("location"),
                    message: Nullable<String>.value("message"),
                    status: ShipmentCheckpointStatus.unknown,
                    timestamp: Nullable<String>.value("timestamp")
                )
            ],
            createdAt: "created_at",
            id: "id",
            paymentId: "payment_id",
            product: Nullable<ShipmentProduct>.value(ShipmentProduct(
                id: "id",
                imageUrl: Nullable<String>.value("image_url"),
                title: "title"
            )),
            status: ShipmentStatus.unknown,
            trackingNumber: "tracking_number",
            trackingUrl: "tracking_url",
            updatedAt: "updated_at"
        )
        let response = try await client.shipments.retrieve(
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
                  "carrier": "ups",
                  "checkpoints": [
                    {
                      "location": "PHILADELPHIA, PA",
                      "message": "Picked up",
                      "status": "unknown",
                      "timestamp": "2026-01-01T12:00:00.000Z"
                    }
                  ],
                  "created_at": "2026-01-01T12:00:00.000Z",
                  "id": "ship_xxxxxxxxxxxxxx",
                  "payment_id": "pay_xxxxxxxxxxxxxx",
                  "product": {
                    "id": "prod_xxxxxxxxxxxxxx",
                    "image_url": "image_url",
                    "title": "Persevering actuating local..."
                  },
                  "status": "unknown",
                  "tracking_number": "1Z999AA10123456784",
                  "tracking_url": "https://track.aftership.com/xxxxxxxxxxxxxxxxxx",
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
        let expectedResponse = Shipment(
            accountId: "biz_xxxxxxxxxxxxxx",
            carrier: Nullable<String>.value("ups"),
            checkpoints: [
                ShipmentCheckpoint(
                    location: Nullable<String>.value("PHILADELPHIA, PA"),
                    message: Nullable<String>.value("Picked up"),
                    status: ShipmentCheckpointStatus.unknown,
                    timestamp: Nullable<String>.value("2026-01-01T12:00:00.000Z")
                )
            ],
            createdAt: "2026-01-01T12:00:00.000Z",
            id: "ship_xxxxxxxxxxxxxx",
            paymentId: "pay_xxxxxxxxxxxxxx",
            product: Nullable<ShipmentProduct>.value(ShipmentProduct(
                id: "prod_xxxxxxxxxxxxxx",
                imageUrl: Nullable<String>.value("image_url"),
                title: "Persevering actuating local..."
            )),
            status: ShipmentStatus.unknown,
            trackingNumber: "1Z999AA10123456784",
            trackingUrl: "https://track.aftership.com/xxxxxxxxxxxxxxxxxx",
            updatedAt: "2026-01-01T12:00:00.000Z"
        )
        let response = try await client.shipments.update(
            id: "id",
            request: .init(trackingNumber: "9400111899223456789012"),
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
                  "carrier": "carrier",
                  "checkpoints": [
                    {
                      "location": "location",
                      "message": "message",
                      "status": "unknown",
                      "timestamp": "timestamp"
                    },
                    {
                      "location": "location",
                      "message": "message",
                      "status": "unknown",
                      "timestamp": "timestamp"
                    }
                  ],
                  "created_at": "created_at",
                  "id": "id",
                  "payment_id": "payment_id",
                  "product": {
                    "id": "id",
                    "image_url": "image_url",
                    "title": "title"
                  },
                  "status": "unknown",
                  "tracking_number": "tracking_number",
                  "tracking_url": "tracking_url",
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
        let expectedResponse = Shipment(
            accountId: "account_id",
            carrier: Nullable<String>.value("carrier"),
            checkpoints: [
                ShipmentCheckpoint(
                    location: Nullable<String>.value("location"),
                    message: Nullable<String>.value("message"),
                    status: ShipmentCheckpointStatus.unknown,
                    timestamp: Nullable<String>.value("timestamp")
                ),
                ShipmentCheckpoint(
                    location: Nullable<String>.value("location"),
                    message: Nullable<String>.value("message"),
                    status: ShipmentCheckpointStatus.unknown,
                    timestamp: Nullable<String>.value("timestamp")
                )
            ],
            createdAt: "created_at",
            id: "id",
            paymentId: "payment_id",
            product: Nullable<ShipmentProduct>.value(ShipmentProduct(
                id: "id",
                imageUrl: Nullable<String>.value("image_url"),
                title: "title"
            )),
            status: ShipmentStatus.unknown,
            trackingNumber: "tracking_number",
            trackingUrl: "tracking_url",
            updatedAt: "updated_at"
        )
        let response = try await client.shipments.update(
            id: "id",
            request: .init(trackingNumber: "tracking_number"),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }
}
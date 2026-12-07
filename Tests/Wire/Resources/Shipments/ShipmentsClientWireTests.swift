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
                      "line_items": [
                        {
                          "id": "id",
                          "label": null,
                          "product_id": null,
                          "product_title": null,
                          "quantity": 1.1,
                          "variant_id": null,
                          "variant_title": null
                        }
                      ],
                      "membership_id": "mem_xxxxxxxxxxxxxx",
                      "payment_ids": [
                        "pay_xxxxxxxxxxxxxx"
                      ],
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
                    lineItems: [
                        ShipmentLineItem(
                            id: "id",
                            label: .null,
                            productId: .null,
                            productTitle: .null,
                            quantity: 1.1,
                            variantId: .null,
                            variantTitle: .null
                        )
                    ],
                    membershipId: Nullable<String>.value("mem_xxxxxxxxxxxxxx"),
                    paymentIds: [
                        "pay_xxxxxxxxxxxxxx"
                    ],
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
            membershipId: "mem_xxxxxxxxxxxxxx",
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
                      "line_items": [
                        {
                          "id": "id",
                          "label": "label",
                          "product_id": "product_id",
                          "product_title": "product_title",
                          "quantity": 1.1,
                          "variant_id": "variant_id",
                          "variant_title": "variant_title"
                        },
                        {
                          "id": "id",
                          "label": "label",
                          "product_id": "product_id",
                          "product_title": "product_title",
                          "quantity": 1.1,
                          "variant_id": "variant_id",
                          "variant_title": "variant_title"
                        }
                      ],
                      "membership_id": "membership_id",
                      "payment_ids": [
                        "payment_ids",
                        "payment_ids"
                      ],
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
                      "line_items": [
                        {
                          "id": "id",
                          "label": "label",
                          "product_id": "product_id",
                          "product_title": "product_title",
                          "quantity": 1.1,
                          "variant_id": "variant_id",
                          "variant_title": "variant_title"
                        },
                        {
                          "id": "id",
                          "label": "label",
                          "product_id": "product_id",
                          "product_title": "product_title",
                          "quantity": 1.1,
                          "variant_id": "variant_id",
                          "variant_title": "variant_title"
                        }
                      ],
                      "membership_id": "membership_id",
                      "payment_ids": [
                        "payment_ids",
                        "payment_ids"
                      ],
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
                    lineItems: [
                        ShipmentLineItem(
                            id: "id",
                            label: Nullable<String>.value("label"),
                            productId: Nullable<String>.value("product_id"),
                            productTitle: Nullable<String>.value("product_title"),
                            quantity: 1.1,
                            variantId: Nullable<String>.value("variant_id"),
                            variantTitle: Nullable<String>.value("variant_title")
                        ),
                        ShipmentLineItem(
                            id: "id",
                            label: Nullable<String>.value("label"),
                            productId: Nullable<String>.value("product_id"),
                            productTitle: Nullable<String>.value("product_title"),
                            quantity: 1.1,
                            variantId: Nullable<String>.value("variant_id"),
                            variantTitle: Nullable<String>.value("variant_title")
                        )
                    ],
                    membershipId: Nullable<String>.value("membership_id"),
                    paymentIds: [
                        "payment_ids",
                        "payment_ids"
                    ],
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
                    lineItems: [
                        ShipmentLineItem(
                            id: "id",
                            label: Nullable<String>.value("label"),
                            productId: Nullable<String>.value("product_id"),
                            productTitle: Nullable<String>.value("product_title"),
                            quantity: 1.1,
                            variantId: Nullable<String>.value("variant_id"),
                            variantTitle: Nullable<String>.value("variant_title")
                        ),
                        ShipmentLineItem(
                            id: "id",
                            label: Nullable<String>.value("label"),
                            productId: Nullable<String>.value("product_id"),
                            productTitle: Nullable<String>.value("product_title"),
                            quantity: 1.1,
                            variantId: Nullable<String>.value("variant_id"),
                            variantTitle: Nullable<String>.value("variant_title")
                        )
                    ],
                    membershipId: Nullable<String>.value("membership_id"),
                    paymentIds: [
                        "payment_ids",
                        "payment_ids"
                    ],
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
                  "line_items": [
                    {
                      "id": "id",
                      "label": "label",
                      "product_id": "product_id",
                      "product_title": "product_title",
                      "quantity": 1.1,
                      "variant_id": "variant_id",
                      "variant_title": "variant_title"
                    }
                  ],
                  "membership_id": "mem_xxxxxxxxxxxxxx",
                  "payment_ids": [
                    "pay_xxxxxxxxxxxxxx"
                  ],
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
            lineItems: [
                ShipmentLineItem(
                    id: "id",
                    label: Nullable<String>.value("label"),
                    productId: Nullable<String>.value("product_id"),
                    productTitle: Nullable<String>.value("product_title"),
                    quantity: 1.1,
                    variantId: Nullable<String>.value("variant_id"),
                    variantTitle: Nullable<String>.value("variant_title")
                )
            ],
            membershipId: Nullable<String>.value("mem_xxxxxxxxxxxxxx"),
            paymentIds: [
                "pay_xxxxxxxxxxxxxx"
            ],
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
                lineItems: [
                    CreateShipmentsRequestLineItemsItem(
                        lineItemId: "li_xxxxxxxxxxxxxx"
                    )
                ],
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
                  "line_items": [
                    {
                      "id": "id",
                      "label": "label",
                      "product_id": "product_id",
                      "product_title": "product_title",
                      "quantity": 1.1,
                      "variant_id": "variant_id",
                      "variant_title": "variant_title"
                    },
                    {
                      "id": "id",
                      "label": "label",
                      "product_id": "product_id",
                      "product_title": "product_title",
                      "quantity": 1.1,
                      "variant_id": "variant_id",
                      "variant_title": "variant_title"
                    }
                  ],
                  "membership_id": "membership_id",
                  "payment_ids": [
                    "payment_ids",
                    "payment_ids"
                  ],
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
            lineItems: [
                ShipmentLineItem(
                    id: "id",
                    label: Nullable<String>.value("label"),
                    productId: Nullable<String>.value("product_id"),
                    productTitle: Nullable<String>.value("product_title"),
                    quantity: 1.1,
                    variantId: Nullable<String>.value("variant_id"),
                    variantTitle: Nullable<String>.value("variant_title")
                ),
                ShipmentLineItem(
                    id: "id",
                    label: Nullable<String>.value("label"),
                    productId: Nullable<String>.value("product_id"),
                    productTitle: Nullable<String>.value("product_title"),
                    quantity: 1.1,
                    variantId: Nullable<String>.value("variant_id"),
                    variantTitle: Nullable<String>.value("variant_title")
                )
            ],
            membershipId: Nullable<String>.value("membership_id"),
            paymentIds: [
                "payment_ids",
                "payment_ids"
            ],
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
                lineItems: [
                    CreateShipmentsRequestLineItemsItem(
                        lineItemId: "line_item_id"
                    ),
                    CreateShipmentsRequestLineItemsItem(
                        lineItemId: "line_item_id"
                    )
                ],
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
                    "line_items": [
                      {
                        "id": "id",
                        "label": null,
                        "product_id": null,
                        "product_title": null,
                        "quantity": 1.1,
                        "variant_id": null,
                        "variant_title": null
                      }
                    ],
                    "membership_id": "mem_xxxxxxxxxxxxxx",
                    "payment_ids": [
                      "pay_xxxxxxxxxxxxxx"
                    ],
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
                lineItems: [
                    ShipmentLineItem(
                        id: "id",
                        label: .null,
                        productId: .null,
                        productTitle: .null,
                        quantity: 1.1,
                        variantId: .null,
                        variantTitle: .null
                    )
                ],
                membershipId: Nullable<String>.value("mem_xxxxxxxxxxxxxx"),
                paymentIds: [
                    "pay_xxxxxxxxxxxxxx"
                ],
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
                    "line_items": [
                      {
                        "id": "id",
                        "label": "label",
                        "product_id": "product_id",
                        "product_title": "product_title",
                        "quantity": 1.1,
                        "variant_id": "variant_id",
                        "variant_title": "variant_title"
                      },
                      {
                        "id": "id",
                        "label": "label",
                        "product_id": "product_id",
                        "product_title": "product_title",
                        "quantity": 1.1,
                        "variant_id": "variant_id",
                        "variant_title": "variant_title"
                      }
                    ],
                    "membership_id": "membership_id",
                    "payment_ids": [
                      "payment_ids",
                      "payment_ids"
                    ],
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
                lineItems: [
                    ShipmentLineItem(
                        id: "id",
                        label: Nullable<String>.value("label"),
                        productId: Nullable<String>.value("product_id"),
                        productTitle: Nullable<String>.value("product_title"),
                        quantity: 1.1,
                        variantId: Nullable<String>.value("variant_id"),
                        variantTitle: Nullable<String>.value("variant_title")
                    ),
                    ShipmentLineItem(
                        id: "id",
                        label: Nullable<String>.value("label"),
                        productId: Nullable<String>.value("product_id"),
                        productTitle: Nullable<String>.value("product_title"),
                        quantity: 1.1,
                        variantId: Nullable<String>.value("variant_id"),
                        variantTitle: Nullable<String>.value("variant_title")
                    )
                ],
                membershipId: Nullable<String>.value("membership_id"),
                paymentIds: [
                    "payment_ids",
                    "payment_ids"
                ],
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
                  "line_items": [
                    {
                      "id": "id",
                      "label": "label",
                      "product_id": "product_id",
                      "product_title": "product_title",
                      "quantity": 1.1,
                      "variant_id": "variant_id",
                      "variant_title": "variant_title"
                    }
                  ],
                  "membership_id": "mem_xxxxxxxxxxxxxx",
                  "payment_ids": [
                    "pay_xxxxxxxxxxxxxx"
                  ],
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
            lineItems: [
                ShipmentLineItem(
                    id: "id",
                    label: Nullable<String>.value("label"),
                    productId: Nullable<String>.value("product_id"),
                    productTitle: Nullable<String>.value("product_title"),
                    quantity: 1.1,
                    variantId: Nullable<String>.value("variant_id"),
                    variantTitle: Nullable<String>.value("variant_title")
                )
            ],
            membershipId: Nullable<String>.value("mem_xxxxxxxxxxxxxx"),
            paymentIds: [
                "pay_xxxxxxxxxxxxxx"
            ],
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
                  "line_items": [
                    {
                      "id": "id",
                      "label": "label",
                      "product_id": "product_id",
                      "product_title": "product_title",
                      "quantity": 1.1,
                      "variant_id": "variant_id",
                      "variant_title": "variant_title"
                    },
                    {
                      "id": "id",
                      "label": "label",
                      "product_id": "product_id",
                      "product_title": "product_title",
                      "quantity": 1.1,
                      "variant_id": "variant_id",
                      "variant_title": "variant_title"
                    }
                  ],
                  "membership_id": "membership_id",
                  "payment_ids": [
                    "payment_ids",
                    "payment_ids"
                  ],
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
            lineItems: [
                ShipmentLineItem(
                    id: "id",
                    label: Nullable<String>.value("label"),
                    productId: Nullable<String>.value("product_id"),
                    productTitle: Nullable<String>.value("product_title"),
                    quantity: 1.1,
                    variantId: Nullable<String>.value("variant_id"),
                    variantTitle: Nullable<String>.value("variant_title")
                ),
                ShipmentLineItem(
                    id: "id",
                    label: Nullable<String>.value("label"),
                    productId: Nullable<String>.value("product_id"),
                    productTitle: Nullable<String>.value("product_title"),
                    quantity: 1.1,
                    variantId: Nullable<String>.value("variant_id"),
                    variantTitle: Nullable<String>.value("variant_title")
                )
            ],
            membershipId: Nullable<String>.value("membership_id"),
            paymentIds: [
                "payment_ids",
                "payment_ids"
            ],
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
                  "line_items": [
                    {
                      "id": "id",
                      "label": "label",
                      "product_id": "product_id",
                      "product_title": "product_title",
                      "quantity": 1.1,
                      "variant_id": "variant_id",
                      "variant_title": "variant_title"
                    }
                  ],
                  "membership_id": "mem_xxxxxxxxxxxxxx",
                  "payment_ids": [
                    "pay_xxxxxxxxxxxxxx"
                  ],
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
            lineItems: [
                ShipmentLineItem(
                    id: "id",
                    label: Nullable<String>.value("label"),
                    productId: Nullable<String>.value("product_id"),
                    productTitle: Nullable<String>.value("product_title"),
                    quantity: 1.1,
                    variantId: Nullable<String>.value("variant_id"),
                    variantTitle: Nullable<String>.value("variant_title")
                )
            ],
            membershipId: Nullable<String>.value("mem_xxxxxxxxxxxxxx"),
            paymentIds: [
                "pay_xxxxxxxxxxxxxx"
            ],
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
                  "line_items": [
                    {
                      "id": "id",
                      "label": "label",
                      "product_id": "product_id",
                      "product_title": "product_title",
                      "quantity": 1.1,
                      "variant_id": "variant_id",
                      "variant_title": "variant_title"
                    },
                    {
                      "id": "id",
                      "label": "label",
                      "product_id": "product_id",
                      "product_title": "product_title",
                      "quantity": 1.1,
                      "variant_id": "variant_id",
                      "variant_title": "variant_title"
                    }
                  ],
                  "membership_id": "membership_id",
                  "payment_ids": [
                    "payment_ids",
                    "payment_ids"
                  ],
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
            lineItems: [
                ShipmentLineItem(
                    id: "id",
                    label: Nullable<String>.value("label"),
                    productId: Nullable<String>.value("product_id"),
                    productTitle: Nullable<String>.value("product_title"),
                    quantity: 1.1,
                    variantId: Nullable<String>.value("variant_id"),
                    variantTitle: Nullable<String>.value("variant_title")
                ),
                ShipmentLineItem(
                    id: "id",
                    label: Nullable<String>.value("label"),
                    productId: Nullable<String>.value("product_id"),
                    productTitle: Nullable<String>.value("product_title"),
                    quantity: 1.1,
                    variantId: Nullable<String>.value("variant_id"),
                    variantTitle: Nullable<String>.value("variant_title")
                )
            ],
            membershipId: Nullable<String>.value("membership_id"),
            paymentIds: [
                "payment_ids",
                "payment_ids"
            ],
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
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }
}
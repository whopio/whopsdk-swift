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
                      "label": {
                        "amount": {
                          "amount": "-1234.56",
                          "currency": "usd",
                          "decimals": 2,
                          "display_decimals": 2
                        },
                        "carrier": "ups",
                        "checkout_configuration_id": null,
                        "label_format": null,
                        "label_url": null,
                        "payment_id": "pay_xxxxxxxxxxxxxx",
                        "purchased_at": null,
                        "seller_account_id": null,
                        "service": null,
                        "ship_from": {
                          "city": "San Francisco",
                          "country": "US",
                          "line1": "1 Market St",
                          "line2": null,
                          "name": "Shop",
                          "phone": null,
                          "postal_code": "94105",
                          "state": "CA"
                        },
                        "source": "whop",
                        "status": "awaiting_payment",
                        "tracking_number": "9400111899223197428490",
                        "tracking_url": "https://track.aftership.com/trk_xxxxxxxxxxxxxx",
                        "variant_id": null
                      },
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
                      "parcel": {
                        "dimension_unit": "in",
                        "height": 4,
                        "length": 6,
                        "package_type": "box",
                        "weight": 16,
                        "weight_unit": "oz",
                        "width": 6
                      },
                      "payment_ids": [
                        "pay_xxxxxxxxxxxxxx"
                      ],
                      "product": {
                        "id": "prod_xxxxxxxxxxxxxx",
                        "image_url": null,
                        "title": "Persevering actuating local..."
                      },
                      "status": "unknown",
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
                    label: Nullable<ShipmentLabel>.value(ShipmentLabel(
                        amount: Nullable<Money>.value(Money(
                            amount: "-1234.56",
                            currency: "usd",
                            decimals: 2,
                            displayDecimals: 2
                        )),
                        carrier: Nullable<String>.value("ups"),
                        checkoutConfigurationId: .null,
                        labelFormat: .null,
                        labelUrl: .null,
                        paymentId: Nullable<String>.value("pay_xxxxxxxxxxxxxx"),
                        purchasedAt: .null,
                        sellerAccountId: .null,
                        service: .null,
                        shipFrom: Nullable<ShipmentLabelAddress>.value(ShipmentLabelAddress(
                            city: "San Francisco",
                            country: ShipmentLabelAddressCountry.us,
                            line1: "1 Market St",
                            line2: .null,
                            name: "Shop",
                            phone: .null,
                            postalCode: "94105",
                            state: "CA"
                        )),
                        source: ShipmentLabelSource.whop,
                        status: ShipmentLabelStatus.awaitingPayment,
                        trackingNumber: Nullable<String>.value("9400111899223197428490"),
                        trackingUrl: Nullable<String>.value("https://track.aftership.com/trk_xxxxxxxxxxxxxx"),
                        variantId: .null
                    )),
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
                    parcel: Nullable<ShipmentLabelParcel>.value(ShipmentLabelParcel(
                        dimensionUnit: ShipmentLabelParcelDimensionUnit.in,
                        height: 4,
                        length: 6,
                        packageType: ShipmentLabelParcelPackageType.box,
                        weight: 16,
                        weightUnit: ShipmentLabelParcelWeightUnit.oz,
                        width: 6
                    )),
                    paymentIds: [
                        "pay_xxxxxxxxxxxxxx"
                    ],
                    product: Nullable<ShipmentProduct>.value(ShipmentProduct(
                        id: "prod_xxxxxxxxxxxxxx",
                        imageUrl: .null,
                        title: "Persevering actuating local..."
                    )),
                    status: ShipmentStatus.unknown,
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
                      "label": {
                        "amount": {
                          "amount": "amount",
                          "currency": "currency",
                          "decimals": 1,
                          "display_decimals": 1
                        },
                        "carrier": "carrier",
                        "checkout_configuration_id": "checkout_configuration_id",
                        "label_format": "pdf",
                        "label_url": "label_url",
                        "payment_id": "payment_id",
                        "purchased_at": "purchased_at",
                        "seller_account_id": "seller_account_id",
                        "service": "service",
                        "ship_from": {
                          "city": "city",
                          "country": "US",
                          "line1": "line1",
                          "line2": "line2",
                          "name": "name",
                          "phone": "phone",
                          "postal_code": "postal_code",
                          "state": "state"
                        },
                        "source": "whop",
                        "status": "awaiting_payment",
                        "tracking_number": "tracking_number",
                        "tracking_url": "tracking_url",
                        "variant_id": "variant_id"
                      },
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
                      "parcel": {
                        "dimension_unit": "in",
                        "height": 1.1,
                        "length": 1.1,
                        "package_type": "box",
                        "weight": 1.1,
                        "weight_unit": "oz",
                        "width": 1.1
                      },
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
                      "updated_at": "updated_at"
                    },
                    {
                      "account_id": "account_id",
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
                      "label": {
                        "amount": {
                          "amount": "amount",
                          "currency": "currency",
                          "decimals": 1,
                          "display_decimals": 1
                        },
                        "carrier": "carrier",
                        "checkout_configuration_id": "checkout_configuration_id",
                        "label_format": "pdf",
                        "label_url": "label_url",
                        "payment_id": "payment_id",
                        "purchased_at": "purchased_at",
                        "seller_account_id": "seller_account_id",
                        "service": "service",
                        "ship_from": {
                          "city": "city",
                          "country": "US",
                          "line1": "line1",
                          "line2": "line2",
                          "name": "name",
                          "phone": "phone",
                          "postal_code": "postal_code",
                          "state": "state"
                        },
                        "source": "whop",
                        "status": "awaiting_payment",
                        "tracking_number": "tracking_number",
                        "tracking_url": "tracking_url",
                        "variant_id": "variant_id"
                      },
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
                      "parcel": {
                        "dimension_unit": "in",
                        "height": 1.1,
                        "length": 1.1,
                        "package_type": "box",
                        "weight": 1.1,
                        "weight_unit": "oz",
                        "width": 1.1
                      },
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
                    label: Nullable<ShipmentLabel>.value(ShipmentLabel(
                        amount: Nullable<Money>.value(Money(
                            amount: "amount",
                            currency: "currency",
                            decimals: 1,
                            displayDecimals: 1
                        )),
                        carrier: Nullable<String>.value("carrier"),
                        checkoutConfigurationId: Nullable<String>.value("checkout_configuration_id"),
                        labelFormat: Nullable<ShipmentLabelLabelFormat>.value(ShipmentLabelLabelFormat.pdf),
                        labelUrl: Nullable<String>.value("label_url"),
                        paymentId: Nullable<String>.value("payment_id"),
                        purchasedAt: Nullable<String>.value("purchased_at"),
                        sellerAccountId: Nullable<String>.value("seller_account_id"),
                        service: Nullable<String>.value("service"),
                        shipFrom: Nullable<ShipmentLabelAddress>.value(ShipmentLabelAddress(
                            city: "city",
                            country: ShipmentLabelAddressCountry.us,
                            line1: "line1",
                            line2: Nullable<String>.value("line2"),
                            name: "name",
                            phone: Nullable<String>.value("phone"),
                            postalCode: "postal_code",
                            state: "state"
                        )),
                        source: ShipmentLabelSource.whop,
                        status: ShipmentLabelStatus.awaitingPayment,
                        trackingNumber: Nullable<String>.value("tracking_number"),
                        trackingUrl: Nullable<String>.value("tracking_url"),
                        variantId: Nullable<String>.value("variant_id")
                    )),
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
                    parcel: Nullable<ShipmentLabelParcel>.value(ShipmentLabelParcel(
                        dimensionUnit: ShipmentLabelParcelDimensionUnit.in,
                        height: 1.1,
                        length: 1.1,
                        packageType: ShipmentLabelParcelPackageType.box,
                        weight: 1.1,
                        weightUnit: ShipmentLabelParcelWeightUnit.oz,
                        width: 1.1
                    )),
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
                    updatedAt: "updated_at"
                ),
                Shipment(
                    accountId: "account_id",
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
                    label: Nullable<ShipmentLabel>.value(ShipmentLabel(
                        amount: Nullable<Money>.value(Money(
                            amount: "amount",
                            currency: "currency",
                            decimals: 1,
                            displayDecimals: 1
                        )),
                        carrier: Nullable<String>.value("carrier"),
                        checkoutConfigurationId: Nullable<String>.value("checkout_configuration_id"),
                        labelFormat: Nullable<ShipmentLabelLabelFormat>.value(ShipmentLabelLabelFormat.pdf),
                        labelUrl: Nullable<String>.value("label_url"),
                        paymentId: Nullable<String>.value("payment_id"),
                        purchasedAt: Nullable<String>.value("purchased_at"),
                        sellerAccountId: Nullable<String>.value("seller_account_id"),
                        service: Nullable<String>.value("service"),
                        shipFrom: Nullable<ShipmentLabelAddress>.value(ShipmentLabelAddress(
                            city: "city",
                            country: ShipmentLabelAddressCountry.us,
                            line1: "line1",
                            line2: Nullable<String>.value("line2"),
                            name: "name",
                            phone: Nullable<String>.value("phone"),
                            postalCode: "postal_code",
                            state: "state"
                        )),
                        source: ShipmentLabelSource.whop,
                        status: ShipmentLabelStatus.awaitingPayment,
                        trackingNumber: Nullable<String>.value("tracking_number"),
                        trackingUrl: Nullable<String>.value("tracking_url"),
                        variantId: Nullable<String>.value("variant_id")
                    )),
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
                    parcel: Nullable<ShipmentLabelParcel>.value(ShipmentLabelParcel(
                        dimensionUnit: ShipmentLabelParcelDimensionUnit.in,
                        height: 1.1,
                        length: 1.1,
                        packageType: ShipmentLabelParcelPackageType.box,
                        weight: 1.1,
                        weightUnit: ShipmentLabelParcelWeightUnit.oz,
                        width: 1.1
                    )),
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
                  "label": {
                    "amount": {
                      "amount": "-1234.56",
                      "currency": "usd",
                      "decimals": 2,
                      "display_decimals": 2
                    },
                    "carrier": "ups",
                    "checkout_configuration_id": "checkout_configuration_id",
                    "label_format": "pdf",
                    "label_url": "label_url",
                    "payment_id": "pay_xxxxxxxxxxxxxx",
                    "purchased_at": "purchased_at",
                    "seller_account_id": "seller_account_id",
                    "service": "service",
                    "ship_from": {
                      "city": "San Francisco",
                      "country": "US",
                      "line1": "1 Market St",
                      "line2": "line2",
                      "name": "Shop",
                      "phone": "phone",
                      "postal_code": "94105",
                      "state": "CA"
                    },
                    "source": "whop",
                    "status": "awaiting_payment",
                    "tracking_number": "9400111899223197428490",
                    "tracking_url": "https://track.aftership.com/trk_xxxxxxxxxxxxxx",
                    "variant_id": "variant_id"
                  },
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
                  "parcel": {
                    "dimension_unit": "in",
                    "height": 4,
                    "length": 6,
                    "package_type": "box",
                    "weight": 16,
                    "weight_unit": "oz",
                    "width": 6
                  },
                  "payment_ids": [
                    "pay_xxxxxxxxxxxxxx"
                  ],
                  "product": {
                    "id": "prod_xxxxxxxxxxxxxx",
                    "image_url": "image_url",
                    "title": "Persevering actuating local..."
                  },
                  "status": "unknown",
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
            label: Nullable<ShipmentLabel>.value(ShipmentLabel(
                amount: Nullable<Money>.value(Money(
                    amount: "-1234.56",
                    currency: "usd",
                    decimals: 2,
                    displayDecimals: 2
                )),
                carrier: Nullable<String>.value("ups"),
                checkoutConfigurationId: Nullable<String>.value("checkout_configuration_id"),
                labelFormat: Nullable<ShipmentLabelLabelFormat>.value(ShipmentLabelLabelFormat.pdf),
                labelUrl: Nullable<String>.value("label_url"),
                paymentId: Nullable<String>.value("pay_xxxxxxxxxxxxxx"),
                purchasedAt: Nullable<String>.value("purchased_at"),
                sellerAccountId: Nullable<String>.value("seller_account_id"),
                service: Nullable<String>.value("service"),
                shipFrom: Nullable<ShipmentLabelAddress>.value(ShipmentLabelAddress(
                    city: "San Francisco",
                    country: ShipmentLabelAddressCountry.us,
                    line1: "1 Market St",
                    line2: Nullable<String>.value("line2"),
                    name: "Shop",
                    phone: Nullable<String>.value("phone"),
                    postalCode: "94105",
                    state: "CA"
                )),
                source: ShipmentLabelSource.whop,
                status: ShipmentLabelStatus.awaitingPayment,
                trackingNumber: Nullable<String>.value("9400111899223197428490"),
                trackingUrl: Nullable<String>.value("https://track.aftership.com/trk_xxxxxxxxxxxxxx"),
                variantId: Nullable<String>.value("variant_id")
            )),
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
            parcel: Nullable<ShipmentLabelParcel>.value(ShipmentLabelParcel(
                dimensionUnit: ShipmentLabelParcelDimensionUnit.in,
                height: 4,
                length: 6,
                packageType: ShipmentLabelParcelPackageType.box,
                weight: 16,
                weightUnit: ShipmentLabelParcelWeightUnit.oz,
                width: 6
            )),
            paymentIds: [
                "pay_xxxxxxxxxxxxxx"
            ],
            product: Nullable<ShipmentProduct>.value(ShipmentProduct(
                id: "prod_xxxxxxxxxxxxxx",
                imageUrl: Nullable<String>.value("image_url"),
                title: "Persevering actuating local..."
            )),
            status: ShipmentStatus.unknown,
            updatedAt: "2026-01-01T12:00:00.000Z"
        )
        let response = try await client.shipments.create(
            request: .init(
                label: CreateShipmentsRequestLabel(

                ),
                lineItems: [
                    CreateShipmentsRequestLineItemsItem(
                        lineItemId: "li_xxxxxxxxxxxxxx"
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
                  "label": {
                    "amount": {
                      "amount": "amount",
                      "currency": "currency",
                      "decimals": 1,
                      "display_decimals": 1
                    },
                    "carrier": "carrier",
                    "checkout_configuration_id": "checkout_configuration_id",
                    "label_format": "pdf",
                    "label_url": "label_url",
                    "payment_id": "payment_id",
                    "purchased_at": "purchased_at",
                    "seller_account_id": "seller_account_id",
                    "service": "service",
                    "ship_from": {
                      "city": "city",
                      "country": "US",
                      "line1": "line1",
                      "line2": "line2",
                      "name": "name",
                      "phone": "phone",
                      "postal_code": "postal_code",
                      "state": "state"
                    },
                    "source": "whop",
                    "status": "awaiting_payment",
                    "tracking_number": "tracking_number",
                    "tracking_url": "tracking_url",
                    "variant_id": "variant_id"
                  },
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
                  "parcel": {
                    "dimension_unit": "in",
                    "height": 1.1,
                    "length": 1.1,
                    "package_type": "box",
                    "weight": 1.1,
                    "weight_unit": "oz",
                    "width": 1.1
                  },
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
            label: Nullable<ShipmentLabel>.value(ShipmentLabel(
                amount: Nullable<Money>.value(Money(
                    amount: "amount",
                    currency: "currency",
                    decimals: 1,
                    displayDecimals: 1
                )),
                carrier: Nullable<String>.value("carrier"),
                checkoutConfigurationId: Nullable<String>.value("checkout_configuration_id"),
                labelFormat: Nullable<ShipmentLabelLabelFormat>.value(ShipmentLabelLabelFormat.pdf),
                labelUrl: Nullable<String>.value("label_url"),
                paymentId: Nullable<String>.value("payment_id"),
                purchasedAt: Nullable<String>.value("purchased_at"),
                sellerAccountId: Nullable<String>.value("seller_account_id"),
                service: Nullable<String>.value("service"),
                shipFrom: Nullable<ShipmentLabelAddress>.value(ShipmentLabelAddress(
                    city: "city",
                    country: ShipmentLabelAddressCountry.us,
                    line1: "line1",
                    line2: Nullable<String>.value("line2"),
                    name: "name",
                    phone: Nullable<String>.value("phone"),
                    postalCode: "postal_code",
                    state: "state"
                )),
                source: ShipmentLabelSource.whop,
                status: ShipmentLabelStatus.awaitingPayment,
                trackingNumber: Nullable<String>.value("tracking_number"),
                trackingUrl: Nullable<String>.value("tracking_url"),
                variantId: Nullable<String>.value("variant_id")
            )),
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
            parcel: Nullable<ShipmentLabelParcel>.value(ShipmentLabelParcel(
                dimensionUnit: ShipmentLabelParcelDimensionUnit.in,
                height: 1.1,
                length: 1.1,
                packageType: ShipmentLabelParcelPackageType.box,
                weight: 1.1,
                weightUnit: ShipmentLabelParcelWeightUnit.oz,
                width: 1.1
            )),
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
            updatedAt: "updated_at"
        )
        let response = try await client.shipments.create(
            request: .init(
                label: CreateShipmentsRequestLabel(

                ),
                lineItems: [
                    CreateShipmentsRequestLineItemsItem(
                        lineItemId: "line_item_id"
                    ),
                    CreateShipmentsRequestLineItemsItem(
                        lineItemId: "line_item_id"
                    )
                ]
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
                    "label": {
                      "amount": {
                        "amount": "-1234.56",
                        "currency": "usd",
                        "decimals": 2,
                        "display_decimals": 2
                      },
                      "carrier": "ups",
                      "checkout_configuration_id": "checkout_configuration_id",
                      "label_format": "pdf",
                      "label_url": "label_url",
                      "payment_id": "pay_xxxxxxxxxxxxxx",
                      "purchased_at": "purchased_at",
                      "seller_account_id": "seller_account_id",
                      "service": "service",
                      "ship_from": {
                        "city": "San Francisco",
                        "country": "US",
                        "line1": "1 Market St",
                        "line2": null,
                        "name": "Shop",
                        "phone": null,
                        "postal_code": "94105",
                        "state": "CA"
                      },
                      "source": "whop",
                      "status": "awaiting_payment",
                      "tracking_number": "9400111899223197428490",
                      "tracking_url": "https://track.aftership.com/trk_xxxxxxxxxxxxxx",
                      "variant_id": "variant_id"
                    },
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
                    "parcel": {
                      "dimension_unit": "in",
                      "height": 4,
                      "length": 6,
                      "package_type": "box",
                      "weight": 16,
                      "weight_unit": "oz",
                      "width": 6
                    },
                    "payment_ids": [
                      "pay_xxxxxxxxxxxxxx"
                    ],
                    "product": {
                      "id": "prod_xxxxxxxxxxxxxx",
                      "image_url": "image_url",
                      "title": "Persevering actuating local..."
                    },
                    "status": "unknown",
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
                label: Nullable<ShipmentLabel>.value(ShipmentLabel(
                    amount: Nullable<Money>.value(Money(
                        amount: "-1234.56",
                        currency: "usd",
                        decimals: 2,
                        displayDecimals: 2
                    )),
                    carrier: Nullable<String>.value("ups"),
                    checkoutConfigurationId: Nullable<String>.value("checkout_configuration_id"),
                    labelFormat: Nullable<ShipmentLabelLabelFormat>.value(ShipmentLabelLabelFormat.pdf),
                    labelUrl: Nullable<String>.value("label_url"),
                    paymentId: Nullable<String>.value("pay_xxxxxxxxxxxxxx"),
                    purchasedAt: Nullable<String>.value("purchased_at"),
                    sellerAccountId: Nullable<String>.value("seller_account_id"),
                    service: Nullable<String>.value("service"),
                    shipFrom: Nullable<ShipmentLabelAddress>.value(ShipmentLabelAddress(
                        city: "San Francisco",
                        country: ShipmentLabelAddressCountry.us,
                        line1: "1 Market St",
                        line2: .null,
                        name: "Shop",
                        phone: .null,
                        postalCode: "94105",
                        state: "CA"
                    )),
                    source: ShipmentLabelSource.whop,
                    status: ShipmentLabelStatus.awaitingPayment,
                    trackingNumber: Nullable<String>.value("9400111899223197428490"),
                    trackingUrl: Nullable<String>.value("https://track.aftership.com/trk_xxxxxxxxxxxxxx"),
                    variantId: Nullable<String>.value("variant_id")
                )),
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
                parcel: Nullable<ShipmentLabelParcel>.value(ShipmentLabelParcel(
                    dimensionUnit: ShipmentLabelParcelDimensionUnit.in,
                    height: 4,
                    length: 6,
                    packageType: ShipmentLabelParcelPackageType.box,
                    weight: 16,
                    weightUnit: ShipmentLabelParcelWeightUnit.oz,
                    width: 6
                )),
                paymentIds: [
                    "pay_xxxxxxxxxxxxxx"
                ],
                product: Nullable<ShipmentProduct>.value(ShipmentProduct(
                    id: "prod_xxxxxxxxxxxxxx",
                    imageUrl: Nullable<String>.value("image_url"),
                    title: "Persevering actuating local..."
                )),
                status: ShipmentStatus.unknown,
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
                    "label": {
                      "amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "carrier": "carrier",
                      "checkout_configuration_id": "checkout_configuration_id",
                      "label_format": "pdf",
                      "label_url": "label_url",
                      "payment_id": "payment_id",
                      "purchased_at": "purchased_at",
                      "seller_account_id": "seller_account_id",
                      "service": "service",
                      "ship_from": {
                        "city": "city",
                        "country": "US",
                        "line1": "line1",
                        "line2": "line2",
                        "name": "name",
                        "phone": "phone",
                        "postal_code": "postal_code",
                        "state": "state"
                      },
                      "source": "whop",
                      "status": "awaiting_payment",
                      "tracking_number": "tracking_number",
                      "tracking_url": "tracking_url",
                      "variant_id": "variant_id"
                    },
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
                    "parcel": {
                      "dimension_unit": "in",
                      "height": 1.1,
                      "length": 1.1,
                      "package_type": "box",
                      "weight": 1.1,
                      "weight_unit": "oz",
                      "width": 1.1
                    },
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
                label: Nullable<ShipmentLabel>.value(ShipmentLabel(
                    amount: Nullable<Money>.value(Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    )),
                    carrier: Nullable<String>.value("carrier"),
                    checkoutConfigurationId: Nullable<String>.value("checkout_configuration_id"),
                    labelFormat: Nullable<ShipmentLabelLabelFormat>.value(ShipmentLabelLabelFormat.pdf),
                    labelUrl: Nullable<String>.value("label_url"),
                    paymentId: Nullable<String>.value("payment_id"),
                    purchasedAt: Nullable<String>.value("purchased_at"),
                    sellerAccountId: Nullable<String>.value("seller_account_id"),
                    service: Nullable<String>.value("service"),
                    shipFrom: Nullable<ShipmentLabelAddress>.value(ShipmentLabelAddress(
                        city: "city",
                        country: ShipmentLabelAddressCountry.us,
                        line1: "line1",
                        line2: Nullable<String>.value("line2"),
                        name: "name",
                        phone: Nullable<String>.value("phone"),
                        postalCode: "postal_code",
                        state: "state"
                    )),
                    source: ShipmentLabelSource.whop,
                    status: ShipmentLabelStatus.awaitingPayment,
                    trackingNumber: Nullable<String>.value("tracking_number"),
                    trackingUrl: Nullable<String>.value("tracking_url"),
                    variantId: Nullable<String>.value("variant_id")
                )),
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
                parcel: Nullable<ShipmentLabelParcel>.value(ShipmentLabelParcel(
                    dimensionUnit: ShipmentLabelParcelDimensionUnit.in,
                    height: 1.1,
                    length: 1.1,
                    packageType: ShipmentLabelParcelPackageType.box,
                    weight: 1.1,
                    weightUnit: ShipmentLabelParcelWeightUnit.oz,
                    width: 1.1
                )),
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

    @Test func createQuote1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "data": [
                    {
                      "amount": {
                        "amount": "-1234.56",
                        "currency": "usd",
                        "decimals": 2,
                        "display_decimals": 2
                      },
                      "carrier": "USPS",
                      "estimated_days": 5,
                      "id": "rate_xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx",
                      "name": "USPS Ground Advantage",
                      "service": "GroundAdvantage"
                    }
                  ]
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = CreateQuoteShipmentsResponse(
            data: [
                ShipmentRate(
                    amount: Money(
                        amount: "-1234.56",
                        currency: "usd",
                        decimals: 2,
                        displayDecimals: 2
                    ),
                    carrier: "USPS",
                    estimatedDays: Nullable<Int>.value(5),
                    id: "rate_xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx",
                    name: "USPS Ground Advantage",
                    service: "GroundAdvantage"
                )
            ]
        )
        let response = try await client.shipments.createQuote(
            request: .init(
                parcel: CreateQuoteShipmentsRequestParcel(
                    dimensionUnit: .in,
                    length: 6,
                    weight: 16,
                    weightUnit: .oz,
                    width: 6
                ),
                shipFrom: CreateQuoteShipmentsRequestShipFrom(
                    city: "San Francisco",
                    country: .us,
                    line1: "1 Market St",
                    name: "Shop",
                    postalCode: "94105",
                    state: "CA"
                )
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func createQuote2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "data": [
                    {
                      "amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "carrier": "carrier",
                      "estimated_days": 1,
                      "id": "id",
                      "name": "name",
                      "service": "service"
                    },
                    {
                      "amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "carrier": "carrier",
                      "estimated_days": 1,
                      "id": "id",
                      "name": "name",
                      "service": "service"
                    }
                  ]
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = CreateQuoteShipmentsResponse(
            data: [
                ShipmentRate(
                    amount: Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    ),
                    carrier: "carrier",
                    estimatedDays: Nullable<Int>.value(1),
                    id: "id",
                    name: "name",
                    service: "service"
                ),
                ShipmentRate(
                    amount: Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    ),
                    carrier: "carrier",
                    estimatedDays: Nullable<Int>.value(1),
                    id: "id",
                    name: "name",
                    service: "service"
                )
            ]
        )
        let response = try await client.shipments.createQuote(
            request: .init(
                parcel: CreateQuoteShipmentsRequestParcel(
                    dimensionUnit: .in,
                    length: 1.1,
                    weight: 1.1,
                    weightUnit: .oz,
                    width: 1.1
                ),
                shipFrom: CreateQuoteShipmentsRequestShipFrom(
                    city: "city",
                    country: .us,
                    line1: "line1",
                    name: "name",
                    postalCode: "postal_code",
                    state: "state"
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
                  "label": {
                    "amount": {
                      "amount": "-1234.56",
                      "currency": "usd",
                      "decimals": 2,
                      "display_decimals": 2
                    },
                    "carrier": "ups",
                    "checkout_configuration_id": "checkout_configuration_id",
                    "label_format": "pdf",
                    "label_url": "label_url",
                    "payment_id": "pay_xxxxxxxxxxxxxx",
                    "purchased_at": "purchased_at",
                    "seller_account_id": "seller_account_id",
                    "service": "service",
                    "ship_from": {
                      "city": "San Francisco",
                      "country": "US",
                      "line1": "1 Market St",
                      "line2": "line2",
                      "name": "Shop",
                      "phone": "phone",
                      "postal_code": "94105",
                      "state": "CA"
                    },
                    "source": "whop",
                    "status": "awaiting_payment",
                    "tracking_number": "9400111899223197428490",
                    "tracking_url": "https://track.aftership.com/trk_xxxxxxxxxxxxxx",
                    "variant_id": "variant_id"
                  },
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
                  "parcel": {
                    "dimension_unit": "in",
                    "height": 4,
                    "length": 6,
                    "package_type": "box",
                    "weight": 16,
                    "weight_unit": "oz",
                    "width": 6
                  },
                  "payment_ids": [
                    "pay_xxxxxxxxxxxxxx"
                  ],
                  "product": {
                    "id": "prod_xxxxxxxxxxxxxx",
                    "image_url": "image_url",
                    "title": "Persevering actuating local..."
                  },
                  "status": "unknown",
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
            label: Nullable<ShipmentLabel>.value(ShipmentLabel(
                amount: Nullable<Money>.value(Money(
                    amount: "-1234.56",
                    currency: "usd",
                    decimals: 2,
                    displayDecimals: 2
                )),
                carrier: Nullable<String>.value("ups"),
                checkoutConfigurationId: Nullable<String>.value("checkout_configuration_id"),
                labelFormat: Nullable<ShipmentLabelLabelFormat>.value(ShipmentLabelLabelFormat.pdf),
                labelUrl: Nullable<String>.value("label_url"),
                paymentId: Nullable<String>.value("pay_xxxxxxxxxxxxxx"),
                purchasedAt: Nullable<String>.value("purchased_at"),
                sellerAccountId: Nullable<String>.value("seller_account_id"),
                service: Nullable<String>.value("service"),
                shipFrom: Nullable<ShipmentLabelAddress>.value(ShipmentLabelAddress(
                    city: "San Francisco",
                    country: ShipmentLabelAddressCountry.us,
                    line1: "1 Market St",
                    line2: Nullable<String>.value("line2"),
                    name: "Shop",
                    phone: Nullable<String>.value("phone"),
                    postalCode: "94105",
                    state: "CA"
                )),
                source: ShipmentLabelSource.whop,
                status: ShipmentLabelStatus.awaitingPayment,
                trackingNumber: Nullable<String>.value("9400111899223197428490"),
                trackingUrl: Nullable<String>.value("https://track.aftership.com/trk_xxxxxxxxxxxxxx"),
                variantId: Nullable<String>.value("variant_id")
            )),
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
            parcel: Nullable<ShipmentLabelParcel>.value(ShipmentLabelParcel(
                dimensionUnit: ShipmentLabelParcelDimensionUnit.in,
                height: 4,
                length: 6,
                packageType: ShipmentLabelParcelPackageType.box,
                weight: 16,
                weightUnit: ShipmentLabelParcelWeightUnit.oz,
                width: 6
            )),
            paymentIds: [
                "pay_xxxxxxxxxxxxxx"
            ],
            product: Nullable<ShipmentProduct>.value(ShipmentProduct(
                id: "prod_xxxxxxxxxxxxxx",
                imageUrl: Nullable<String>.value("image_url"),
                title: "Persevering actuating local..."
            )),
            status: ShipmentStatus.unknown,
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
                  "label": {
                    "amount": {
                      "amount": "amount",
                      "currency": "currency",
                      "decimals": 1,
                      "display_decimals": 1
                    },
                    "carrier": "carrier",
                    "checkout_configuration_id": "checkout_configuration_id",
                    "label_format": "pdf",
                    "label_url": "label_url",
                    "payment_id": "payment_id",
                    "purchased_at": "purchased_at",
                    "seller_account_id": "seller_account_id",
                    "service": "service",
                    "ship_from": {
                      "city": "city",
                      "country": "US",
                      "line1": "line1",
                      "line2": "line2",
                      "name": "name",
                      "phone": "phone",
                      "postal_code": "postal_code",
                      "state": "state"
                    },
                    "source": "whop",
                    "status": "awaiting_payment",
                    "tracking_number": "tracking_number",
                    "tracking_url": "tracking_url",
                    "variant_id": "variant_id"
                  },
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
                  "parcel": {
                    "dimension_unit": "in",
                    "height": 1.1,
                    "length": 1.1,
                    "package_type": "box",
                    "weight": 1.1,
                    "weight_unit": "oz",
                    "width": 1.1
                  },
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
            label: Nullable<ShipmentLabel>.value(ShipmentLabel(
                amount: Nullable<Money>.value(Money(
                    amount: "amount",
                    currency: "currency",
                    decimals: 1,
                    displayDecimals: 1
                )),
                carrier: Nullable<String>.value("carrier"),
                checkoutConfigurationId: Nullable<String>.value("checkout_configuration_id"),
                labelFormat: Nullable<ShipmentLabelLabelFormat>.value(ShipmentLabelLabelFormat.pdf),
                labelUrl: Nullable<String>.value("label_url"),
                paymentId: Nullable<String>.value("payment_id"),
                purchasedAt: Nullable<String>.value("purchased_at"),
                sellerAccountId: Nullable<String>.value("seller_account_id"),
                service: Nullable<String>.value("service"),
                shipFrom: Nullable<ShipmentLabelAddress>.value(ShipmentLabelAddress(
                    city: "city",
                    country: ShipmentLabelAddressCountry.us,
                    line1: "line1",
                    line2: Nullable<String>.value("line2"),
                    name: "name",
                    phone: Nullable<String>.value("phone"),
                    postalCode: "postal_code",
                    state: "state"
                )),
                source: ShipmentLabelSource.whop,
                status: ShipmentLabelStatus.awaitingPayment,
                trackingNumber: Nullable<String>.value("tracking_number"),
                trackingUrl: Nullable<String>.value("tracking_url"),
                variantId: Nullable<String>.value("variant_id")
            )),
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
            parcel: Nullable<ShipmentLabelParcel>.value(ShipmentLabelParcel(
                dimensionUnit: ShipmentLabelParcelDimensionUnit.in,
                height: 1.1,
                length: 1.1,
                packageType: ShipmentLabelParcelPackageType.box,
                weight: 1.1,
                weightUnit: ShipmentLabelParcelWeightUnit.oz,
                width: 1.1
            )),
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
                  "label": {
                    "amount": {
                      "amount": "-1234.56",
                      "currency": "usd",
                      "decimals": 2,
                      "display_decimals": 2
                    },
                    "carrier": "ups",
                    "checkout_configuration_id": "checkout_configuration_id",
                    "label_format": "pdf",
                    "label_url": "label_url",
                    "payment_id": "pay_xxxxxxxxxxxxxx",
                    "purchased_at": "purchased_at",
                    "seller_account_id": "seller_account_id",
                    "service": "service",
                    "ship_from": {
                      "city": "San Francisco",
                      "country": "US",
                      "line1": "1 Market St",
                      "line2": "line2",
                      "name": "Shop",
                      "phone": "phone",
                      "postal_code": "94105",
                      "state": "CA"
                    },
                    "source": "whop",
                    "status": "awaiting_payment",
                    "tracking_number": "9400111899223197428490",
                    "tracking_url": "https://track.aftership.com/trk_xxxxxxxxxxxxxx",
                    "variant_id": "variant_id"
                  },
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
                  "parcel": {
                    "dimension_unit": "in",
                    "height": 4,
                    "length": 6,
                    "package_type": "box",
                    "weight": 16,
                    "weight_unit": "oz",
                    "width": 6
                  },
                  "payment_ids": [
                    "pay_xxxxxxxxxxxxxx"
                  ],
                  "product": {
                    "id": "prod_xxxxxxxxxxxxxx",
                    "image_url": "image_url",
                    "title": "Persevering actuating local..."
                  },
                  "status": "unknown",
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
            label: Nullable<ShipmentLabel>.value(ShipmentLabel(
                amount: Nullable<Money>.value(Money(
                    amount: "-1234.56",
                    currency: "usd",
                    decimals: 2,
                    displayDecimals: 2
                )),
                carrier: Nullable<String>.value("ups"),
                checkoutConfigurationId: Nullable<String>.value("checkout_configuration_id"),
                labelFormat: Nullable<ShipmentLabelLabelFormat>.value(ShipmentLabelLabelFormat.pdf),
                labelUrl: Nullable<String>.value("label_url"),
                paymentId: Nullable<String>.value("pay_xxxxxxxxxxxxxx"),
                purchasedAt: Nullable<String>.value("purchased_at"),
                sellerAccountId: Nullable<String>.value("seller_account_id"),
                service: Nullable<String>.value("service"),
                shipFrom: Nullable<ShipmentLabelAddress>.value(ShipmentLabelAddress(
                    city: "San Francisco",
                    country: ShipmentLabelAddressCountry.us,
                    line1: "1 Market St",
                    line2: Nullable<String>.value("line2"),
                    name: "Shop",
                    phone: Nullable<String>.value("phone"),
                    postalCode: "94105",
                    state: "CA"
                )),
                source: ShipmentLabelSource.whop,
                status: ShipmentLabelStatus.awaitingPayment,
                trackingNumber: Nullable<String>.value("9400111899223197428490"),
                trackingUrl: Nullable<String>.value("https://track.aftership.com/trk_xxxxxxxxxxxxxx"),
                variantId: Nullable<String>.value("variant_id")
            )),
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
            parcel: Nullable<ShipmentLabelParcel>.value(ShipmentLabelParcel(
                dimensionUnit: ShipmentLabelParcelDimensionUnit.in,
                height: 4,
                length: 6,
                packageType: ShipmentLabelParcelPackageType.box,
                weight: 16,
                weightUnit: ShipmentLabelParcelWeightUnit.oz,
                width: 6
            )),
            paymentIds: [
                "pay_xxxxxxxxxxxxxx"
            ],
            product: Nullable<ShipmentProduct>.value(ShipmentProduct(
                id: "prod_xxxxxxxxxxxxxx",
                imageUrl: Nullable<String>.value("image_url"),
                title: "Persevering actuating local..."
            )),
            status: ShipmentStatus.unknown,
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
                  "label": {
                    "amount": {
                      "amount": "amount",
                      "currency": "currency",
                      "decimals": 1,
                      "display_decimals": 1
                    },
                    "carrier": "carrier",
                    "checkout_configuration_id": "checkout_configuration_id",
                    "label_format": "pdf",
                    "label_url": "label_url",
                    "payment_id": "payment_id",
                    "purchased_at": "purchased_at",
                    "seller_account_id": "seller_account_id",
                    "service": "service",
                    "ship_from": {
                      "city": "city",
                      "country": "US",
                      "line1": "line1",
                      "line2": "line2",
                      "name": "name",
                      "phone": "phone",
                      "postal_code": "postal_code",
                      "state": "state"
                    },
                    "source": "whop",
                    "status": "awaiting_payment",
                    "tracking_number": "tracking_number",
                    "tracking_url": "tracking_url",
                    "variant_id": "variant_id"
                  },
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
                  "parcel": {
                    "dimension_unit": "in",
                    "height": 1.1,
                    "length": 1.1,
                    "package_type": "box",
                    "weight": 1.1,
                    "weight_unit": "oz",
                    "width": 1.1
                  },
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
            label: Nullable<ShipmentLabel>.value(ShipmentLabel(
                amount: Nullable<Money>.value(Money(
                    amount: "amount",
                    currency: "currency",
                    decimals: 1,
                    displayDecimals: 1
                )),
                carrier: Nullable<String>.value("carrier"),
                checkoutConfigurationId: Nullable<String>.value("checkout_configuration_id"),
                labelFormat: Nullable<ShipmentLabelLabelFormat>.value(ShipmentLabelLabelFormat.pdf),
                labelUrl: Nullable<String>.value("label_url"),
                paymentId: Nullable<String>.value("payment_id"),
                purchasedAt: Nullable<String>.value("purchased_at"),
                sellerAccountId: Nullable<String>.value("seller_account_id"),
                service: Nullable<String>.value("service"),
                shipFrom: Nullable<ShipmentLabelAddress>.value(ShipmentLabelAddress(
                    city: "city",
                    country: ShipmentLabelAddressCountry.us,
                    line1: "line1",
                    line2: Nullable<String>.value("line2"),
                    name: "name",
                    phone: Nullable<String>.value("phone"),
                    postalCode: "postal_code",
                    state: "state"
                )),
                source: ShipmentLabelSource.whop,
                status: ShipmentLabelStatus.awaitingPayment,
                trackingNumber: Nullable<String>.value("tracking_number"),
                trackingUrl: Nullable<String>.value("tracking_url"),
                variantId: Nullable<String>.value("variant_id")
            )),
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
            parcel: Nullable<ShipmentLabelParcel>.value(ShipmentLabelParcel(
                dimensionUnit: ShipmentLabelParcelDimensionUnit.in,
                height: 1.1,
                length: 1.1,
                packageType: ShipmentLabelParcelPackageType.box,
                weight: 1.1,
                weightUnit: ShipmentLabelParcelWeightUnit.oz,
                width: 1.1
            )),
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
            updatedAt: "updated_at"
        )
        let response = try await client.shipments.update(
            id: "id",
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func voidLabel1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "account_id": "biz_xxxxxxxxxxxxxx",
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
                  "label": {
                    "amount": {
                      "amount": "-1234.56",
                      "currency": "usd",
                      "decimals": 2,
                      "display_decimals": 2
                    },
                    "carrier": "ups",
                    "checkout_configuration_id": "checkout_configuration_id",
                    "label_format": "pdf",
                    "label_url": "label_url",
                    "payment_id": "pay_xxxxxxxxxxxxxx",
                    "purchased_at": "purchased_at",
                    "seller_account_id": "seller_account_id",
                    "service": "service",
                    "ship_from": {
                      "city": "San Francisco",
                      "country": "US",
                      "line1": "1 Market St",
                      "line2": "line2",
                      "name": "Shop",
                      "phone": "phone",
                      "postal_code": "94105",
                      "state": "CA"
                    },
                    "source": "whop",
                    "status": "awaiting_payment",
                    "tracking_number": "9400111899223197428490",
                    "tracking_url": "https://track.aftership.com/trk_xxxxxxxxxxxxxx",
                    "variant_id": "variant_id"
                  },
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
                  "parcel": {
                    "dimension_unit": "in",
                    "height": 4,
                    "length": 6,
                    "package_type": "box",
                    "weight": 16,
                    "weight_unit": "oz",
                    "width": 6
                  },
                  "payment_ids": [
                    "pay_xxxxxxxxxxxxxx"
                  ],
                  "product": {
                    "id": "prod_xxxxxxxxxxxxxx",
                    "image_url": "image_url",
                    "title": "Persevering actuating local..."
                  },
                  "status": "unknown",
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
            label: Nullable<ShipmentLabel>.value(ShipmentLabel(
                amount: Nullable<Money>.value(Money(
                    amount: "-1234.56",
                    currency: "usd",
                    decimals: 2,
                    displayDecimals: 2
                )),
                carrier: Nullable<String>.value("ups"),
                checkoutConfigurationId: Nullable<String>.value("checkout_configuration_id"),
                labelFormat: Nullable<ShipmentLabelLabelFormat>.value(ShipmentLabelLabelFormat.pdf),
                labelUrl: Nullable<String>.value("label_url"),
                paymentId: Nullable<String>.value("pay_xxxxxxxxxxxxxx"),
                purchasedAt: Nullable<String>.value("purchased_at"),
                sellerAccountId: Nullable<String>.value("seller_account_id"),
                service: Nullable<String>.value("service"),
                shipFrom: Nullable<ShipmentLabelAddress>.value(ShipmentLabelAddress(
                    city: "San Francisco",
                    country: ShipmentLabelAddressCountry.us,
                    line1: "1 Market St",
                    line2: Nullable<String>.value("line2"),
                    name: "Shop",
                    phone: Nullable<String>.value("phone"),
                    postalCode: "94105",
                    state: "CA"
                )),
                source: ShipmentLabelSource.whop,
                status: ShipmentLabelStatus.awaitingPayment,
                trackingNumber: Nullable<String>.value("9400111899223197428490"),
                trackingUrl: Nullable<String>.value("https://track.aftership.com/trk_xxxxxxxxxxxxxx"),
                variantId: Nullable<String>.value("variant_id")
            )),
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
            parcel: Nullable<ShipmentLabelParcel>.value(ShipmentLabelParcel(
                dimensionUnit: ShipmentLabelParcelDimensionUnit.in,
                height: 4,
                length: 6,
                packageType: ShipmentLabelParcelPackageType.box,
                weight: 16,
                weightUnit: ShipmentLabelParcelWeightUnit.oz,
                width: 6
            )),
            paymentIds: [
                "pay_xxxxxxxxxxxxxx"
            ],
            product: Nullable<ShipmentProduct>.value(ShipmentProduct(
                id: "prod_xxxxxxxxxxxxxx",
                imageUrl: Nullable<String>.value("image_url"),
                title: "Persevering actuating local..."
            )),
            status: ShipmentStatus.unknown,
            updatedAt: "2026-01-01T12:00:00.000Z"
        )
        let response = try await client.shipments.voidLabel(
            id: "id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func voidLabel2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "account_id": "account_id",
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
                  "label": {
                    "amount": {
                      "amount": "amount",
                      "currency": "currency",
                      "decimals": 1,
                      "display_decimals": 1
                    },
                    "carrier": "carrier",
                    "checkout_configuration_id": "checkout_configuration_id",
                    "label_format": "pdf",
                    "label_url": "label_url",
                    "payment_id": "payment_id",
                    "purchased_at": "purchased_at",
                    "seller_account_id": "seller_account_id",
                    "service": "service",
                    "ship_from": {
                      "city": "city",
                      "country": "US",
                      "line1": "line1",
                      "line2": "line2",
                      "name": "name",
                      "phone": "phone",
                      "postal_code": "postal_code",
                      "state": "state"
                    },
                    "source": "whop",
                    "status": "awaiting_payment",
                    "tracking_number": "tracking_number",
                    "tracking_url": "tracking_url",
                    "variant_id": "variant_id"
                  },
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
                  "parcel": {
                    "dimension_unit": "in",
                    "height": 1.1,
                    "length": 1.1,
                    "package_type": "box",
                    "weight": 1.1,
                    "weight_unit": "oz",
                    "width": 1.1
                  },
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
            label: Nullable<ShipmentLabel>.value(ShipmentLabel(
                amount: Nullable<Money>.value(Money(
                    amount: "amount",
                    currency: "currency",
                    decimals: 1,
                    displayDecimals: 1
                )),
                carrier: Nullable<String>.value("carrier"),
                checkoutConfigurationId: Nullable<String>.value("checkout_configuration_id"),
                labelFormat: Nullable<ShipmentLabelLabelFormat>.value(ShipmentLabelLabelFormat.pdf),
                labelUrl: Nullable<String>.value("label_url"),
                paymentId: Nullable<String>.value("payment_id"),
                purchasedAt: Nullable<String>.value("purchased_at"),
                sellerAccountId: Nullable<String>.value("seller_account_id"),
                service: Nullable<String>.value("service"),
                shipFrom: Nullable<ShipmentLabelAddress>.value(ShipmentLabelAddress(
                    city: "city",
                    country: ShipmentLabelAddressCountry.us,
                    line1: "line1",
                    line2: Nullable<String>.value("line2"),
                    name: "name",
                    phone: Nullable<String>.value("phone"),
                    postalCode: "postal_code",
                    state: "state"
                )),
                source: ShipmentLabelSource.whop,
                status: ShipmentLabelStatus.awaitingPayment,
                trackingNumber: Nullable<String>.value("tracking_number"),
                trackingUrl: Nullable<String>.value("tracking_url"),
                variantId: Nullable<String>.value("variant_id")
            )),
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
            parcel: Nullable<ShipmentLabelParcel>.value(ShipmentLabelParcel(
                dimensionUnit: ShipmentLabelParcelDimensionUnit.in,
                height: 1.1,
                length: 1.1,
                packageType: ShipmentLabelParcelPackageType.box,
                weight: 1.1,
                weightUnit: ShipmentLabelParcelWeightUnit.oz,
                width: 1.1
            )),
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
            updatedAt: "updated_at"
        )
        let response = try await client.shipments.voidLabel(
            id: "id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }
}
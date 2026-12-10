import Foundation
import Testing
import WhopSDK

@Suite("EventsClient Wire Tests") struct EventsClientWireTests {
    @Test func list1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "data": [
                    {
                      "context": {
                        "ad_campaign_id": "adcamp_xxxxxxxxxxxxxx",
                        "ad_click_id": "IwAR123",
                        "ad_click_type": "fbclid",
                        "ad_id": "ad_xxxxxxxxxxxxxx",
                        "ad_set_id": "adgrp_xxxxxxxxxxxxxx",
                        "utm_campaign": "brand",
                        "utm_content": "creative",
                        "utm_medium": "paid",
                        "utm_source": "google",
                        "utm_term": "keyword"
                      },
                      "currency": "usd",
                      "custom_name": "coating_deposit_paid",
                      "event_id": "evt_124",
                      "event_name": "pixel.custom",
                      "event_time": "2026-01-01T12:00:00Z",
                      "id": "evt_124",
                      "path": "/checkout/complete",
                      "person_id": "prsn_123",
                      "questions": [
                        {
                          "answer": "SUV",
                          "id": "q_2",
                          "key": "vehicle_type",
                          "options": [
                            "Truck"
                          ],
                          "question": "What vehicle are we detailing?",
                          "type": "custom"
                        }
                      ],
                      "referrer_url": "https://google.com",
                      "related": {
                        "account": {
                          "id": "biz_xxxxxxxxxxxxxx",
                          "logo_url": "https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx",
                          "route": "biz_xxxxxxxxxxxxxx",
                          "title": "Shine Time Auto Detailing"
                        },
                        "ad": {
                          "id": "ad_xxxxxxxxxxxxxx",
                          "thumbnail_url": "https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx",
                          "title": "Ceramic coating — before/after reel"
                        },
                        "ad_campaign": {
                          "id": "adcamp_xxxxxxxxxxxxxx",
                          "platform": "whop_ads",
                          "title": "Ceramic coating — spring push"
                        },
                        "ad_group": {
                          "id": "adgrp_xxxxxxxxxxxxxx",
                          "title": "Austin — SUV owners"
                        },
                        "app": {
                          "domain_id": "whopappdomain0000001",
                          "icon_url": "https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx",
                          "id": "app_xxxxxxxxxxxxxx",
                          "title": "Shine Time Booking"
                        },
                        "audience": {
                          "file_name": "shine-time-customers.csv",
                          "id": "adaud_xxxxxxxxxxxxxx",
                          "title": "Austin ceramic coating leads"
                        },
                        "line_items": [
                          {
                            "discount_amount": {
                              "amount": "-1234.56",
                              "currency": "usd",
                              "decimals": 2,
                              "display_decimals": 2
                            },
                            "id": "li_xxxxxxxxxxxxxx",
                            "label": "Credit card surcharge",
                            "product_id": "prod_xxxxxxxxxxxxxx",
                            "product_title": "Credit card surcharge",
                            "quantity": 1,
                            "refunded_quantity": 0,
                            "shippable_quantity": 1,
                            "shipped_quantity": 0,
                            "sku": null,
                            "subtotal": {
                              "amount": "-1234.56",
                              "currency": "usd",
                              "decimals": 2,
                              "display_decimals": 2
                            },
                            "variant_id": "plan_xxxxxxxxxxxxxx",
                            "variant_title": "Credit card surcharge"
                          }
                        ],
                        "payment": {
                          "card_brand": "visa",
                          "card_last4": "4242",
                          "id": "pay_xxxxxxxxxxxxxx",
                          "line_items": [
                            {
                              "discount_amount": {
                                "amount": "-1234.56",
                                "currency": "usd",
                                "decimals": 2,
                                "display_decimals": 2
                              },
                              "id": "li_xxxxxxxxxxxxxx",
                              "label": "Credit card surcharge",
                              "product_id": "prod_xxxxxxxxxxxxxx",
                              "product_title": "Credit card surcharge",
                              "quantity": 1,
                              "refunded_quantity": 0,
                              "shippable_quantity": 1,
                              "shipped_quantity": 0,
                              "sku": null,
                              "subtotal": {
                                "amount": "-1234.56",
                                "currency": "usd",
                                "decimals": 2,
                                "display_decimals": 2
                              },
                              "variant_id": "plan_xxxxxxxxxxxxxx",
                              "variant_title": "Credit card surcharge"
                            }
                          ],
                          "provider": "stripe"
                        },
                        "product": {
                          "id": "prod_xxxxxxxxxxxxxx",
                          "route": "ceramic-coating-package",
                          "title": "Ceramic Coating Package"
                        },
                        "user": {
                          "avatar_url": "https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx",
                          "id": "user_xxxxxxxxxxxxxx",
                          "name": "Dana Whitfield",
                          "username": "danawhitfield"
                        },
                        "variant": {
                          "billing_period": 30,
                          "currency": "usd",
                          "id": "plan_xxxxxxxxxxxxxx",
                          "initial_price": 0,
                          "renewal_price": 59,
                          "title": "Unlimited Wash Club"
                        }
                      },
                      "total_usd_amount": 249,
                      "url": "https://shinetime.example/checkout/complete",
                      "user": {
                        "city": "Austin",
                        "country": "US",
                        "email": "marcus@shinetime.example",
                        "first_name": "Dana",
                        "last_name": "Whitfield",
                        "name": "Dana Whitfield",
                        "phone": "5551234567"
                      },
                      "value": 249
                    }
                  ],
                  "page_info": {
                    "end_cursor": "cursor_end",
                    "has_next_page": false,
                    "has_previous_page": false,
                    "start_cursor": "cursor_start"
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
        let expectedResponse = ListEventsResponse(
            data: [
                ListEventsResponseDataItem(
                    context: Optional(Nullable<ListEventsResponseDataItemContext>.value(ListEventsResponseDataItemContext(
                        adCampaignId: Optional(Nullable<String>.value("adcamp_xxxxxxxxxxxxxx")),
                        adClickId: Optional(Nullable<String>.value("IwAR123")),
                        adClickType: Optional(Nullable<String>.value("fbclid")),
                        adId: Optional(Nullable<String>.value("ad_xxxxxxxxxxxxxx")),
                        adSetId: Optional(Nullable<String>.value("adgrp_xxxxxxxxxxxxxx")),
                        utmCampaign: Optional(Nullable<String>.value("brand")),
                        utmContent: Optional(Nullable<String>.value("creative")),
                        utmMedium: Optional(Nullable<String>.value("paid")),
                        utmSource: Optional(Nullable<String>.value("google")),
                        utmTerm: Optional(Nullable<String>.value("keyword"))
                    ))),
                    currency: Optional(Nullable<String>.value("usd")),
                    customName: Optional(Nullable<String>.value("coating_deposit_paid")),
                    eventId: "evt_124",
                    eventName: "pixel.custom",
                    eventTime: try! Date("2026-01-01T12:00:00Z", strategy: .iso8601),
                    id: "evt_124",
                    path: Optional(Nullable<String>.value("/checkout/complete")),
                    personId: "prsn_123",
                    questions: Optional(Nullable<[ListEventsResponseDataItemQuestionsItem]>.value([
                        ListEventsResponseDataItemQuestionsItem(
                            answer: Optional(Nullable<String>.value("SUV")),
                            id: Optional(Nullable<String>.value("q_2")),
                            key: Optional(Nullable<String>.value("vehicle_type")),
                            options: Optional(Nullable<[String]>.value([
                                "Truck"
                            ])),
                            question: Optional(Nullable<String>.value("What vehicle are we detailing?")),
                            type: Optional(Nullable<String>.value("custom"))
                        )
                    ])),
                    referrerUrl: Optional(Nullable<String>.value("https://google.com")),
                    related: Optional(Nullable<ListEventsResponseDataItemRelated>.value(ListEventsResponseDataItemRelated(
                        account: Optional(Nullable<ListEventsResponseDataItemRelatedAccount>.value(ListEventsResponseDataItemRelatedAccount(
                            id: Optional("biz_xxxxxxxxxxxxxx"),
                            logoUrl: Optional(Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx")),
                            route: Optional(Nullable<String>.value("biz_xxxxxxxxxxxxxx")),
                            title: Optional(Nullable<String>.value("Shine Time Auto Detailing"))
                        ))),
                        ad: Optional(Nullable<ListEventsResponseDataItemRelatedAd>.value(ListEventsResponseDataItemRelatedAd(
                            id: Optional("ad_xxxxxxxxxxxxxx"),
                            thumbnailUrl: Optional(Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx")),
                            title: Optional(Nullable<String>.value("Ceramic coating — before/after reel"))
                        ))),
                        adCampaign: Optional(Nullable<ListEventsResponseDataItemRelatedAdCampaign>.value(ListEventsResponseDataItemRelatedAdCampaign(
                            id: Optional("adcamp_xxxxxxxxxxxxxx"),
                            platform: Optional(Nullable<String>.value("whop_ads")),
                            title: Optional(Nullable<String>.value("Ceramic coating — spring push"))
                        ))),
                        adGroup: Optional(Nullable<ListEventsResponseDataItemRelatedAdGroup>.value(ListEventsResponseDataItemRelatedAdGroup(
                            id: Optional("adgrp_xxxxxxxxxxxxxx"),
                            title: Optional(Nullable<String>.value("Austin — SUV owners"))
                        ))),
                        app: Optional(Nullable<ListEventsResponseDataItemRelatedApp>.value(ListEventsResponseDataItemRelatedApp(
                            domainId: Optional(Nullable<String>.value("whopappdomain0000001")),
                            iconUrl: Optional(Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx")),
                            id: Optional("app_xxxxxxxxxxxxxx"),
                            title: Optional(Nullable<String>.value("Shine Time Booking"))
                        ))),
                        audience: Optional(Nullable<ListEventsResponseDataItemRelatedAudience>.value(ListEventsResponseDataItemRelatedAudience(
                            fileName: Optional(Nullable<String>.value("shine-time-customers.csv")),
                            id: Optional("adaud_xxxxxxxxxxxxxx"),
                            title: Optional(Nullable<String>.value("Austin ceramic coating leads"))
                        ))),
                        lineItems: Optional([
                            ReceiptLineItem(
                                discountAmount: Nullable<Money>.value(Money(
                                    amount: "-1234.56",
                                    currency: "usd",
                                    decimals: 2,
                                    displayDecimals: 2
                                )),
                                id: Nullable<String>.value("li_xxxxxxxxxxxxxx"),
                                label: Nullable<String>.value("Credit card surcharge"),
                                productId: Nullable<String>.value("prod_xxxxxxxxxxxxxx"),
                                productTitle: Nullable<String>.value("Credit card surcharge"),
                                quantity: 1,
                                refundedQuantity: 0,
                                shippableQuantity: 1,
                                shippedQuantity: 0,
                                sku: .null,
                                subtotal: Nullable<Money>.value(Money(
                                    amount: "-1234.56",
                                    currency: "usd",
                                    decimals: 2,
                                    displayDecimals: 2
                                )),
                                variantId: Nullable<String>.value("plan_xxxxxxxxxxxxxx"),
                                variantTitle: Nullable<String>.value("Credit card surcharge")
                            )
                        ]),
                        payment: Optional(Nullable<ListEventsResponseDataItemRelatedPayment>.value(ListEventsResponseDataItemRelatedPayment(
                            cardBrand: Optional(Nullable<String>.value("visa")),
                            cardLast4: Optional(Nullable<String>.value("4242")),
                            id: Optional("pay_xxxxxxxxxxxxxx"),
                            lineItems: Optional([
                                ReceiptLineItem(
                                    discountAmount: Nullable<Money>.value(Money(
                                        amount: "-1234.56",
                                        currency: "usd",
                                        decimals: 2,
                                        displayDecimals: 2
                                    )),
                                    id: Nullable<String>.value("li_xxxxxxxxxxxxxx"),
                                    label: Nullable<String>.value("Credit card surcharge"),
                                    productId: Nullable<String>.value("prod_xxxxxxxxxxxxxx"),
                                    productTitle: Nullable<String>.value("Credit card surcharge"),
                                    quantity: 1,
                                    refundedQuantity: 0,
                                    shippableQuantity: 1,
                                    shippedQuantity: 0,
                                    sku: .null,
                                    subtotal: Nullable<Money>.value(Money(
                                        amount: "-1234.56",
                                        currency: "usd",
                                        decimals: 2,
                                        displayDecimals: 2
                                    )),
                                    variantId: Nullable<String>.value("plan_xxxxxxxxxxxxxx"),
                                    variantTitle: Nullable<String>.value("Credit card surcharge")
                                )
                            ]),
                            provider: Optional(Nullable<String>.value("stripe"))
                        ))),
                        product: Optional(Nullable<ListEventsResponseDataItemRelatedProduct>.value(ListEventsResponseDataItemRelatedProduct(
                            id: Optional("prod_xxxxxxxxxxxxxx"),
                            route: Optional(Nullable<String>.value("ceramic-coating-package")),
                            title: Optional(Nullable<String>.value("Ceramic Coating Package"))
                        ))),
                        user: Optional(Nullable<ListEventsResponseDataItemRelatedUser>.value(ListEventsResponseDataItemRelatedUser(
                            avatarUrl: Optional(Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx")),
                            id: Optional("user_xxxxxxxxxxxxxx"),
                            name: Optional(Nullable<String>.value("Dana Whitfield")),
                            username: Optional(Nullable<String>.value("danawhitfield"))
                        ))),
                        variant: Optional(Nullable<ListEventsResponseDataItemRelatedVariant>.value(ListEventsResponseDataItemRelatedVariant(
                            billingPeriod: Optional(Nullable<Int>.value(30)),
                            currency: Optional(Nullable<String>.value("usd")),
                            id: Optional("plan_xxxxxxxxxxxxxx"),
                            initialPrice: Optional(Nullable<Double>.value(0)),
                            renewalPrice: Optional(Nullable<Double>.value(59)),
                            title: Optional(Nullable<String>.value("Unlimited Wash Club"))
                        )))
                    ))),
                    totalUsdAmount: Optional(Nullable<Double>.value(249)),
                    url: Optional(Nullable<String>.value("https://shinetime.example/checkout/complete")),
                    user: Optional(Nullable<ListEventsResponseDataItemUser>.value(ListEventsResponseDataItemUser(
                        city: Optional(Nullable<String>.value("Austin")),
                        country: Optional(Nullable<String>.value("US")),
                        email: Optional(Nullable<String>.value("marcus@shinetime.example")),
                        firstName: Optional(Nullable<String>.value("Dana")),
                        lastName: Optional(Nullable<String>.value("Whitfield")),
                        name: Optional(Nullable<String>.value("Dana Whitfield")),
                        phone: Optional(Nullable<String>.value("5551234567"))
                    ))),
                    value: Optional(Nullable<Double>.value(249))
                )
            ],
            pageInfo: ListEventsResponsePageInfo(
                endCursor: Optional(Nullable<String>.value("cursor_end")),
                hasNextPage: false,
                hasPreviousPage: false,
                startCursor: Optional(Nullable<String>.value("cursor_start"))
            )
        )
        let response = try await client.events.list(requestOptions: RequestOptions(additionalHeaders: stub.headers))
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
                      "context": {
                        "ad_campaign_id": "ad_campaign_id",
                        "ad_click_id": "ad_click_id",
                        "ad_click_type": "ad_click_type",
                        "ad_id": "ad_id",
                        "ad_set_id": "ad_set_id",
                        "source_type": "ad_click",
                        "utm_campaign": "utm_campaign",
                        "utm_content": "utm_content",
                        "utm_medium": "utm_medium",
                        "utm_source": "utm_source",
                        "utm_term": "utm_term"
                      },
                      "currency": "currency",
                      "custom_name": "custom_name",
                      "event_id": "event_id",
                      "event_name": "event_name",
                      "event_time": "2024-01-15T09:30:00Z",
                      "id": "id",
                      "path": "path",
                      "person_id": "person_id",
                      "questions": [
                        {
                          "answer": "answer",
                          "id": "id",
                          "key": "key",
                          "options": [
                            "options",
                            "options"
                          ],
                          "question": "question",
                          "type": "type"
                        },
                        {
                          "answer": "answer",
                          "id": "id",
                          "key": "key",
                          "options": [
                            "options",
                            "options"
                          ],
                          "question": "question",
                          "type": "type"
                        }
                      ],
                      "referrer_url": "referrer_url",
                      "related": {
                        "account": {
                          "id": "id",
                          "logo_url": null,
                          "route": null,
                          "title": null
                        },
                        "ad": {
                          "id": "id",
                          "thumbnail_url": null,
                          "title": null
                        },
                        "ad_campaign": {
                          "id": "id",
                          "platform": null,
                          "title": null
                        },
                        "ad_group": {
                          "id": "id",
                          "title": null
                        },
                        "app": {
                          "domain_id": null,
                          "icon_url": null,
                          "id": "id",
                          "title": null
                        },
                        "audience": {
                          "audience_type": null,
                          "file_name": null,
                          "id": "id",
                          "source_type": null,
                          "title": null
                        },
                        "line_items": [
                          {
                            "discount_amount": null,
                            "id": "id",
                            "label": "label",
                            "product_id": "product_id",
                            "product_title": "product_title",
                            "quantity": 1.1,
                            "refunded_quantity": 1.1,
                            "shippable_quantity": 1.1,
                            "shipped_quantity": 1.1,
                            "sku": "sku",
                            "subtotal": null,
                            "variant_id": "variant_id",
                            "variant_title": "variant_title"
                          },
                          {
                            "discount_amount": null,
                            "id": "id",
                            "label": "label",
                            "product_id": "product_id",
                            "product_title": "product_title",
                            "quantity": 1.1,
                            "refunded_quantity": 1.1,
                            "shippable_quantity": 1.1,
                            "shipped_quantity": 1.1,
                            "sku": "sku",
                            "subtotal": null,
                            "variant_id": "variant_id",
                            "variant_title": "variant_title"
                          }
                        ],
                        "payment": {
                          "card_brand": null,
                          "card_last4": null,
                          "id": "id",
                          "line_items": [],
                          "provider": null
                        },
                        "product": {
                          "id": "id",
                          "route": null,
                          "title": null
                        },
                        "user": {
                          "avatar_url": null,
                          "id": "id",
                          "name": null,
                          "username": null
                        },
                        "variant": {
                          "billing_period": null,
                          "currency": null,
                          "id": "id",
                          "initial_price": null,
                          "renewal_price": null,
                          "title": null
                        }
                      },
                      "total_usd_amount": 1.1,
                      "url": "url",
                      "user": {
                        "city": "city",
                        "country": "country",
                        "email": "email",
                        "first_name": "first_name",
                        "last_name": "last_name",
                        "name": "name",
                        "phone": "phone"
                      },
                      "value": 1.1
                    },
                    {
                      "context": {
                        "ad_campaign_id": "ad_campaign_id",
                        "ad_click_id": "ad_click_id",
                        "ad_click_type": "ad_click_type",
                        "ad_id": "ad_id",
                        "ad_set_id": "ad_set_id",
                        "source_type": "ad_click",
                        "utm_campaign": "utm_campaign",
                        "utm_content": "utm_content",
                        "utm_medium": "utm_medium",
                        "utm_source": "utm_source",
                        "utm_term": "utm_term"
                      },
                      "currency": "currency",
                      "custom_name": "custom_name",
                      "event_id": "event_id",
                      "event_name": "event_name",
                      "event_time": "2024-01-15T09:30:00Z",
                      "id": "id",
                      "path": "path",
                      "person_id": "person_id",
                      "questions": [
                        {
                          "answer": "answer",
                          "id": "id",
                          "key": "key",
                          "options": [
                            "options",
                            "options"
                          ],
                          "question": "question",
                          "type": "type"
                        },
                        {
                          "answer": "answer",
                          "id": "id",
                          "key": "key",
                          "options": [
                            "options",
                            "options"
                          ],
                          "question": "question",
                          "type": "type"
                        }
                      ],
                      "referrer_url": "referrer_url",
                      "related": {
                        "account": {
                          "id": "id",
                          "logo_url": null,
                          "route": null,
                          "title": null
                        },
                        "ad": {
                          "id": "id",
                          "thumbnail_url": null,
                          "title": null
                        },
                        "ad_campaign": {
                          "id": "id",
                          "platform": null,
                          "title": null
                        },
                        "ad_group": {
                          "id": "id",
                          "title": null
                        },
                        "app": {
                          "domain_id": null,
                          "icon_url": null,
                          "id": "id",
                          "title": null
                        },
                        "audience": {
                          "audience_type": null,
                          "file_name": null,
                          "id": "id",
                          "source_type": null,
                          "title": null
                        },
                        "line_items": [
                          {
                            "discount_amount": null,
                            "id": "id",
                            "label": "label",
                            "product_id": "product_id",
                            "product_title": "product_title",
                            "quantity": 1.1,
                            "refunded_quantity": 1.1,
                            "shippable_quantity": 1.1,
                            "shipped_quantity": 1.1,
                            "sku": "sku",
                            "subtotal": null,
                            "variant_id": "variant_id",
                            "variant_title": "variant_title"
                          },
                          {
                            "discount_amount": null,
                            "id": "id",
                            "label": "label",
                            "product_id": "product_id",
                            "product_title": "product_title",
                            "quantity": 1.1,
                            "refunded_quantity": 1.1,
                            "shippable_quantity": 1.1,
                            "shipped_quantity": 1.1,
                            "sku": "sku",
                            "subtotal": null,
                            "variant_id": "variant_id",
                            "variant_title": "variant_title"
                          }
                        ],
                        "payment": {
                          "card_brand": null,
                          "card_last4": null,
                          "id": "id",
                          "line_items": [],
                          "provider": null
                        },
                        "product": {
                          "id": "id",
                          "route": null,
                          "title": null
                        },
                        "user": {
                          "avatar_url": null,
                          "id": "id",
                          "name": null,
                          "username": null
                        },
                        "variant": {
                          "billing_period": null,
                          "currency": null,
                          "id": "id",
                          "initial_price": null,
                          "renewal_price": null,
                          "title": null
                        }
                      },
                      "total_usd_amount": 1.1,
                      "url": "url",
                      "user": {
                        "city": "city",
                        "country": "country",
                        "email": "email",
                        "first_name": "first_name",
                        "last_name": "last_name",
                        "name": "name",
                        "phone": "phone"
                      },
                      "value": 1.1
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
        let expectedResponse = ListEventsResponse(
            data: [
                ListEventsResponseDataItem(
                    context: Optional(Nullable<ListEventsResponseDataItemContext>.value(ListEventsResponseDataItemContext(
                        adCampaignId: Optional(Nullable<String>.value("ad_campaign_id")),
                        adClickId: Optional(Nullable<String>.value("ad_click_id")),
                        adClickType: Optional(Nullable<String>.value("ad_click_type")),
                        adId: Optional(Nullable<String>.value("ad_id")),
                        adSetId: Optional(Nullable<String>.value("ad_set_id")),
                        sourceType: Optional(Nullable<ListEventsResponseDataItemContextSourceType>.value(ListEventsResponseDataItemContextSourceType.adClick)),
                        utmCampaign: Optional(Nullable<String>.value("utm_campaign")),
                        utmContent: Optional(Nullable<String>.value("utm_content")),
                        utmMedium: Optional(Nullable<String>.value("utm_medium")),
                        utmSource: Optional(Nullable<String>.value("utm_source")),
                        utmTerm: Optional(Nullable<String>.value("utm_term"))
                    ))),
                    currency: Optional(Nullable<String>.value("currency")),
                    customName: Optional(Nullable<String>.value("custom_name")),
                    eventId: "event_id",
                    eventName: "event_name",
                    eventTime: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                    id: "id",
                    path: Optional(Nullable<String>.value("path")),
                    personId: "person_id",
                    questions: Optional(Nullable<[ListEventsResponseDataItemQuestionsItem]>.value([
                        ListEventsResponseDataItemQuestionsItem(
                            answer: Optional(Nullable<String>.value("answer")),
                            id: Optional(Nullable<String>.value("id")),
                            key: Optional(Nullable<String>.value("key")),
                            options: Optional(Nullable<[String]>.value([
                                "options",
                                "options"
                            ])),
                            question: Optional(Nullable<String>.value("question")),
                            type: Optional(Nullable<String>.value("type"))
                        ),
                        ListEventsResponseDataItemQuestionsItem(
                            answer: Optional(Nullable<String>.value("answer")),
                            id: Optional(Nullable<String>.value("id")),
                            key: Optional(Nullable<String>.value("key")),
                            options: Optional(Nullable<[String]>.value([
                                "options",
                                "options"
                            ])),
                            question: Optional(Nullable<String>.value("question")),
                            type: Optional(Nullable<String>.value("type"))
                        )
                    ])),
                    referrerUrl: Optional(Nullable<String>.value("referrer_url")),
                    related: Optional(Nullable<ListEventsResponseDataItemRelated>.value(ListEventsResponseDataItemRelated(
                        account: Optional(Nullable<ListEventsResponseDataItemRelatedAccount>.value(ListEventsResponseDataItemRelatedAccount(
                            id: Optional("id"),
                            logoUrl: Optional(.null),
                            route: Optional(.null),
                            title: Optional(.null)
                        ))),
                        ad: Optional(Nullable<ListEventsResponseDataItemRelatedAd>.value(ListEventsResponseDataItemRelatedAd(
                            id: Optional("id"),
                            thumbnailUrl: Optional(.null),
                            title: Optional(.null)
                        ))),
                        adCampaign: Optional(Nullable<ListEventsResponseDataItemRelatedAdCampaign>.value(ListEventsResponseDataItemRelatedAdCampaign(
                            id: Optional("id"),
                            platform: Optional(.null),
                            title: Optional(.null)
                        ))),
                        adGroup: Optional(Nullable<ListEventsResponseDataItemRelatedAdGroup>.value(ListEventsResponseDataItemRelatedAdGroup(
                            id: Optional("id"),
                            title: Optional(.null)
                        ))),
                        app: Optional(Nullable<ListEventsResponseDataItemRelatedApp>.value(ListEventsResponseDataItemRelatedApp(
                            domainId: Optional(.null),
                            iconUrl: Optional(.null),
                            id: Optional("id"),
                            title: Optional(.null)
                        ))),
                        audience: Optional(Nullable<ListEventsResponseDataItemRelatedAudience>.value(ListEventsResponseDataItemRelatedAudience(
                            audienceType: Optional(.null),
                            fileName: Optional(.null),
                            id: Optional("id"),
                            sourceType: Optional(.null),
                            title: Optional(.null)
                        ))),
                        lineItems: Optional([
                            ReceiptLineItem(
                                discountAmount: .null,
                                id: Nullable<String>.value("id"),
                                label: Nullable<String>.value("label"),
                                productId: Nullable<String>.value("product_id"),
                                productTitle: Nullable<String>.value("product_title"),
                                quantity: 1.1,
                                refundedQuantity: 1.1,
                                shippableQuantity: 1.1,
                                shippedQuantity: 1.1,
                                sku: Nullable<String>.value("sku"),
                                subtotal: .null,
                                variantId: Nullable<String>.value("variant_id"),
                                variantTitle: Nullable<String>.value("variant_title")
                            ),
                            ReceiptLineItem(
                                discountAmount: .null,
                                id: Nullable<String>.value("id"),
                                label: Nullable<String>.value("label"),
                                productId: Nullable<String>.value("product_id"),
                                productTitle: Nullable<String>.value("product_title"),
                                quantity: 1.1,
                                refundedQuantity: 1.1,
                                shippableQuantity: 1.1,
                                shippedQuantity: 1.1,
                                sku: Nullable<String>.value("sku"),
                                subtotal: .null,
                                variantId: Nullable<String>.value("variant_id"),
                                variantTitle: Nullable<String>.value("variant_title")
                            )
                        ]),
                        payment: Optional(Nullable<ListEventsResponseDataItemRelatedPayment>.value(ListEventsResponseDataItemRelatedPayment(
                            cardBrand: Optional(.null),
                            cardLast4: Optional(.null),
                            id: Optional("id"),
                            lineItems: Optional([]),
                            provider: Optional(.null)
                        ))),
                        product: Optional(Nullable<ListEventsResponseDataItemRelatedProduct>.value(ListEventsResponseDataItemRelatedProduct(
                            id: Optional("id"),
                            route: Optional(.null),
                            title: Optional(.null)
                        ))),
                        user: Optional(Nullable<ListEventsResponseDataItemRelatedUser>.value(ListEventsResponseDataItemRelatedUser(
                            avatarUrl: Optional(.null),
                            id: Optional("id"),
                            name: Optional(.null),
                            username: Optional(.null)
                        ))),
                        variant: Optional(Nullable<ListEventsResponseDataItemRelatedVariant>.value(ListEventsResponseDataItemRelatedVariant(
                            billingPeriod: Optional(.null),
                            currency: Optional(.null),
                            id: Optional("id"),
                            initialPrice: Optional(.null),
                            renewalPrice: Optional(.null),
                            title: Optional(.null)
                        )))
                    ))),
                    totalUsdAmount: Optional(Nullable<Double>.value(1.1)),
                    url: Optional(Nullable<String>.value("url")),
                    user: Optional(Nullable<ListEventsResponseDataItemUser>.value(ListEventsResponseDataItemUser(
                        city: Optional(Nullable<String>.value("city")),
                        country: Optional(Nullable<String>.value("country")),
                        email: Optional(Nullable<String>.value("email")),
                        firstName: Optional(Nullable<String>.value("first_name")),
                        lastName: Optional(Nullable<String>.value("last_name")),
                        name: Optional(Nullable<String>.value("name")),
                        phone: Optional(Nullable<String>.value("phone"))
                    ))),
                    value: Optional(Nullable<Double>.value(1.1))
                ),
                ListEventsResponseDataItem(
                    context: Optional(Nullable<ListEventsResponseDataItemContext>.value(ListEventsResponseDataItemContext(
                        adCampaignId: Optional(Nullable<String>.value("ad_campaign_id")),
                        adClickId: Optional(Nullable<String>.value("ad_click_id")),
                        adClickType: Optional(Nullable<String>.value("ad_click_type")),
                        adId: Optional(Nullable<String>.value("ad_id")),
                        adSetId: Optional(Nullable<String>.value("ad_set_id")),
                        sourceType: Optional(Nullable<ListEventsResponseDataItemContextSourceType>.value(ListEventsResponseDataItemContextSourceType.adClick)),
                        utmCampaign: Optional(Nullable<String>.value("utm_campaign")),
                        utmContent: Optional(Nullable<String>.value("utm_content")),
                        utmMedium: Optional(Nullable<String>.value("utm_medium")),
                        utmSource: Optional(Nullable<String>.value("utm_source")),
                        utmTerm: Optional(Nullable<String>.value("utm_term"))
                    ))),
                    currency: Optional(Nullable<String>.value("currency")),
                    customName: Optional(Nullable<String>.value("custom_name")),
                    eventId: "event_id",
                    eventName: "event_name",
                    eventTime: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                    id: "id",
                    path: Optional(Nullable<String>.value("path")),
                    personId: "person_id",
                    questions: Optional(Nullable<[ListEventsResponseDataItemQuestionsItem]>.value([
                        ListEventsResponseDataItemQuestionsItem(
                            answer: Optional(Nullable<String>.value("answer")),
                            id: Optional(Nullable<String>.value("id")),
                            key: Optional(Nullable<String>.value("key")),
                            options: Optional(Nullable<[String]>.value([
                                "options",
                                "options"
                            ])),
                            question: Optional(Nullable<String>.value("question")),
                            type: Optional(Nullable<String>.value("type"))
                        ),
                        ListEventsResponseDataItemQuestionsItem(
                            answer: Optional(Nullable<String>.value("answer")),
                            id: Optional(Nullable<String>.value("id")),
                            key: Optional(Nullable<String>.value("key")),
                            options: Optional(Nullable<[String]>.value([
                                "options",
                                "options"
                            ])),
                            question: Optional(Nullable<String>.value("question")),
                            type: Optional(Nullable<String>.value("type"))
                        )
                    ])),
                    referrerUrl: Optional(Nullable<String>.value("referrer_url")),
                    related: Optional(Nullable<ListEventsResponseDataItemRelated>.value(ListEventsResponseDataItemRelated(
                        account: Optional(Nullable<ListEventsResponseDataItemRelatedAccount>.value(ListEventsResponseDataItemRelatedAccount(
                            id: Optional("id"),
                            logoUrl: Optional(.null),
                            route: Optional(.null),
                            title: Optional(.null)
                        ))),
                        ad: Optional(Nullable<ListEventsResponseDataItemRelatedAd>.value(ListEventsResponseDataItemRelatedAd(
                            id: Optional("id"),
                            thumbnailUrl: Optional(.null),
                            title: Optional(.null)
                        ))),
                        adCampaign: Optional(Nullable<ListEventsResponseDataItemRelatedAdCampaign>.value(ListEventsResponseDataItemRelatedAdCampaign(
                            id: Optional("id"),
                            platform: Optional(.null),
                            title: Optional(.null)
                        ))),
                        adGroup: Optional(Nullable<ListEventsResponseDataItemRelatedAdGroup>.value(ListEventsResponseDataItemRelatedAdGroup(
                            id: Optional("id"),
                            title: Optional(.null)
                        ))),
                        app: Optional(Nullable<ListEventsResponseDataItemRelatedApp>.value(ListEventsResponseDataItemRelatedApp(
                            domainId: Optional(.null),
                            iconUrl: Optional(.null),
                            id: Optional("id"),
                            title: Optional(.null)
                        ))),
                        audience: Optional(Nullable<ListEventsResponseDataItemRelatedAudience>.value(ListEventsResponseDataItemRelatedAudience(
                            audienceType: Optional(.null),
                            fileName: Optional(.null),
                            id: Optional("id"),
                            sourceType: Optional(.null),
                            title: Optional(.null)
                        ))),
                        lineItems: Optional([
                            ReceiptLineItem(
                                discountAmount: .null,
                                id: Nullable<String>.value("id"),
                                label: Nullable<String>.value("label"),
                                productId: Nullable<String>.value("product_id"),
                                productTitle: Nullable<String>.value("product_title"),
                                quantity: 1.1,
                                refundedQuantity: 1.1,
                                shippableQuantity: 1.1,
                                shippedQuantity: 1.1,
                                sku: Nullable<String>.value("sku"),
                                subtotal: .null,
                                variantId: Nullable<String>.value("variant_id"),
                                variantTitle: Nullable<String>.value("variant_title")
                            ),
                            ReceiptLineItem(
                                discountAmount: .null,
                                id: Nullable<String>.value("id"),
                                label: Nullable<String>.value("label"),
                                productId: Nullable<String>.value("product_id"),
                                productTitle: Nullable<String>.value("product_title"),
                                quantity: 1.1,
                                refundedQuantity: 1.1,
                                shippableQuantity: 1.1,
                                shippedQuantity: 1.1,
                                sku: Nullable<String>.value("sku"),
                                subtotal: .null,
                                variantId: Nullable<String>.value("variant_id"),
                                variantTitle: Nullable<String>.value("variant_title")
                            )
                        ]),
                        payment: Optional(Nullable<ListEventsResponseDataItemRelatedPayment>.value(ListEventsResponseDataItemRelatedPayment(
                            cardBrand: Optional(.null),
                            cardLast4: Optional(.null),
                            id: Optional("id"),
                            lineItems: Optional([]),
                            provider: Optional(.null)
                        ))),
                        product: Optional(Nullable<ListEventsResponseDataItemRelatedProduct>.value(ListEventsResponseDataItemRelatedProduct(
                            id: Optional("id"),
                            route: Optional(.null),
                            title: Optional(.null)
                        ))),
                        user: Optional(Nullable<ListEventsResponseDataItemRelatedUser>.value(ListEventsResponseDataItemRelatedUser(
                            avatarUrl: Optional(.null),
                            id: Optional("id"),
                            name: Optional(.null),
                            username: Optional(.null)
                        ))),
                        variant: Optional(Nullable<ListEventsResponseDataItemRelatedVariant>.value(ListEventsResponseDataItemRelatedVariant(
                            billingPeriod: Optional(.null),
                            currency: Optional(.null),
                            id: Optional("id"),
                            initialPrice: Optional(.null),
                            renewalPrice: Optional(.null),
                            title: Optional(.null)
                        )))
                    ))),
                    totalUsdAmount: Optional(Nullable<Double>.value(1.1)),
                    url: Optional(Nullable<String>.value("url")),
                    user: Optional(Nullable<ListEventsResponseDataItemUser>.value(ListEventsResponseDataItemUser(
                        city: Optional(Nullable<String>.value("city")),
                        country: Optional(Nullable<String>.value("country")),
                        email: Optional(Nullable<String>.value("email")),
                        firstName: Optional(Nullable<String>.value("first_name")),
                        lastName: Optional(Nullable<String>.value("last_name")),
                        name: Optional(Nullable<String>.value("name")),
                        phone: Optional(Nullable<String>.value("phone"))
                    ))),
                    value: Optional(Nullable<Double>.value(1.1))
                )
            ],
            pageInfo: ListEventsResponsePageInfo(
                endCursor: Optional(Nullable<String>.value("end_cursor")),
                hasNextPage: true,
                hasPreviousPage: true,
                startCursor: Optional(Nullable<String>.value("start_cursor"))
            )
        )
        let response = try await client.events.list(requestOptions: RequestOptions(additionalHeaders: stub.headers))
        try #require(response == expectedResponse)
    }

    @Test func create1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "id": "evnt_0193a1b2c3d47e5f8a9b0c1d2e3f4a5b"
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = CreateEventsResponse.createEventsResponseId(
            CreateEventsResponseId(
                id: "evnt_0193a1b2c3d47e5f8a9b0c1d2e3f4a5b"
            )
        )
        let response = try await client.events.create(
            request: CreateEventsRequestBody.eventInput(
                EventInput(
                    accountId: "biz_xxxxxxxxxxxxxx",
                    type: .view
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
        let expectedResponse = CreateEventsResponse.createEventsResponseId(
            CreateEventsResponseId(
                id: "id"
            )
        )
        let response = try await client.events.create(
            request: CreateEventsRequestBody.eventInput(
                EventInput(
                    accountId: "x",
                    type: .view
                )
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func pulse1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "data": [
                    {
                      "event_name": "ledger_line.created",
                      "event_time": "2026-01-01T12:00:00Z",
                      "total_usd_amount": 45.5,
                      "type": "purchase",
                      "user": {
                        "city": "Austin",
                        "country": "US"
                      }
                    }
                  ],
                  "page_info": {
                    "end_cursor": "cursor_end",
                    "has_next_page": true,
                    "has_previous_page": false,
                    "start_cursor": "cursor_start"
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
        let expectedResponse = PulseEventsResponse(
            data: [
                PulseEventsResponseDataItem(
                    eventName: PulseEventsResponseDataItemEventName.ledgerLineCreated,
                    eventTime: try! Date("2026-01-01T12:00:00Z", strategy: .iso8601),
                    totalUsdAmount: Optional(Nullable<Double>.value(45.5)),
                    type: PulseEventsResponseDataItemType.purchase,
                    user: Optional(PulseEventsResponseDataItemUser(
                        city: Optional("Austin"),
                        country: Optional("US")
                    ))
                )
            ],
            pageInfo: PulseEventsResponsePageInfo(
                endCursor: Optional(Nullable<String>.value("cursor_end")),
                hasNextPage: true,
                hasPreviousPage: false,
                startCursor: Optional(Nullable<String>.value("cursor_start"))
            )
        )
        let response = try await client.events.pulse(requestOptions: RequestOptions(additionalHeaders: stub.headers))
        try #require(response == expectedResponse)
    }

    @Test func pulse2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "data": [
                    {
                      "event_name": "ledger_line.created",
                      "event_time": "2024-01-15T09:30:00Z",
                      "total_usd_amount": 1.1,
                      "type": "purchase",
                      "user": {
                        "city": "city",
                        "country": "country"
                      }
                    },
                    {
                      "event_name": "ledger_line.created",
                      "event_time": "2024-01-15T09:30:00Z",
                      "total_usd_amount": 1.1,
                      "type": "purchase",
                      "user": {
                        "city": "city",
                        "country": "country"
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
        let expectedResponse = PulseEventsResponse(
            data: [
                PulseEventsResponseDataItem(
                    eventName: PulseEventsResponseDataItemEventName.ledgerLineCreated,
                    eventTime: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                    totalUsdAmount: Optional(Nullable<Double>.value(1.1)),
                    type: PulseEventsResponseDataItemType.purchase,
                    user: Optional(PulseEventsResponseDataItemUser(
                        city: Optional("city"),
                        country: Optional("country")
                    ))
                ),
                PulseEventsResponseDataItem(
                    eventName: PulseEventsResponseDataItemEventName.ledgerLineCreated,
                    eventTime: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                    totalUsdAmount: Optional(Nullable<Double>.value(1.1)),
                    type: PulseEventsResponseDataItemType.purchase,
                    user: Optional(PulseEventsResponseDataItemUser(
                        city: Optional("city"),
                        country: Optional("country")
                    ))
                )
            ],
            pageInfo: PulseEventsResponsePageInfo(
                endCursor: Optional(Nullable<String>.value("end_cursor")),
                hasNextPage: true,
                hasPreviousPage: true,
                startCursor: Optional(Nullable<String>.value("start_cursor"))
            )
        )
        let response = try await client.events.pulse(requestOptions: RequestOptions(additionalHeaders: stub.headers))
        try #require(response == expectedResponse)
    }

    @Test func validatePixel1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "affiliate_tracking_detected": false,
                  "firing_data_ok": true,
                  "host_events": [
                    "lead"
                  ],
                  "installed": false,
                  "last_fired_days": {
                    "lead": 2
                  },
                  "last_seen_days": 2,
                  "native_tracking": false,
                  "page_events": [
                    "lead"
                  ],
                  "reachable": true,
                  "url": "https://shinetime.example/"
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = PixelValidation(
            affiliateTrackingDetected: false,
            firingDataOk: true,
            hostEvents: [
                "lead"
            ],
            installed: false,
            lastFiredDays: [
                "lead": JSONValue.number(2)
            ],
            lastSeenDays: Nullable<Double>.value(2),
            nativeTracking: false,
            pageEvents: [
                "lead"
            ],
            reachable: Nullable<Bool>.value(true),
            url: Nullable<String>.value("https://shinetime.example/")
        )
        let response = try await client.events.validatePixel(
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func validatePixel2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "affiliate_tracking_detected": true,
                  "firing_data_ok": true,
                  "host_events": [
                    "host_events",
                    "host_events"
                  ],
                  "installed": true,
                  "last_fired_days": {
                    "last_fired_days": {
                      "key": "value"
                    }
                  },
                  "last_seen_days": 1.1,
                  "native_tracking": true,
                  "page_events": [
                    "page_events",
                    "page_events"
                  ],
                  "reachable": true,
                  "url": "url"
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = PixelValidation(
            affiliateTrackingDetected: true,
            firingDataOk: true,
            hostEvents: [
                "host_events",
                "host_events"
            ],
            installed: true,
            lastFiredDays: [
                "last_fired_days": JSONValue.object(
                    [
                        "key": JSONValue.string("value")
                    ]
                )
            ],
            lastSeenDays: Nullable<Double>.value(1.1),
            nativeTracking: true,
            pageEvents: [
                "page_events",
                "page_events"
            ],
            reachable: Nullable<Bool>.value(true),
            url: Nullable<String>.value("url")
        )
        let response = try await client.events.validatePixel(
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }
}
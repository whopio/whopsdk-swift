import Foundation
import Testing
import WhopSDK

@Suite("PaymentMethodsClient Wire Tests") struct PaymentMethodsClientWireTests {
    @Test func list1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "data": [
                    {
                      "created_at": "2026-01-01T12:00:00.000Z",
                      "icons": {
                        "card": {
                          "dark": {
                            "png_1x": "https://content.whop.com/payment_methods/ach/icons/card_dark_30.png",
                            "png_2x": "https://content.whop.com/payment_methods/ach/icons/card_dark_60.png",
                            "png_4x": "https://content.whop.com/payment_methods/ach/icons/card_dark_120.png",
                            "svg": "https://content.whop.com/payment_methods/ach/icons/card_dark.svg"
                          },
                          "light": {
                            "png_1x": "https://content.whop.com/payment_methods/ach/icons/card_dark_30.png",
                            "png_2x": "https://content.whop.com/payment_methods/ach/icons/card_dark_60.png",
                            "png_4x": "https://content.whop.com/payment_methods/ach/icons/card_dark_120.png",
                            "svg": "https://content.whop.com/payment_methods/ach/icons/card_dark.svg"
                          }
                        },
                        "square": {
                          "dark": {
                            "png_1x": "https://content.whop.com/payment_methods/ach/icons/card_dark_30.png",
                            "png_2x": "https://content.whop.com/payment_methods/ach/icons/card_dark_60.png",
                            "png_4x": "https://content.whop.com/payment_methods/ach/icons/card_dark_120.png",
                            "svg": "https://content.whop.com/payment_methods/ach/icons/card_dark.svg"
                          },
                          "light": {
                            "png_1x": "https://content.whop.com/payment_methods/ach/icons/card_dark_30.png",
                            "png_2x": "https://content.whop.com/payment_methods/ach/icons/card_dark_60.png",
                            "png_4x": "https://content.whop.com/payment_methods/ach/icons/card_dark_120.png",
                            "svg": "https://content.whop.com/payment_methods/ach/icons/card_dark.svg"
                          }
                        }
                      },
                      "id": "payt_xxxxxxxxxxxxxx",
                      "payment_method_type": "acss_debit",
                      "typename": "BasePaymentMethod"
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
        let expectedResponse = ListPaymentMethodsResponse(
            data: [
                PaymentMethodListItem.basePaymentMethod(
                    .init(
                        createdAt: "2026-01-01T12:00:00.000Z",
                        icons: PaymentMethodIcons(
                            card: PaymentMethodIconVariants(
                                dark: PaymentMethodIconFiles(
                                    png1X: "https://content.whop.com/payment_methods/ach/icons/card_dark_30.png",
                                    png2X: "https://content.whop.com/payment_methods/ach/icons/card_dark_60.png",
                                    png4X: "https://content.whop.com/payment_methods/ach/icons/card_dark_120.png",
                                    svg: "https://content.whop.com/payment_methods/ach/icons/card_dark.svg"
                                ),
                                light: PaymentMethodIconFiles(
                                    png1X: "https://content.whop.com/payment_methods/ach/icons/card_dark_30.png",
                                    png2X: "https://content.whop.com/payment_methods/ach/icons/card_dark_60.png",
                                    png4X: "https://content.whop.com/payment_methods/ach/icons/card_dark_120.png",
                                    svg: "https://content.whop.com/payment_methods/ach/icons/card_dark.svg"
                                )
                            ),
                            square: PaymentMethodIconVariants(
                                dark: PaymentMethodIconFiles(
                                    png1X: "https://content.whop.com/payment_methods/ach/icons/card_dark_30.png",
                                    png2X: "https://content.whop.com/payment_methods/ach/icons/card_dark_60.png",
                                    png4X: "https://content.whop.com/payment_methods/ach/icons/card_dark_120.png",
                                    svg: "https://content.whop.com/payment_methods/ach/icons/card_dark.svg"
                                ),
                                light: PaymentMethodIconFiles(
                                    png1X: "https://content.whop.com/payment_methods/ach/icons/card_dark_30.png",
                                    png2X: "https://content.whop.com/payment_methods/ach/icons/card_dark_60.png",
                                    png4X: "https://content.whop.com/payment_methods/ach/icons/card_dark_120.png",
                                    svg: "https://content.whop.com/payment_methods/ach/icons/card_dark.svg"
                                )
                            )
                        ),
                        id: "payt_xxxxxxxxxxxxxx",
                        paymentMethodType: PaymentMethodTypes.acssDebit,
                        additionalProperties: [
                            "typename": JSONValue.string("BasePaymentMethod")
                        ]
                    )
                )
            ],
            pageInfo: ListPaymentMethodsResponsePageInfo(
                endCursor: Nullable<String>.value("end_cursor"),
                hasNextPage: false,
                hasPreviousPage: false,
                startCursor: Nullable<String>.value("WyJjdXJzb3IiLDFd")
            )
        )
        let response = try await client.paymentMethods.list(requestOptions: RequestOptions(additionalHeaders: stub.headers))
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
                      "typename": "BasePaymentMethod",
                      "created_at": "created_at",
                      "icons": {
                        "card": {
                          "dark": {
                            "png_1x": "png_1x",
                            "png_2x": "png_2x",
                            "png_4x": "png_4x",
                            "svg": "svg"
                          },
                          "light": {
                            "png_1x": "png_1x",
                            "png_2x": "png_2x",
                            "png_4x": "png_4x",
                            "svg": "svg"
                          }
                        },
                        "square": {
                          "dark": {
                            "png_1x": "png_1x",
                            "png_2x": "png_2x",
                            "png_4x": "png_4x",
                            "svg": "svg"
                          },
                          "light": {
                            "png_1x": "png_1x",
                            "png_2x": "png_2x",
                            "png_4x": "png_4x",
                            "svg": "svg"
                          }
                        }
                      },
                      "id": "id",
                      "payment_method_type": "acss_debit"
                    },
                    {
                      "typename": "BasePaymentMethod",
                      "created_at": "created_at",
                      "icons": {
                        "card": {
                          "dark": {
                            "png_1x": "png_1x",
                            "png_2x": "png_2x",
                            "png_4x": "png_4x",
                            "svg": "svg"
                          },
                          "light": {
                            "png_1x": "png_1x",
                            "png_2x": "png_2x",
                            "png_4x": "png_4x",
                            "svg": "svg"
                          }
                        },
                        "square": {
                          "dark": {
                            "png_1x": "png_1x",
                            "png_2x": "png_2x",
                            "png_4x": "png_4x",
                            "svg": "svg"
                          },
                          "light": {
                            "png_1x": "png_1x",
                            "png_2x": "png_2x",
                            "png_4x": "png_4x",
                            "svg": "svg"
                          }
                        }
                      },
                      "id": "id",
                      "payment_method_type": "acss_debit"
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
        let expectedResponse = ListPaymentMethodsResponse(
            data: [
                PaymentMethodListItem.basePaymentMethod(
                    .init(
                        createdAt: "created_at",
                        icons: PaymentMethodIcons(
                            card: PaymentMethodIconVariants(
                                dark: PaymentMethodIconFiles(
                                    png1X: "png_1x",
                                    png2X: "png_2x",
                                    png4X: "png_4x",
                                    svg: "svg"
                                ),
                                light: PaymentMethodIconFiles(
                                    png1X: "png_1x",
                                    png2X: "png_2x",
                                    png4X: "png_4x",
                                    svg: "svg"
                                )
                            ),
                            square: PaymentMethodIconVariants(
                                dark: PaymentMethodIconFiles(
                                    png1X: "png_1x",
                                    png2X: "png_2x",
                                    png4X: "png_4x",
                                    svg: "svg"
                                ),
                                light: PaymentMethodIconFiles(
                                    png1X: "png_1x",
                                    png2X: "png_2x",
                                    png4X: "png_4x",
                                    svg: "svg"
                                )
                            )
                        ),
                        id: "id",
                        paymentMethodType: PaymentMethodTypes.acssDebit,
                        additionalProperties: [
                            "typename": JSONValue.string("BasePaymentMethod")
                        ]
                    )
                ),
                PaymentMethodListItem.basePaymentMethod(
                    .init(
                        createdAt: "created_at",
                        icons: PaymentMethodIcons(
                            card: PaymentMethodIconVariants(
                                dark: PaymentMethodIconFiles(
                                    png1X: "png_1x",
                                    png2X: "png_2x",
                                    png4X: "png_4x",
                                    svg: "svg"
                                ),
                                light: PaymentMethodIconFiles(
                                    png1X: "png_1x",
                                    png2X: "png_2x",
                                    png4X: "png_4x",
                                    svg: "svg"
                                )
                            ),
                            square: PaymentMethodIconVariants(
                                dark: PaymentMethodIconFiles(
                                    png1X: "png_1x",
                                    png2X: "png_2x",
                                    png4X: "png_4x",
                                    svg: "svg"
                                ),
                                light: PaymentMethodIconFiles(
                                    png1X: "png_1x",
                                    png2X: "png_2x",
                                    png4X: "png_4x",
                                    svg: "svg"
                                )
                            )
                        ),
                        id: "id",
                        paymentMethodType: PaymentMethodTypes.acssDebit,
                        additionalProperties: [
                            "typename": JSONValue.string("BasePaymentMethod")
                        ]
                    )
                )
            ],
            pageInfo: ListPaymentMethodsResponsePageInfo(
                endCursor: Nullable<String>.value("end_cursor"),
                hasNextPage: true,
                hasPreviousPage: true,
                startCursor: Nullable<String>.value("start_cursor")
            )
        )
        let response = try await client.paymentMethods.list(requestOptions: RequestOptions(additionalHeaders: stub.headers))
        try #require(response == expectedResponse)
    }

    @Test func retrieve1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "created_at": "2026-01-01T12:00:00.000Z",
                  "icons": {
                    "card": {
                      "dark": {
                        "png_1x": "https://content.whop.com/payment_methods/ach/icons/card_dark_30.png",
                        "png_2x": "https://content.whop.com/payment_methods/ach/icons/card_dark_60.png",
                        "png_4x": "https://content.whop.com/payment_methods/ach/icons/card_dark_120.png",
                        "svg": "https://content.whop.com/payment_methods/ach/icons/card_dark.svg"
                      },
                      "light": {
                        "png_1x": "https://content.whop.com/payment_methods/ach/icons/card_dark_30.png",
                        "png_2x": "https://content.whop.com/payment_methods/ach/icons/card_dark_60.png",
                        "png_4x": "https://content.whop.com/payment_methods/ach/icons/card_dark_120.png",
                        "svg": "https://content.whop.com/payment_methods/ach/icons/card_dark.svg"
                      }
                    },
                    "square": {
                      "dark": {
                        "png_1x": "https://content.whop.com/payment_methods/ach/icons/card_dark_30.png",
                        "png_2x": "https://content.whop.com/payment_methods/ach/icons/card_dark_60.png",
                        "png_4x": "https://content.whop.com/payment_methods/ach/icons/card_dark_120.png",
                        "svg": "https://content.whop.com/payment_methods/ach/icons/card_dark.svg"
                      },
                      "light": {
                        "png_1x": "https://content.whop.com/payment_methods/ach/icons/card_dark_30.png",
                        "png_2x": "https://content.whop.com/payment_methods/ach/icons/card_dark_60.png",
                        "png_4x": "https://content.whop.com/payment_methods/ach/icons/card_dark_120.png",
                        "svg": "https://content.whop.com/payment_methods/ach/icons/card_dark.svg"
                      }
                    }
                  },
                  "id": "payt_xxxxxxxxxxxxxx",
                  "payment_method_type": "acss_debit",
                  "typename": "BasePaymentMethod"
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = PaymentMethod.basePaymentMethod(
            .init(
                createdAt: "2026-01-01T12:00:00.000Z",
                icons: PaymentMethodIcons(
                    card: PaymentMethodIconVariants(
                        dark: PaymentMethodIconFiles(
                            png1X: "https://content.whop.com/payment_methods/ach/icons/card_dark_30.png",
                            png2X: "https://content.whop.com/payment_methods/ach/icons/card_dark_60.png",
                            png4X: "https://content.whop.com/payment_methods/ach/icons/card_dark_120.png",
                            svg: "https://content.whop.com/payment_methods/ach/icons/card_dark.svg"
                        ),
                        light: PaymentMethodIconFiles(
                            png1X: "https://content.whop.com/payment_methods/ach/icons/card_dark_30.png",
                            png2X: "https://content.whop.com/payment_methods/ach/icons/card_dark_60.png",
                            png4X: "https://content.whop.com/payment_methods/ach/icons/card_dark_120.png",
                            svg: "https://content.whop.com/payment_methods/ach/icons/card_dark.svg"
                        )
                    ),
                    square: PaymentMethodIconVariants(
                        dark: PaymentMethodIconFiles(
                            png1X: "https://content.whop.com/payment_methods/ach/icons/card_dark_30.png",
                            png2X: "https://content.whop.com/payment_methods/ach/icons/card_dark_60.png",
                            png4X: "https://content.whop.com/payment_methods/ach/icons/card_dark_120.png",
                            svg: "https://content.whop.com/payment_methods/ach/icons/card_dark.svg"
                        ),
                        light: PaymentMethodIconFiles(
                            png1X: "https://content.whop.com/payment_methods/ach/icons/card_dark_30.png",
                            png2X: "https://content.whop.com/payment_methods/ach/icons/card_dark_60.png",
                            png4X: "https://content.whop.com/payment_methods/ach/icons/card_dark_120.png",
                            svg: "https://content.whop.com/payment_methods/ach/icons/card_dark.svg"
                        )
                    )
                ),
                id: "payt_xxxxxxxxxxxxxx",
                paymentMethodType: PaymentMethodTypes.acssDebit,
                additionalProperties: [
                    "typename": JSONValue.string("BasePaymentMethod")
                ]
            )
        )
        let response = try await client.paymentMethods.retrieve(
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
                  "typename": "BasePaymentMethod",
                  "created_at": "created_at",
                  "icons": {
                    "card": {
                      "dark": {
                        "png_1x": "png_1x",
                        "png_2x": "png_2x",
                        "png_4x": "png_4x",
                        "svg": "svg"
                      },
                      "light": {
                        "png_1x": "png_1x",
                        "png_2x": "png_2x",
                        "png_4x": "png_4x",
                        "svg": "svg"
                      }
                    },
                    "square": {
                      "dark": {
                        "png_1x": "png_1x",
                        "png_2x": "png_2x",
                        "png_4x": "png_4x",
                        "svg": "svg"
                      },
                      "light": {
                        "png_1x": "png_1x",
                        "png_2x": "png_2x",
                        "png_4x": "png_4x",
                        "svg": "svg"
                      }
                    }
                  },
                  "id": "id",
                  "payment_method_type": "acss_debit"
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = PaymentMethod.basePaymentMethod(
            .init(
                createdAt: "created_at",
                icons: PaymentMethodIcons(
                    card: PaymentMethodIconVariants(
                        dark: PaymentMethodIconFiles(
                            png1X: "png_1x",
                            png2X: "png_2x",
                            png4X: "png_4x",
                            svg: "svg"
                        ),
                        light: PaymentMethodIconFiles(
                            png1X: "png_1x",
                            png2X: "png_2x",
                            png4X: "png_4x",
                            svg: "svg"
                        )
                    ),
                    square: PaymentMethodIconVariants(
                        dark: PaymentMethodIconFiles(
                            png1X: "png_1x",
                            png2X: "png_2x",
                            png4X: "png_4x",
                            svg: "svg"
                        ),
                        light: PaymentMethodIconFiles(
                            png1X: "png_1x",
                            png2X: "png_2x",
                            png4X: "png_4x",
                            svg: "svg"
                        )
                    )
                ),
                id: "id",
                paymentMethodType: PaymentMethodTypes.acssDebit,
                additionalProperties: [
                    "typename": JSONValue.string("BasePaymentMethod")
                ]
            )
        )
        let response = try await client.paymentMethods.retrieve(
            id: "id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func deletePaymentMethod1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "deleted": true,
                  "id": "payt_xxxxxxxxxxxxxx"
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = DeletePaymentMethodResponse(
            deleted: true,
            id: "payt_xxxxxxxxxxxxxx"
        )
        let response = try await client.paymentMethods.deletePaymentMethod(
            id: "id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func deletePaymentMethod2() async throws -> Void {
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
        let expectedResponse = DeletePaymentMethodResponse(
            deleted: true,
            id: "id"
        )
        let response = try await client.paymentMethods.deletePaymentMethod(
            id: "id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }
}
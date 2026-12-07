import Foundation
import Testing
import WhopSDK

@Suite("PaymentMethodTypesClient Wire Tests") struct PaymentMethodTypesClientWireTests {
    @Test func retrieveCardPresentOnboarding1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "object": "card_present_onboarding",
                  "status": "unsupported",
                  "supported_countries": [
                    "GB"
                  ],
                  "platform": "android"
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = CardPresentOnboarding.android(
            .init(
                object: CardPresentOnboardingAndroidObject.cardPresentOnboarding,
                status: CardPresentOnboardingAndroidStatus.unsupported,
                supportedCountries: [
                    "GB"
                ],
                additionalProperties: [
                    "platform": JSONValue.string("android")
                ]
            )
        )
        let response = try await client.paymentMethodTypes.retrieveCardPresentOnboarding(
            platform: .ios,
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func retrieveCardPresentOnboarding2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "platform": "android",
                  "object": "card_present_onboarding",
                  "status": "unsupported",
                  "supported_countries": [
                    "supported_countries",
                    "supported_countries"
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
        let expectedResponse = CardPresentOnboarding.android(
            .init(
                object: CardPresentOnboardingAndroidObject.cardPresentOnboarding,
                status: CardPresentOnboardingAndroidStatus.unsupported,
                supportedCountries: [
                    "supported_countries",
                    "supported_countries"
                ],
                additionalProperties: [
                    "platform": JSONValue.string("android")
                ]
            )
        )
        let response = try await client.paymentMethodTypes.retrieveCardPresentOnboarding(
            platform: .ios,
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func requestCardPresentOnboarding1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "object": "card_present_onboarding",
                  "status": "unsupported",
                  "supported_countries": [
                    "GB"
                  ],
                  "platform": "android"
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = CardPresentOnboarding.android(
            .init(
                object: CardPresentOnboardingAndroidObject.cardPresentOnboarding,
                status: CardPresentOnboardingAndroidStatus.unsupported,
                supportedCountries: [
                    "GB"
                ],
                additionalProperties: [
                    "platform": JSONValue.string("android")
                ]
            )
        )
        let response = try await client.paymentMethodTypes.requestCardPresentOnboarding(
            request: .init(platform: .ios),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func requestCardPresentOnboarding2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "platform": "android",
                  "object": "card_present_onboarding",
                  "status": "unsupported",
                  "supported_countries": [
                    "supported_countries",
                    "supported_countries"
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
        let expectedResponse = CardPresentOnboarding.android(
            .init(
                object: CardPresentOnboardingAndroidObject.cardPresentOnboarding,
                status: CardPresentOnboardingAndroidStatus.unsupported,
                supportedCountries: [
                    "supported_countries",
                    "supported_countries"
                ],
                additionalProperties: [
                    "platform": JSONValue.string("android")
                ]
            )
        )
        let response = try await client.paymentMethodTypes.requestCardPresentOnboarding(
            request: .init(platform: .ios),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func createCardPresentSession1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "object": "payment_method_type_session",
                  "session": {
                    "location_id": "reader_location",
                    "on_behalf_of_account": "on_behalf_of_account",
                    "platform": "ios",
                    "secret": "reader_session_secret"
                  },
                  "type": "card_present"
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = CreateCardPresentSessionPaymentMethodTypesResponse(
            object: CreateCardPresentSessionPaymentMethodTypesResponseObject.paymentMethodTypeSession,
            session: PaymentMethodTypeSessionCardPresentReader(
                locationId: "reader_location",
                onBehalfOfAccount: Nullable<String>.value("on_behalf_of_account"),
                platform: PaymentMethodTypeSessionCardPresentReaderPlatform.ios,
                secret: "reader_session_secret"
            ),
            type: CreateCardPresentSessionPaymentMethodTypesResponseType.cardPresent
        )
        let response = try await client.paymentMethodTypes.createCardPresentSession(
            request: .init(
                accountId: "biz_xxxxxxxxxxxxxx",
                platform: .ios
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func createCardPresentSession2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "object": "payment_method_type_session",
                  "session": {
                    "location_id": "location_id",
                    "on_behalf_of_account": "on_behalf_of_account",
                    "platform": "ios",
                    "secret": "secret"
                  },
                  "type": "card_present"
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = CreateCardPresentSessionPaymentMethodTypesResponse(
            object: CreateCardPresentSessionPaymentMethodTypesResponseObject.paymentMethodTypeSession,
            session: PaymentMethodTypeSessionCardPresentReader(
                locationId: "location_id",
                onBehalfOfAccount: Nullable<String>.value("on_behalf_of_account"),
                platform: PaymentMethodTypeSessionCardPresentReaderPlatform.ios,
                secret: "secret"
            ),
            type: CreateCardPresentSessionPaymentMethodTypesResponseType.cardPresent
        )
        let response = try await client.paymentMethodTypes.createCardPresentSession(
            request: .init(
                accountId: "account_id",
                platform: .ios
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }
}
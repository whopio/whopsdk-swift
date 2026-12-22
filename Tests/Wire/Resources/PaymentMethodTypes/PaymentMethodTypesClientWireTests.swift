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
                  "business_country": "US",
                  "object": "card_present_onboarding",
                  "status": "unsupported",
                  "supported_countries": [
                    "GB"
                  ],
                  "unsupported_reason": "country_unsupported",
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
                businessCountry: Nullable<String>.value("US"),
                object: CardPresentOnboardingAndroidObject.cardPresentOnboarding,
                status: CardPresentOnboardingAndroidStatus.unsupported,
                supportedCountries: [
                    "GB"
                ],
                unsupportedReason: Nullable<CardPresentOnboardingAndroidUnsupportedReason>.value(CardPresentOnboardingAndroidUnsupportedReason.countryUnsupported),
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
                  "business_country": "business_country",
                  "object": "card_present_onboarding",
                  "status": "unsupported",
                  "supported_countries": [
                    "supported_countries",
                    "supported_countries"
                  ],
                  "unsupported_reason": "country_unsupported"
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
                businessCountry: Nullable<String>.value("business_country"),
                object: CardPresentOnboardingAndroidObject.cardPresentOnboarding,
                status: CardPresentOnboardingAndroidStatus.unsupported,
                supportedCountries: [
                    "supported_countries",
                    "supported_countries"
                ],
                unsupportedReason: Nullable<CardPresentOnboardingAndroidUnsupportedReason>.value(CardPresentOnboardingAndroidUnsupportedReason.countryUnsupported),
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

    @Test func createCardPresentSession1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "object": "payment_method_type_session",
                  "session": {
                    "location_id": "reader_location",
                    "merchant_name": "Jack Sharkey the 5th",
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
                merchantName: "Jack Sharkey the 5th",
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
                    "merchant_name": "merchant_name",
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
                merchantName: "merchant_name",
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
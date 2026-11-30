import Foundation
import Testing
import WhopSDK

@Suite("AffiliateProgramClient Wire Tests") struct AffiliateProgramClientWireTests {
    @Test func retrieve1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "application_questions": [
                    {
                      "field_type": "text",
                      "id": "field_xxxxxxxxxxxxxx",
                      "name": "Where do you post?",
                      "order": 0,
                      "placeholder": "placeholder",
                      "required": true
                    }
                  ],
                  "application_required": true,
                  "featured_product_id": "prod_xxxxxxxxxxxxxx",
                  "instructions": "Share your link on your socials."
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = AccountAffiliateProgram(
            applicationQuestions: [
                AccountAffiliateProgramQuestion(
                    fieldType: AccountAffiliateProgramQuestionFieldType.text,
                    id: "field_xxxxxxxxxxxxxx",
                    name: "Where do you post?",
                    order: 0,
                    placeholder: Nullable<String>.value("placeholder"),
                    required: true
                )
            ],
            applicationRequired: true,
            featuredProductId: Nullable<String>.value("prod_xxxxxxxxxxxxxx"),
            instructions: Nullable<String>.value("Share your link on your socials.")
        )
        let response = try await client.accounts.affiliateProgram.retrieve(
            accountId: "account_id",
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
                  "application_questions": [
                    {
                      "field_type": "text",
                      "id": "id",
                      "name": "name",
                      "order": 1.1,
                      "placeholder": "placeholder",
                      "required": true
                    },
                    {
                      "field_type": "text",
                      "id": "id",
                      "name": "name",
                      "order": 1.1,
                      "placeholder": "placeholder",
                      "required": true
                    }
                  ],
                  "application_required": true,
                  "featured_product_id": "featured_product_id",
                  "instructions": "instructions"
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = AccountAffiliateProgram(
            applicationQuestions: [
                AccountAffiliateProgramQuestion(
                    fieldType: AccountAffiliateProgramQuestionFieldType.text,
                    id: "id",
                    name: "name",
                    order: 1.1,
                    placeholder: Nullable<String>.value("placeholder"),
                    required: true
                ),
                AccountAffiliateProgramQuestion(
                    fieldType: AccountAffiliateProgramQuestionFieldType.text,
                    id: "id",
                    name: "name",
                    order: 1.1,
                    placeholder: Nullable<String>.value("placeholder"),
                    required: true
                )
            ],
            applicationRequired: true,
            featuredProductId: Nullable<String>.value("featured_product_id"),
            instructions: Nullable<String>.value("instructions")
        )
        let response = try await client.accounts.affiliateProgram.retrieve(
            accountId: "account_id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }
}
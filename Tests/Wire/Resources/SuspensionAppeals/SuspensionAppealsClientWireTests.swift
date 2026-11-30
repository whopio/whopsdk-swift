import Foundation
import Testing
import WhopSDK

@Suite("SuspensionAppealsClient Wire Tests") struct SuspensionAppealsClientWireTests {
    @Test func create1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "accounts": [
                    {
                      "display_name": "Shine Time Auto Detailing",
                      "funds_release_at": "funds_release_at",
                      "funds_release_days": 1,
                      "id": "biz_xxxxxxxxxxxxxx",
                      "status": "pending",
                      "suspended_at": "2026-01-01T12:00:00.000Z"
                    }
                  ],
                  "created_at": "2026-01-01T12:00:00.000Z",
                  "decided_at": "decided_at",
                  "external_reason": "external_reason",
                  "id": "inrq_xxxxxxxxxxxxxx",
                  "review_due_at": "2026-01-01T12:00:00.000Z",
                  "reviewer_note": "reviewer_note",
                  "status": "pending",
                  "subject_id": "biz_xxxxxxxxxxxxxx"
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = SuspensionAppeal(
            accounts: [
                SuspensionAppealAccount(
                    displayName: "Shine Time Auto Detailing",
                    fundsReleaseAt: Nullable<String>.value("funds_release_at"),
                    fundsReleaseDays: Nullable<Int>.value(1),
                    id: "biz_xxxxxxxxxxxxxx",
                    status: Nullable<SuspensionAppealAccountStatus>.value(SuspensionAppealAccountStatus.pending),
                    suspendedAt: Nullable<String>.value("2026-01-01T12:00:00.000Z")
                )
            ],
            createdAt: "2026-01-01T12:00:00.000Z",
            decidedAt: Nullable<String>.value("decided_at"),
            externalReason: Nullable<String>.value("external_reason"),
            id: "inrq_xxxxxxxxxxxxxx",
            reviewDueAt: "2026-01-01T12:00:00.000Z",
            reviewerNote: Nullable<String>.value("reviewer_note"),
            status: SuspensionAppealStatus.pending,
            subjectId: "biz_xxxxxxxxxxxxxx"
        )
        let response = try await client.suspensionAppeals.create(
            request: .init(suspensionAppealSubmission: CreateSuspensionAppealsRequestSuspensionAppealSubmission(
                accounts: [
                    CreateSuspensionAppealsRequestSuspensionAppealSubmissionAccountsItem(
                        id: "biz_xxxxxxxxxxxxxx",
                        suspendedAt: "2026-01-01T12:00:00.000Z"
                    )
                ]
            )),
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
                  "accounts": [
                    {
                      "display_name": "display_name",
                      "funds_release_at": "funds_release_at",
                      "funds_release_days": 1,
                      "id": "id",
                      "status": "pending",
                      "suspended_at": "suspended_at"
                    },
                    {
                      "display_name": "display_name",
                      "funds_release_at": "funds_release_at",
                      "funds_release_days": 1,
                      "id": "id",
                      "status": "pending",
                      "suspended_at": "suspended_at"
                    }
                  ],
                  "created_at": "created_at",
                  "decided_at": "decided_at",
                  "external_reason": "external_reason",
                  "id": "id",
                  "review_due_at": "review_due_at",
                  "reviewer_note": "reviewer_note",
                  "status": "pending",
                  "subject_id": "subject_id"
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = SuspensionAppeal(
            accounts: [
                SuspensionAppealAccount(
                    displayName: "display_name",
                    fundsReleaseAt: Nullable<String>.value("funds_release_at"),
                    fundsReleaseDays: Nullable<Int>.value(1),
                    id: "id",
                    status: Nullable<SuspensionAppealAccountStatus>.value(SuspensionAppealAccountStatus.pending),
                    suspendedAt: Nullable<String>.value("suspended_at")
                ),
                SuspensionAppealAccount(
                    displayName: "display_name",
                    fundsReleaseAt: Nullable<String>.value("funds_release_at"),
                    fundsReleaseDays: Nullable<Int>.value(1),
                    id: "id",
                    status: Nullable<SuspensionAppealAccountStatus>.value(SuspensionAppealAccountStatus.pending),
                    suspendedAt: Nullable<String>.value("suspended_at")
                )
            ],
            createdAt: "created_at",
            decidedAt: Nullable<String>.value("decided_at"),
            externalReason: Nullable<String>.value("external_reason"),
            id: "id",
            reviewDueAt: "review_due_at",
            reviewerNote: Nullable<String>.value("reviewer_note"),
            status: SuspensionAppealStatus.pending,
            subjectId: "subject_id"
        )
        let response = try await client.suspensionAppeals.create(
            request: .init(suspensionAppealSubmission: CreateSuspensionAppealsRequestSuspensionAppealSubmission(
                accounts: [
                    CreateSuspensionAppealsRequestSuspensionAppealSubmissionAccountsItem(
                        id: "id",
                        suspendedAt: "suspended_at"
                    ),
                    CreateSuspensionAppealsRequestSuspensionAppealSubmissionAccountsItem(
                        id: "id",
                        suspendedAt: "suspended_at"
                    )
                ]
            )),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func context1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "accounts": [
                    {
                      "display_name": "Shine Time Auto Detailing",
                      "funds_release_at": "funds_release_at",
                      "funds_release_days": 1,
                      "id": "biz_xxxxxxxxxxxxxx",
                      "status": "pending",
                      "suspended_at": "2026-01-01T12:00:00.000Z"
                    }
                  ],
                  "can_submit": true,
                  "declaration": "I acknowledge that I am the account holder or am authorized to act on behalf of the business included in this appeal. I have read the Whop Terms of Service and confirm that the information and evidence I submit are accurate, complete, and authentic to the best of my knowledge. I authorize Whop to verify this information, including by contacting relevant customers. I understand that this is my final submission regarding this decision, that submitting an appeal does not guarantee reinstatement or the release of funds, and that all funds remain subject to the Terms of Service and Whop’s final decision.\n\nBy submitting this appeal, I accept the Whop Terms of Service.",
                  "form_subject": "user",
                  "receipts": [
                    {
                      "account_name": "account_name",
                      "customer_email": "customer_email",
                      "customer_name": "customer_name",
                      "id": "id",
                      "paid_at": "paid_at"
                    }
                  ],
                  "subject": {
                    "appeal": {
                      "accounts": [
                        {
                          "display_name": "Shine Time Auto Detailing",
                          "funds_release_at": null,
                          "funds_release_days": null,
                          "id": "biz_xxxxxxxxxxxxxx",
                          "status": null,
                          "suspended_at": "2026-01-01T12:00:00.000Z"
                        }
                      ],
                      "created_at": "2026-01-01T12:00:00.000Z",
                      "decided_at": "decided_at",
                      "external_reason": "external_reason",
                      "id": "inrq_xxxxxxxxxxxxxx",
                      "review_due_at": "2026-01-01T12:00:00.000Z",
                      "reviewer_note": "reviewer_note",
                      "status": "pending",
                      "subject_id": "biz_xxxxxxxxxxxxxx"
                    },
                    "appeal_deadline": "2026-01-01T12:00:00.000Z",
                    "display_name": "Shine Time Auto Detailing",
                    "eligible": true,
                    "funds_explanation": "funds_explanation",
                    "funds_release_at": "funds_release_at",
                    "id": "biz_xxxxxxxxxxxxxx",
                    "ineligible_reason": "not_suspended",
                    "platform_name": "platform_name",
                    "suspended_at": "2026-01-01T12:00:00.000Z",
                    "suspension_code": "fraudulent_activity",
                    "suspension_country": "suspension_country",
                    "suspension_explanation": "The email we sent you explains why.",
                    "suspension_explanation_markdown": "The email we sent you explains why.",
                    "suspension_reason": "We cannot support your business."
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
        let expectedResponse = SuspensionAppealContext(
            accounts: [
                SuspensionAppealAccount(
                    displayName: "Shine Time Auto Detailing",
                    fundsReleaseAt: Nullable<String>.value("funds_release_at"),
                    fundsReleaseDays: Nullable<Int>.value(1),
                    id: "biz_xxxxxxxxxxxxxx",
                    status: Nullable<SuspensionAppealAccountStatus>.value(SuspensionAppealAccountStatus.pending),
                    suspendedAt: Nullable<String>.value("2026-01-01T12:00:00.000Z")
                )
            ],
            canSubmit: true,
            declaration: "I acknowledge that I am the account holder or am authorized to act on behalf of the business included in this appeal. I have read the Whop Terms of Service and confirm that the information and evidence I submit are accurate, complete, and authentic to the best of my knowledge. I authorize Whop to verify this information, including by contacting relevant customers. I understand that this is my final submission regarding this decision, that submitting an appeal does not guarantee reinstatement or the release of funds, and that all funds remain subject to the Terms of Service and Whop’s final decision.\n\nBy submitting this appeal, I accept the Whop Terms of Service.",
            formSubject: SuspensionAppealContextFormSubject.user,
            receipts: [
                SuspensionAppealPayment(
                    accountName: "account_name",
                    customerEmail: "customer_email",
                    customerName: "customer_name",
                    id: "id",
                    paidAt: "paid_at"
                )
            ],
            subject: SuspensionAppealSubject(
                appeal: Nullable<SuspensionAppeal>.value(SuspensionAppeal(
                    accounts: [
                        SuspensionAppealAccount(
                            displayName: "Shine Time Auto Detailing",
                            fundsReleaseAt: .null,
                            fundsReleaseDays: .null,
                            id: "biz_xxxxxxxxxxxxxx",
                            status: .null,
                            suspendedAt: Nullable<String>.value("2026-01-01T12:00:00.000Z")
                        )
                    ],
                    createdAt: "2026-01-01T12:00:00.000Z",
                    decidedAt: Nullable<String>.value("decided_at"),
                    externalReason: Nullable<String>.value("external_reason"),
                    id: "inrq_xxxxxxxxxxxxxx",
                    reviewDueAt: "2026-01-01T12:00:00.000Z",
                    reviewerNote: Nullable<String>.value("reviewer_note"),
                    status: SuspensionAppealStatus.pending,
                    subjectId: "biz_xxxxxxxxxxxxxx"
                )),
                appealDeadline: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
                displayName: Nullable<String>.value("Shine Time Auto Detailing"),
                eligible: true,
                fundsExplanation: Nullable<String>.value("funds_explanation"),
                fundsReleaseAt: Nullable<String>.value("funds_release_at"),
                id: "biz_xxxxxxxxxxxxxx",
                ineligibleReason: Nullable<SuspensionAppealSubjectIneligibleReason>.value(SuspensionAppealSubjectIneligibleReason.notSuspended),
                platformName: Nullable<String>.value("platform_name"),
                suspendedAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
                suspensionCode: Nullable<SuspensionAppealSubjectSuspensionCode>.value(SuspensionAppealSubjectSuspensionCode.fraudulentActivity),
                suspensionCountry: Nullable<String>.value("suspension_country"),
                suspensionExplanation: Nullable<String>.value("The email we sent you explains why."),
                suspensionExplanationMarkdown: Nullable<String>.value("The email we sent you explains why."),
                suspensionReason: Nullable<String>.value("We cannot support your business.")
            )
        )
        let response = try await client.suspensionAppeals.context(requestOptions: RequestOptions(additionalHeaders: stub.headers))
        try #require(response == expectedResponse)
    }

    @Test func context2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "accounts": [
                    {
                      "display_name": "display_name",
                      "funds_release_at": "funds_release_at",
                      "funds_release_days": 1,
                      "id": "id",
                      "status": "pending",
                      "suspended_at": "suspended_at"
                    },
                    {
                      "display_name": "display_name",
                      "funds_release_at": "funds_release_at",
                      "funds_release_days": 1,
                      "id": "id",
                      "status": "pending",
                      "suspended_at": "suspended_at"
                    }
                  ],
                  "can_submit": true,
                  "declaration": "declaration",
                  "form_subject": "user",
                  "receipts": [
                    {
                      "account_name": "account_name",
                      "customer_email": "customer_email",
                      "customer_name": "customer_name",
                      "id": "id",
                      "paid_at": "paid_at"
                    },
                    {
                      "account_name": "account_name",
                      "customer_email": "customer_email",
                      "customer_name": "customer_name",
                      "id": "id",
                      "paid_at": "paid_at"
                    }
                  ],
                  "subject": {
                    "appeal": {
                      "accounts": [
                        {
                          "display_name": "display_name",
                          "funds_release_at": "funds_release_at",
                          "funds_release_days": 1,
                          "id": "id",
                          "status": "pending",
                          "suspended_at": "suspended_at"
                        },
                        {
                          "display_name": "display_name",
                          "funds_release_at": "funds_release_at",
                          "funds_release_days": 1,
                          "id": "id",
                          "status": "pending",
                          "suspended_at": "suspended_at"
                        }
                      ],
                      "created_at": "created_at",
                      "decided_at": "decided_at",
                      "external_reason": "external_reason",
                      "id": "id",
                      "review_due_at": "review_due_at",
                      "reviewer_note": "reviewer_note",
                      "status": "pending",
                      "subject_id": "subject_id"
                    },
                    "appeal_deadline": "appeal_deadline",
                    "display_name": "display_name",
                    "eligible": true,
                    "funds_explanation": "funds_explanation",
                    "funds_release_at": "funds_release_at",
                    "id": "id",
                    "ineligible_reason": "not_suspended",
                    "platform_name": "platform_name",
                    "suspended_at": "suspended_at",
                    "suspension_code": "fraudulent_activity",
                    "suspension_country": "suspension_country",
                    "suspension_explanation": "suspension_explanation",
                    "suspension_explanation_markdown": "suspension_explanation_markdown",
                    "suspension_reason": "suspension_reason"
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
        let expectedResponse = SuspensionAppealContext(
            accounts: [
                SuspensionAppealAccount(
                    displayName: "display_name",
                    fundsReleaseAt: Nullable<String>.value("funds_release_at"),
                    fundsReleaseDays: Nullable<Int>.value(1),
                    id: "id",
                    status: Nullable<SuspensionAppealAccountStatus>.value(SuspensionAppealAccountStatus.pending),
                    suspendedAt: Nullable<String>.value("suspended_at")
                ),
                SuspensionAppealAccount(
                    displayName: "display_name",
                    fundsReleaseAt: Nullable<String>.value("funds_release_at"),
                    fundsReleaseDays: Nullable<Int>.value(1),
                    id: "id",
                    status: Nullable<SuspensionAppealAccountStatus>.value(SuspensionAppealAccountStatus.pending),
                    suspendedAt: Nullable<String>.value("suspended_at")
                )
            ],
            canSubmit: true,
            declaration: "declaration",
            formSubject: SuspensionAppealContextFormSubject.user,
            receipts: [
                SuspensionAppealPayment(
                    accountName: "account_name",
                    customerEmail: "customer_email",
                    customerName: "customer_name",
                    id: "id",
                    paidAt: "paid_at"
                ),
                SuspensionAppealPayment(
                    accountName: "account_name",
                    customerEmail: "customer_email",
                    customerName: "customer_name",
                    id: "id",
                    paidAt: "paid_at"
                )
            ],
            subject: SuspensionAppealSubject(
                appeal: Nullable<SuspensionAppeal>.value(SuspensionAppeal(
                    accounts: [
                        SuspensionAppealAccount(
                            displayName: "display_name",
                            fundsReleaseAt: Nullable<String>.value("funds_release_at"),
                            fundsReleaseDays: Nullable<Int>.value(1),
                            id: "id",
                            status: Nullable<SuspensionAppealAccountStatus>.value(SuspensionAppealAccountStatus.pending),
                            suspendedAt: Nullable<String>.value("suspended_at")
                        ),
                        SuspensionAppealAccount(
                            displayName: "display_name",
                            fundsReleaseAt: Nullable<String>.value("funds_release_at"),
                            fundsReleaseDays: Nullable<Int>.value(1),
                            id: "id",
                            status: Nullable<SuspensionAppealAccountStatus>.value(SuspensionAppealAccountStatus.pending),
                            suspendedAt: Nullable<String>.value("suspended_at")
                        )
                    ],
                    createdAt: "created_at",
                    decidedAt: Nullable<String>.value("decided_at"),
                    externalReason: Nullable<String>.value("external_reason"),
                    id: "id",
                    reviewDueAt: "review_due_at",
                    reviewerNote: Nullable<String>.value("reviewer_note"),
                    status: SuspensionAppealStatus.pending,
                    subjectId: "subject_id"
                )),
                appealDeadline: Nullable<String>.value("appeal_deadline"),
                displayName: Nullable<String>.value("display_name"),
                eligible: true,
                fundsExplanation: Nullable<String>.value("funds_explanation"),
                fundsReleaseAt: Nullable<String>.value("funds_release_at"),
                id: "id",
                ineligibleReason: Nullable<SuspensionAppealSubjectIneligibleReason>.value(SuspensionAppealSubjectIneligibleReason.notSuspended),
                platformName: Nullable<String>.value("platform_name"),
                suspendedAt: Nullable<String>.value("suspended_at"),
                suspensionCode: Nullable<SuspensionAppealSubjectSuspensionCode>.value(SuspensionAppealSubjectSuspensionCode.fraudulentActivity),
                suspensionCountry: Nullable<String>.value("suspension_country"),
                suspensionExplanation: Nullable<String>.value("suspension_explanation"),
                suspensionExplanationMarkdown: Nullable<String>.value("suspension_explanation_markdown"),
                suspensionReason: Nullable<String>.value("suspension_reason")
            )
        )
        let response = try await client.suspensionAppeals.context(requestOptions: RequestOptions(additionalHeaders: stub.headers))
        try #require(response == expectedResponse)
    }
}
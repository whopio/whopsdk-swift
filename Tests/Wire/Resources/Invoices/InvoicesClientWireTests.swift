import Foundation
import Testing
import WhopSDK

@Suite("InvoicesClient Wire Tests") struct InvoicesClientWireTests {
    @Test func list1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "data": [
                    {
                      "account": {
                        "id": "biz_xxxxxxxxxxxxxx",
                        "title": "Shine Time Auto Detailing"
                      },
                      "account_id": "biz_xxxxxxxxxxxxxx",
                      "amount_due": {
                        "amount": "-1234.56",
                        "currency": "usd",
                        "decimals": 2,
                        "display_decimals": 2
                      },
                      "bill_to_name": "bill_to_name",
                      "billing_address": {
                        "city": "Austin",
                        "country": "US",
                        "line1": "1114 Bouldin Ave",
                        "line2": "Unit B",
                        "name": "Dana Whitfield",
                        "postal_code": "78704",
                        "state": "TX"
                      },
                      "buyer_fee_amount": {
                        "amount": "-1234.56",
                        "currency": "usd",
                        "decimals": 2,
                        "display_decimals": 2
                      },
                      "buyer_fee_percentage": 0,
                      "charge_at_subscription_start": false,
                      "checkout_link": "pay_xxxxxxxxxxxxxx.xxxxxxxxxxxxxxxx",
                      "created_at": "2026-01-01T12:00:00.000Z",
                      "customer_name": "Dana",
                      "deletable": false,
                      "discount_amount": {
                        "amount": "-1234.56",
                        "currency": "usd",
                        "decimals": 2,
                        "display_decimals": 2
                      },
                      "due_at": "due_at",
                      "email_address": "marcus@shinetime.example",
                      "id": "pay_xxxxxxxxxxxxxx",
                      "invoice_prefix": "invoice_prefix",
                      "issued_at": "2026-01-01T12:00:00.000Z",
                      "line_items": [
                        {
                          "description": "Deposit toward invoice #xxxxxxxx: $225.00 of $750.00, $525.00 left after this",
                          "discount_amount": {
                            "amount": "-1234.56",
                            "currency": "usd",
                            "decimals": 2,
                            "display_decimals": 2
                          },
                          "id": "li_xxxxxxxxxxxxxx",
                          "initial_price": {
                            "amount": "-1234.56",
                            "currency": "usd",
                            "decimals": 2,
                            "display_decimals": 2
                          },
                          "item_discount_amount": {
                            "amount": "-1234.56",
                            "currency": "usd",
                            "decimals": 2,
                            "display_decimals": 2
                          },
                          "label": "Deposit (30%)",
                          "product_id": "prod_xxxxxxxxxxxxxx",
                          "quantity": 1,
                          "subtotal": {
                            "amount": "-1234.56",
                            "currency": "usd",
                            "decimals": 2,
                            "display_decimals": 2
                          },
                          "tax_amount": {
                            "amount": "-1234.56",
                            "currency": "usd",
                            "decimals": 2,
                            "display_decimals": 2
                          },
                          "trial_period_days": null,
                          "unit_amount": {
                            "amount": "-1234.56",
                            "currency": "usd",
                            "decimals": 2,
                            "display_decimals": 2
                          },
                          "variant_id": "plan_xxxxxxxxxxxxxx"
                        }
                      ],
                      "mailing_address_id": "mailing_address_id",
                      "member_id": "mber_xxxxxxxxxxxxxx",
                      "membership_id": "mem_xxxxxxxxxxxxxx",
                      "memo": "memo",
                      "metadata": {
                        "key": "value"
                      },
                      "number": "#xxxxxxxx",
                      "object": "invoice",
                      "overdue": false,
                      "paid_at": "paid_at",
                      "payment_method_configuration": {
                        "disabled": [
                          "card"
                        ],
                        "enabled": [
                          "card"
                        ],
                        "include_platform_defaults": true
                      },
                      "payment_method_id": "payt_xxxxxxxxxxxxxx",
                      "pdf_download_url": "https://whop.com/api/invoice_pdf/",
                      "quote": {
                        "accepted_at": "2026-01-01T12:00:00.000Z",
                        "amount_paid": {
                          "amount": "-1234.56",
                          "currency": "usd",
                          "decimals": 2,
                          "display_decimals": 2
                        },
                        "amount_remaining": {
                          "amount": "-1234.56",
                          "currency": "usd",
                          "decimals": 2,
                          "display_decimals": 2
                        },
                        "deposit_amount": {
                          "amount": "-1234.56",
                          "currency": "usd",
                          "decimals": 2,
                          "display_decimals": 2
                        },
                        "deposit_percentage": null,
                        "invoice_ids": [
                          "invoice_ids"
                        ],
                        "payment_url": null,
                        "sent_at": "2026-01-01T12:00:00.000Z",
                        "signature_url": "https://whop-assets-example.s3.amazonaws.com/xxxxxxxxxxxxxxxxxxxxxxxxxxxx",
                        "signer_email": null,
                        "signer_name": "Dana Whitfield"
                      },
                      "recipient_emails": [
                        "marcus@shinetime.example"
                      ],
                      "reminders_enabled": true,
                      "scheduled_charge_at": "scheduled_charge_at",
                      "scheduled_collection_method": "charge_automatically",
                      "scheduled_send_at": "scheduled_send_at",
                      "scheduled_send_error": {
                        "code": "code",
                        "message": "message"
                      },
                      "sends_on_due_date": false,
                      "status": "draft",
                      "subscription_starts_at": "subscription_starts_at",
                      "subtotal": {
                        "amount": "-1234.56",
                        "currency": "usd",
                        "decimals": 2,
                        "display_decimals": 2
                      },
                      "tax_amount": {
                        "amount": "-1234.56",
                        "currency": "usd",
                        "decimals": 2,
                        "display_decimals": 2
                      },
                      "time_zone": "UTC",
                      "total": {
                        "amount": "-1234.56",
                        "currency": "usd",
                        "decimals": 2,
                        "display_decimals": 2
                      },
                      "totals_status": "estimated",
                      "updated_at": "2026-01-01T12:00:00.000Z"
                    }
                  ],
                  "page_info": {
                    "end_cursor": "end_cursor",
                    "has_next_page": false,
                    "has_previous_page": false,
                    "start_cursor": "WyJjdXJzb3IiLDFd",
                    "total_count": 1,
                    "total_count_capped": true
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
        let expectedResponse = ListInvoicesResponse(
            data: [
                Invoice(
                    account: AccountSummary(
                        id: "biz_xxxxxxxxxxxxxx",
                        title: "Shine Time Auto Detailing"
                    ),
                    accountId: "biz_xxxxxxxxxxxxxx",
                    amountDue: Money(
                        amount: "-1234.56",
                        currency: "usd",
                        decimals: 2,
                        displayDecimals: 2
                    ),
                    billToName: Nullable<String>.value("bill_to_name"),
                    billingAddress: Nullable<PaymentAddress>.value(PaymentAddress(
                        city: Nullable<String>.value("Austin"),
                        country: Nullable<String>.value("US"),
                        line1: Nullable<String>.value("1114 Bouldin Ave"),
                        line2: Nullable<String>.value("Unit B"),
                        name: Nullable<String>.value("Dana Whitfield"),
                        postalCode: Nullable<String>.value("78704"),
                        state: Nullable<String>.value("TX")
                    )),
                    buyerFeeAmount: Money(
                        amount: "-1234.56",
                        currency: "usd",
                        decimals: 2,
                        displayDecimals: 2
                    ),
                    buyerFeePercentage: 0,
                    chargeAtSubscriptionStart: false,
                    checkoutLink: Nullable<String>.value("pay_xxxxxxxxxxxxxx.xxxxxxxxxxxxxxxx"),
                    createdAt: "2026-01-01T12:00:00.000Z",
                    customerName: Nullable<String>.value("Dana"),
                    deletable: false,
                    discountAmount: Money(
                        amount: "-1234.56",
                        currency: "usd",
                        decimals: 2,
                        displayDecimals: 2
                    ),
                    dueAt: Nullable<String>.value("due_at"),
                    emailAddress: Nullable<String>.value("marcus@shinetime.example"),
                    id: "pay_xxxxxxxxxxxxxx",
                    invoicePrefix: Nullable<String>.value("invoice_prefix"),
                    issuedAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
                    lineItems: [
                        InvoiceLineItem(
                            description: Nullable<String>.value("Deposit toward invoice #xxxxxxxx: $225.00 of $750.00, $525.00 left after this"),
                            discountAmount: Nullable<Money>.value(Money(
                                amount: "-1234.56",
                                currency: "usd",
                                decimals: 2,
                                displayDecimals: 2
                            )),
                            id: Nullable<String>.value("li_xxxxxxxxxxxxxx"),
                            initialPrice: Nullable<Money>.value(Money(
                                amount: "-1234.56",
                                currency: "usd",
                                decimals: 2,
                                displayDecimals: 2
                            )),
                            itemDiscountAmount: Money(
                                amount: "-1234.56",
                                currency: "usd",
                                decimals: 2,
                                displayDecimals: 2
                            ),
                            label: Nullable<String>.value("Deposit (30%)"),
                            productId: Nullable<String>.value("prod_xxxxxxxxxxxxxx"),
                            quantity: 1,
                            subtotal: Nullable<Money>.value(Money(
                                amount: "-1234.56",
                                currency: "usd",
                                decimals: 2,
                                displayDecimals: 2
                            )),
                            taxAmount: Nullable<Money>.value(Money(
                                amount: "-1234.56",
                                currency: "usd",
                                decimals: 2,
                                displayDecimals: 2
                            )),
                            trialPeriodDays: .null,
                            unitAmount: Nullable<Money>.value(Money(
                                amount: "-1234.56",
                                currency: "usd",
                                decimals: 2,
                                displayDecimals: 2
                            )),
                            variantId: Nullable<String>.value("plan_xxxxxxxxxxxxxx")
                        )
                    ],
                    mailingAddressId: Nullable<String>.value("mailing_address_id"),
                    memberId: Nullable<String>.value("mber_xxxxxxxxxxxxxx"),
                    membershipId: Nullable<String>.value("mem_xxxxxxxxxxxxxx"),
                    memo: Nullable<String>.value("memo"),
                    metadata: [
                        "key": "value"
                    ],
                    number: "#xxxxxxxx",
                    object: InvoiceObject.invoice,
                    overdue: false,
                    paidAt: Nullable<String>.value("paid_at"),
                    paymentMethodConfiguration: Nullable<CheckoutSessionPaymentMethodConfiguration>.value(CheckoutSessionPaymentMethodConfiguration(
                        disabled: [
                            "card"
                        ],
                        enabled: [
                            "card"
                        ],
                        includePlatformDefaults: true
                    )),
                    paymentMethodId: Nullable<String>.value("payt_xxxxxxxxxxxxxx"),
                    pdfDownloadUrl: Nullable<String>.value("https://whop.com/api/invoice_pdf/"),
                    quote: Nullable<InvoiceQuote>.value(InvoiceQuote(
                        acceptedAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
                        amountPaid: Money(
                            amount: "-1234.56",
                            currency: "usd",
                            decimals: 2,
                            displayDecimals: 2
                        ),
                        amountRemaining: Money(
                            amount: "-1234.56",
                            currency: "usd",
                            decimals: 2,
                            displayDecimals: 2
                        ),
                        depositAmount: Nullable<Money>.value(Money(
                            amount: "-1234.56",
                            currency: "usd",
                            decimals: 2,
                            displayDecimals: 2
                        )),
                        depositPercentage: .null,
                        invoiceIds: [
                            "invoice_ids"
                        ],
                        paymentUrl: .null,
                        sentAt: "2026-01-01T12:00:00.000Z",
                        signatureUrl: Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/xxxxxxxxxxxxxxxxxxxxxxxxxxxx"),
                        signerEmail: .null,
                        signerName: Nullable<String>.value("Dana Whitfield")
                    )),
                    recipientEmails: [
                        "marcus@shinetime.example"
                    ],
                    remindersEnabled: true,
                    scheduledChargeAt: Nullable<String>.value("scheduled_charge_at"),
                    scheduledCollectionMethod: Nullable<InvoiceScheduledCollectionMethod>.value(InvoiceScheduledCollectionMethod.chargeAutomatically),
                    scheduledSendAt: Nullable<String>.value("scheduled_send_at"),
                    scheduledSendError: Nullable<InvoiceScheduledSendError>.value(InvoiceScheduledSendError(
                        code: "code",
                        message: "message"
                    )),
                    sendsOnDueDate: false,
                    status: InvoiceStatus.draft,
                    subscriptionStartsAt: Nullable<String>.value("subscription_starts_at"),
                    subtotal: Money(
                        amount: "-1234.56",
                        currency: "usd",
                        decimals: 2,
                        displayDecimals: 2
                    ),
                    taxAmount: Nullable<Money>.value(Money(
                        amount: "-1234.56",
                        currency: "usd",
                        decimals: 2,
                        displayDecimals: 2
                    )),
                    timeZone: "UTC",
                    total: Money(
                        amount: "-1234.56",
                        currency: "usd",
                        decimals: 2,
                        displayDecimals: 2
                    ),
                    totalsStatus: InvoiceTotalsStatus.estimated,
                    updatedAt: "2026-01-01T12:00:00.000Z"
                )
            ],
            pageInfo: ListInvoicesResponsePageInfo(
                endCursor: Nullable<String>.value("end_cursor"),
                hasNextPage: false,
                hasPreviousPage: false,
                startCursor: Nullable<String>.value("WyJjdXJzb3IiLDFd"),
                totalCount: Nullable<Int>.value(1),
                totalCountCapped: true
            )
        )
        let response = try await client.invoices.list(requestOptions: RequestOptions(additionalHeaders: stub.headers))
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
                      "account": {
                        "id": "id",
                        "title": "title"
                      },
                      "account_id": "account_id",
                      "amount_due": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "bill_to_name": "bill_to_name",
                      "billing_address": {
                        "city": "city",
                        "country": "country",
                        "line1": "line1",
                        "line2": "line2",
                        "name": "name",
                        "postal_code": "postal_code",
                        "state": "state"
                      },
                      "buyer_fee_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "buyer_fee_percentage": 1.1,
                      "charge_at_subscription_start": true,
                      "checkout_link": "checkout_link",
                      "created_at": "created_at",
                      "customer_name": "customer_name",
                      "deletable": true,
                      "discount_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "due_at": "due_at",
                      "email_address": "email_address",
                      "id": "id",
                      "invoice_prefix": "invoice_prefix",
                      "issued_at": "issued_at",
                      "line_items": [
                        {
                          "description": "description",
                          "discount_amount": {
                            "amount": "amount",
                            "currency": "currency",
                            "decimals": 1,
                            "display_decimals": 1
                          },
                          "id": "id",
                          "initial_price": {
                            "amount": "amount",
                            "currency": "currency",
                            "decimals": 1,
                            "display_decimals": 1
                          },
                          "item_discount_amount": {
                            "amount": "amount",
                            "currency": "currency",
                            "decimals": 1,
                            "display_decimals": 1
                          },
                          "label": "label",
                          "product_id": "product_id",
                          "quantity": 1.1,
                          "subtotal": {
                            "amount": "amount",
                            "currency": "currency",
                            "decimals": 1,
                            "display_decimals": 1
                          },
                          "tax_amount": {
                            "amount": "amount",
                            "currency": "currency",
                            "decimals": 1,
                            "display_decimals": 1
                          },
                          "trial_period_days": 1,
                          "unit_amount": {
                            "amount": "amount",
                            "currency": "currency",
                            "decimals": 1,
                            "display_decimals": 1
                          },
                          "variant_id": "variant_id"
                        },
                        {
                          "description": "description",
                          "discount_amount": {
                            "amount": "amount",
                            "currency": "currency",
                            "decimals": 1,
                            "display_decimals": 1
                          },
                          "id": "id",
                          "initial_price": {
                            "amount": "amount",
                            "currency": "currency",
                            "decimals": 1,
                            "display_decimals": 1
                          },
                          "item_discount_amount": {
                            "amount": "amount",
                            "currency": "currency",
                            "decimals": 1,
                            "display_decimals": 1
                          },
                          "label": "label",
                          "product_id": "product_id",
                          "quantity": 1.1,
                          "subtotal": {
                            "amount": "amount",
                            "currency": "currency",
                            "decimals": 1,
                            "display_decimals": 1
                          },
                          "tax_amount": {
                            "amount": "amount",
                            "currency": "currency",
                            "decimals": 1,
                            "display_decimals": 1
                          },
                          "trial_period_days": 1,
                          "unit_amount": {
                            "amount": "amount",
                            "currency": "currency",
                            "decimals": 1,
                            "display_decimals": 1
                          },
                          "variant_id": "variant_id"
                        }
                      ],
                      "mailing_address_id": "mailing_address_id",
                      "member_id": "member_id",
                      "membership_id": "membership_id",
                      "memo": "memo",
                      "metadata": {
                        "metadata": "metadata"
                      },
                      "number": "number",
                      "object": "invoice",
                      "overdue": true,
                      "paid_at": "paid_at",
                      "payment_method_configuration": {
                        "disabled": [
                          "disabled",
                          "disabled"
                        ],
                        "enabled": [
                          "enabled",
                          "enabled"
                        ],
                        "include_platform_defaults": true
                      },
                      "payment_method_id": "payment_method_id",
                      "pdf_download_url": "pdf_download_url",
                      "quote": {
                        "accepted_at": "accepted_at",
                        "amount_paid": {
                          "amount": "amount",
                          "currency": "currency",
                          "decimals": 1,
                          "display_decimals": 1
                        },
                        "amount_remaining": {
                          "amount": "amount",
                          "currency": "currency",
                          "decimals": 1,
                          "display_decimals": 1
                        },
                        "deposit_amount": {
                          "amount": "amount",
                          "currency": "currency",
                          "decimals": 1,
                          "display_decimals": 1
                        },
                        "deposit_percentage": 1.1,
                        "invoice_ids": [
                          "invoice_ids",
                          "invoice_ids"
                        ],
                        "payment_url": "payment_url",
                        "sent_at": "sent_at",
                        "signature_url": "signature_url",
                        "signer_email": "signer_email",
                        "signer_name": "signer_name"
                      },
                      "recipient_emails": [
                        "recipient_emails",
                        "recipient_emails"
                      ],
                      "reminders_enabled": true,
                      "scheduled_charge_at": "scheduled_charge_at",
                      "scheduled_collection_method": "charge_automatically",
                      "scheduled_send_at": "scheduled_send_at",
                      "scheduled_send_error": {
                        "code": "code",
                        "message": "message"
                      },
                      "sends_on_due_date": true,
                      "status": "draft",
                      "subscription_starts_at": "subscription_starts_at",
                      "subtotal": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "tax_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "time_zone": "time_zone",
                      "total": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "totals_status": "estimated",
                      "updated_at": "updated_at"
                    },
                    {
                      "account": {
                        "id": "id",
                        "title": "title"
                      },
                      "account_id": "account_id",
                      "amount_due": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "bill_to_name": "bill_to_name",
                      "billing_address": {
                        "city": "city",
                        "country": "country",
                        "line1": "line1",
                        "line2": "line2",
                        "name": "name",
                        "postal_code": "postal_code",
                        "state": "state"
                      },
                      "buyer_fee_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "buyer_fee_percentage": 1.1,
                      "charge_at_subscription_start": true,
                      "checkout_link": "checkout_link",
                      "created_at": "created_at",
                      "customer_name": "customer_name",
                      "deletable": true,
                      "discount_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "due_at": "due_at",
                      "email_address": "email_address",
                      "id": "id",
                      "invoice_prefix": "invoice_prefix",
                      "issued_at": "issued_at",
                      "line_items": [
                        {
                          "description": "description",
                          "discount_amount": {
                            "amount": "amount",
                            "currency": "currency",
                            "decimals": 1,
                            "display_decimals": 1
                          },
                          "id": "id",
                          "initial_price": {
                            "amount": "amount",
                            "currency": "currency",
                            "decimals": 1,
                            "display_decimals": 1
                          },
                          "item_discount_amount": {
                            "amount": "amount",
                            "currency": "currency",
                            "decimals": 1,
                            "display_decimals": 1
                          },
                          "label": "label",
                          "product_id": "product_id",
                          "quantity": 1.1,
                          "subtotal": {
                            "amount": "amount",
                            "currency": "currency",
                            "decimals": 1,
                            "display_decimals": 1
                          },
                          "tax_amount": {
                            "amount": "amount",
                            "currency": "currency",
                            "decimals": 1,
                            "display_decimals": 1
                          },
                          "trial_period_days": 1,
                          "unit_amount": {
                            "amount": "amount",
                            "currency": "currency",
                            "decimals": 1,
                            "display_decimals": 1
                          },
                          "variant_id": "variant_id"
                        },
                        {
                          "description": "description",
                          "discount_amount": {
                            "amount": "amount",
                            "currency": "currency",
                            "decimals": 1,
                            "display_decimals": 1
                          },
                          "id": "id",
                          "initial_price": {
                            "amount": "amount",
                            "currency": "currency",
                            "decimals": 1,
                            "display_decimals": 1
                          },
                          "item_discount_amount": {
                            "amount": "amount",
                            "currency": "currency",
                            "decimals": 1,
                            "display_decimals": 1
                          },
                          "label": "label",
                          "product_id": "product_id",
                          "quantity": 1.1,
                          "subtotal": {
                            "amount": "amount",
                            "currency": "currency",
                            "decimals": 1,
                            "display_decimals": 1
                          },
                          "tax_amount": {
                            "amount": "amount",
                            "currency": "currency",
                            "decimals": 1,
                            "display_decimals": 1
                          },
                          "trial_period_days": 1,
                          "unit_amount": {
                            "amount": "amount",
                            "currency": "currency",
                            "decimals": 1,
                            "display_decimals": 1
                          },
                          "variant_id": "variant_id"
                        }
                      ],
                      "mailing_address_id": "mailing_address_id",
                      "member_id": "member_id",
                      "membership_id": "membership_id",
                      "memo": "memo",
                      "metadata": {
                        "metadata": "metadata"
                      },
                      "number": "number",
                      "object": "invoice",
                      "overdue": true,
                      "paid_at": "paid_at",
                      "payment_method_configuration": {
                        "disabled": [
                          "disabled",
                          "disabled"
                        ],
                        "enabled": [
                          "enabled",
                          "enabled"
                        ],
                        "include_platform_defaults": true
                      },
                      "payment_method_id": "payment_method_id",
                      "pdf_download_url": "pdf_download_url",
                      "quote": {
                        "accepted_at": "accepted_at",
                        "amount_paid": {
                          "amount": "amount",
                          "currency": "currency",
                          "decimals": 1,
                          "display_decimals": 1
                        },
                        "amount_remaining": {
                          "amount": "amount",
                          "currency": "currency",
                          "decimals": 1,
                          "display_decimals": 1
                        },
                        "deposit_amount": {
                          "amount": "amount",
                          "currency": "currency",
                          "decimals": 1,
                          "display_decimals": 1
                        },
                        "deposit_percentage": 1.1,
                        "invoice_ids": [
                          "invoice_ids",
                          "invoice_ids"
                        ],
                        "payment_url": "payment_url",
                        "sent_at": "sent_at",
                        "signature_url": "signature_url",
                        "signer_email": "signer_email",
                        "signer_name": "signer_name"
                      },
                      "recipient_emails": [
                        "recipient_emails",
                        "recipient_emails"
                      ],
                      "reminders_enabled": true,
                      "scheduled_charge_at": "scheduled_charge_at",
                      "scheduled_collection_method": "charge_automatically",
                      "scheduled_send_at": "scheduled_send_at",
                      "scheduled_send_error": {
                        "code": "code",
                        "message": "message"
                      },
                      "sends_on_due_date": true,
                      "status": "draft",
                      "subscription_starts_at": "subscription_starts_at",
                      "subtotal": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "tax_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "time_zone": "time_zone",
                      "total": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "totals_status": "estimated",
                      "updated_at": "updated_at"
                    }
                  ],
                  "page_info": {
                    "end_cursor": "end_cursor",
                    "has_next_page": true,
                    "has_previous_page": true,
                    "start_cursor": "start_cursor",
                    "total_count": 1,
                    "total_count_capped": true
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
        let expectedResponse = ListInvoicesResponse(
            data: [
                Invoice(
                    account: AccountSummary(
                        id: "id",
                        title: "title"
                    ),
                    accountId: "account_id",
                    amountDue: Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    ),
                    billToName: Nullable<String>.value("bill_to_name"),
                    billingAddress: Nullable<PaymentAddress>.value(PaymentAddress(
                        city: Nullable<String>.value("city"),
                        country: Nullable<String>.value("country"),
                        line1: Nullable<String>.value("line1"),
                        line2: Nullable<String>.value("line2"),
                        name: Nullable<String>.value("name"),
                        postalCode: Nullable<String>.value("postal_code"),
                        state: Nullable<String>.value("state")
                    )),
                    buyerFeeAmount: Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    ),
                    buyerFeePercentage: 1.1,
                    chargeAtSubscriptionStart: true,
                    checkoutLink: Nullable<String>.value("checkout_link"),
                    createdAt: "created_at",
                    customerName: Nullable<String>.value("customer_name"),
                    deletable: true,
                    discountAmount: Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    ),
                    dueAt: Nullable<String>.value("due_at"),
                    emailAddress: Nullable<String>.value("email_address"),
                    id: "id",
                    invoicePrefix: Nullable<String>.value("invoice_prefix"),
                    issuedAt: Nullable<String>.value("issued_at"),
                    lineItems: [
                        InvoiceLineItem(
                            description: Nullable<String>.value("description"),
                            discountAmount: Nullable<Money>.value(Money(
                                amount: "amount",
                                currency: "currency",
                                decimals: 1,
                                displayDecimals: 1
                            )),
                            id: Nullable<String>.value("id"),
                            initialPrice: Nullable<Money>.value(Money(
                                amount: "amount",
                                currency: "currency",
                                decimals: 1,
                                displayDecimals: 1
                            )),
                            itemDiscountAmount: Money(
                                amount: "amount",
                                currency: "currency",
                                decimals: 1,
                                displayDecimals: 1
                            ),
                            label: Nullable<String>.value("label"),
                            productId: Nullable<String>.value("product_id"),
                            quantity: 1.1,
                            subtotal: Nullable<Money>.value(Money(
                                amount: "amount",
                                currency: "currency",
                                decimals: 1,
                                displayDecimals: 1
                            )),
                            taxAmount: Nullable<Money>.value(Money(
                                amount: "amount",
                                currency: "currency",
                                decimals: 1,
                                displayDecimals: 1
                            )),
                            trialPeriodDays: Nullable<Int>.value(1),
                            unitAmount: Nullable<Money>.value(Money(
                                amount: "amount",
                                currency: "currency",
                                decimals: 1,
                                displayDecimals: 1
                            )),
                            variantId: Nullable<String>.value("variant_id")
                        ),
                        InvoiceLineItem(
                            description: Nullable<String>.value("description"),
                            discountAmount: Nullable<Money>.value(Money(
                                amount: "amount",
                                currency: "currency",
                                decimals: 1,
                                displayDecimals: 1
                            )),
                            id: Nullable<String>.value("id"),
                            initialPrice: Nullable<Money>.value(Money(
                                amount: "amount",
                                currency: "currency",
                                decimals: 1,
                                displayDecimals: 1
                            )),
                            itemDiscountAmount: Money(
                                amount: "amount",
                                currency: "currency",
                                decimals: 1,
                                displayDecimals: 1
                            ),
                            label: Nullable<String>.value("label"),
                            productId: Nullable<String>.value("product_id"),
                            quantity: 1.1,
                            subtotal: Nullable<Money>.value(Money(
                                amount: "amount",
                                currency: "currency",
                                decimals: 1,
                                displayDecimals: 1
                            )),
                            taxAmount: Nullable<Money>.value(Money(
                                amount: "amount",
                                currency: "currency",
                                decimals: 1,
                                displayDecimals: 1
                            )),
                            trialPeriodDays: Nullable<Int>.value(1),
                            unitAmount: Nullable<Money>.value(Money(
                                amount: "amount",
                                currency: "currency",
                                decimals: 1,
                                displayDecimals: 1
                            )),
                            variantId: Nullable<String>.value("variant_id")
                        )
                    ],
                    mailingAddressId: Nullable<String>.value("mailing_address_id"),
                    memberId: Nullable<String>.value("member_id"),
                    membershipId: Nullable<String>.value("membership_id"),
                    memo: Nullable<String>.value("memo"),
                    metadata: [
                        "metadata": "metadata"
                    ],
                    number: "number",
                    object: InvoiceObject.invoice,
                    overdue: true,
                    paidAt: Nullable<String>.value("paid_at"),
                    paymentMethodConfiguration: Nullable<CheckoutSessionPaymentMethodConfiguration>.value(CheckoutSessionPaymentMethodConfiguration(
                        disabled: [
                            "disabled",
                            "disabled"
                        ],
                        enabled: [
                            "enabled",
                            "enabled"
                        ],
                        includePlatformDefaults: true
                    )),
                    paymentMethodId: Nullable<String>.value("payment_method_id"),
                    pdfDownloadUrl: Nullable<String>.value("pdf_download_url"),
                    quote: Nullable<InvoiceQuote>.value(InvoiceQuote(
                        acceptedAt: Nullable<String>.value("accepted_at"),
                        amountPaid: Money(
                            amount: "amount",
                            currency: "currency",
                            decimals: 1,
                            displayDecimals: 1
                        ),
                        amountRemaining: Money(
                            amount: "amount",
                            currency: "currency",
                            decimals: 1,
                            displayDecimals: 1
                        ),
                        depositAmount: Nullable<Money>.value(Money(
                            amount: "amount",
                            currency: "currency",
                            decimals: 1,
                            displayDecimals: 1
                        )),
                        depositPercentage: Nullable<Double>.value(1.1),
                        invoiceIds: [
                            "invoice_ids",
                            "invoice_ids"
                        ],
                        paymentUrl: Nullable<String>.value("payment_url"),
                        sentAt: "sent_at",
                        signatureUrl: Nullable<String>.value("signature_url"),
                        signerEmail: Nullable<String>.value("signer_email"),
                        signerName: Nullable<String>.value("signer_name")
                    )),
                    recipientEmails: [
                        "recipient_emails",
                        "recipient_emails"
                    ],
                    remindersEnabled: true,
                    scheduledChargeAt: Nullable<String>.value("scheduled_charge_at"),
                    scheduledCollectionMethod: Nullable<InvoiceScheduledCollectionMethod>.value(InvoiceScheduledCollectionMethod.chargeAutomatically),
                    scheduledSendAt: Nullable<String>.value("scheduled_send_at"),
                    scheduledSendError: Nullable<InvoiceScheduledSendError>.value(InvoiceScheduledSendError(
                        code: "code",
                        message: "message"
                    )),
                    sendsOnDueDate: true,
                    status: InvoiceStatus.draft,
                    subscriptionStartsAt: Nullable<String>.value("subscription_starts_at"),
                    subtotal: Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    ),
                    taxAmount: Nullable<Money>.value(Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    )),
                    timeZone: "time_zone",
                    total: Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    ),
                    totalsStatus: InvoiceTotalsStatus.estimated,
                    updatedAt: "updated_at"
                ),
                Invoice(
                    account: AccountSummary(
                        id: "id",
                        title: "title"
                    ),
                    accountId: "account_id",
                    amountDue: Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    ),
                    billToName: Nullable<String>.value("bill_to_name"),
                    billingAddress: Nullable<PaymentAddress>.value(PaymentAddress(
                        city: Nullable<String>.value("city"),
                        country: Nullable<String>.value("country"),
                        line1: Nullable<String>.value("line1"),
                        line2: Nullable<String>.value("line2"),
                        name: Nullable<String>.value("name"),
                        postalCode: Nullable<String>.value("postal_code"),
                        state: Nullable<String>.value("state")
                    )),
                    buyerFeeAmount: Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    ),
                    buyerFeePercentage: 1.1,
                    chargeAtSubscriptionStart: true,
                    checkoutLink: Nullable<String>.value("checkout_link"),
                    createdAt: "created_at",
                    customerName: Nullable<String>.value("customer_name"),
                    deletable: true,
                    discountAmount: Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    ),
                    dueAt: Nullable<String>.value("due_at"),
                    emailAddress: Nullable<String>.value("email_address"),
                    id: "id",
                    invoicePrefix: Nullable<String>.value("invoice_prefix"),
                    issuedAt: Nullable<String>.value("issued_at"),
                    lineItems: [
                        InvoiceLineItem(
                            description: Nullable<String>.value("description"),
                            discountAmount: Nullable<Money>.value(Money(
                                amount: "amount",
                                currency: "currency",
                                decimals: 1,
                                displayDecimals: 1
                            )),
                            id: Nullable<String>.value("id"),
                            initialPrice: Nullable<Money>.value(Money(
                                amount: "amount",
                                currency: "currency",
                                decimals: 1,
                                displayDecimals: 1
                            )),
                            itemDiscountAmount: Money(
                                amount: "amount",
                                currency: "currency",
                                decimals: 1,
                                displayDecimals: 1
                            ),
                            label: Nullable<String>.value("label"),
                            productId: Nullable<String>.value("product_id"),
                            quantity: 1.1,
                            subtotal: Nullable<Money>.value(Money(
                                amount: "amount",
                                currency: "currency",
                                decimals: 1,
                                displayDecimals: 1
                            )),
                            taxAmount: Nullable<Money>.value(Money(
                                amount: "amount",
                                currency: "currency",
                                decimals: 1,
                                displayDecimals: 1
                            )),
                            trialPeriodDays: Nullable<Int>.value(1),
                            unitAmount: Nullable<Money>.value(Money(
                                amount: "amount",
                                currency: "currency",
                                decimals: 1,
                                displayDecimals: 1
                            )),
                            variantId: Nullable<String>.value("variant_id")
                        ),
                        InvoiceLineItem(
                            description: Nullable<String>.value("description"),
                            discountAmount: Nullable<Money>.value(Money(
                                amount: "amount",
                                currency: "currency",
                                decimals: 1,
                                displayDecimals: 1
                            )),
                            id: Nullable<String>.value("id"),
                            initialPrice: Nullable<Money>.value(Money(
                                amount: "amount",
                                currency: "currency",
                                decimals: 1,
                                displayDecimals: 1
                            )),
                            itemDiscountAmount: Money(
                                amount: "amount",
                                currency: "currency",
                                decimals: 1,
                                displayDecimals: 1
                            ),
                            label: Nullable<String>.value("label"),
                            productId: Nullable<String>.value("product_id"),
                            quantity: 1.1,
                            subtotal: Nullable<Money>.value(Money(
                                amount: "amount",
                                currency: "currency",
                                decimals: 1,
                                displayDecimals: 1
                            )),
                            taxAmount: Nullable<Money>.value(Money(
                                amount: "amount",
                                currency: "currency",
                                decimals: 1,
                                displayDecimals: 1
                            )),
                            trialPeriodDays: Nullable<Int>.value(1),
                            unitAmount: Nullable<Money>.value(Money(
                                amount: "amount",
                                currency: "currency",
                                decimals: 1,
                                displayDecimals: 1
                            )),
                            variantId: Nullable<String>.value("variant_id")
                        )
                    ],
                    mailingAddressId: Nullable<String>.value("mailing_address_id"),
                    memberId: Nullable<String>.value("member_id"),
                    membershipId: Nullable<String>.value("membership_id"),
                    memo: Nullable<String>.value("memo"),
                    metadata: [
                        "metadata": "metadata"
                    ],
                    number: "number",
                    object: InvoiceObject.invoice,
                    overdue: true,
                    paidAt: Nullable<String>.value("paid_at"),
                    paymentMethodConfiguration: Nullable<CheckoutSessionPaymentMethodConfiguration>.value(CheckoutSessionPaymentMethodConfiguration(
                        disabled: [
                            "disabled",
                            "disabled"
                        ],
                        enabled: [
                            "enabled",
                            "enabled"
                        ],
                        includePlatformDefaults: true
                    )),
                    paymentMethodId: Nullable<String>.value("payment_method_id"),
                    pdfDownloadUrl: Nullable<String>.value("pdf_download_url"),
                    quote: Nullable<InvoiceQuote>.value(InvoiceQuote(
                        acceptedAt: Nullable<String>.value("accepted_at"),
                        amountPaid: Money(
                            amount: "amount",
                            currency: "currency",
                            decimals: 1,
                            displayDecimals: 1
                        ),
                        amountRemaining: Money(
                            amount: "amount",
                            currency: "currency",
                            decimals: 1,
                            displayDecimals: 1
                        ),
                        depositAmount: Nullable<Money>.value(Money(
                            amount: "amount",
                            currency: "currency",
                            decimals: 1,
                            displayDecimals: 1
                        )),
                        depositPercentage: Nullable<Double>.value(1.1),
                        invoiceIds: [
                            "invoice_ids",
                            "invoice_ids"
                        ],
                        paymentUrl: Nullable<String>.value("payment_url"),
                        sentAt: "sent_at",
                        signatureUrl: Nullable<String>.value("signature_url"),
                        signerEmail: Nullable<String>.value("signer_email"),
                        signerName: Nullable<String>.value("signer_name")
                    )),
                    recipientEmails: [
                        "recipient_emails",
                        "recipient_emails"
                    ],
                    remindersEnabled: true,
                    scheduledChargeAt: Nullable<String>.value("scheduled_charge_at"),
                    scheduledCollectionMethod: Nullable<InvoiceScheduledCollectionMethod>.value(InvoiceScheduledCollectionMethod.chargeAutomatically),
                    scheduledSendAt: Nullable<String>.value("scheduled_send_at"),
                    scheduledSendError: Nullable<InvoiceScheduledSendError>.value(InvoiceScheduledSendError(
                        code: "code",
                        message: "message"
                    )),
                    sendsOnDueDate: true,
                    status: InvoiceStatus.draft,
                    subscriptionStartsAt: Nullable<String>.value("subscription_starts_at"),
                    subtotal: Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    ),
                    taxAmount: Nullable<Money>.value(Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    )),
                    timeZone: "time_zone",
                    total: Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    ),
                    totalsStatus: InvoiceTotalsStatus.estimated,
                    updatedAt: "updated_at"
                )
            ],
            pageInfo: ListInvoicesResponsePageInfo(
                endCursor: Nullable<String>.value("end_cursor"),
                hasNextPage: true,
                hasPreviousPage: true,
                startCursor: Nullable<String>.value("start_cursor"),
                totalCount: Nullable<Int>.value(1),
                totalCountCapped: true
            )
        )
        let response = try await client.invoices.list(requestOptions: RequestOptions(additionalHeaders: stub.headers))
        try #require(response == expectedResponse)
    }

    @Test func create1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "account": {
                    "id": "biz_xxxxxxxxxxxxxx",
                    "title": "Shine Time Auto Detailing"
                  },
                  "account_id": "biz_xxxxxxxxxxxxxx",
                  "amount_due": {
                    "amount": "-1234.56",
                    "currency": "usd",
                    "decimals": 2,
                    "display_decimals": 2
                  },
                  "bill_to_name": "bill_to_name",
                  "billing_address": {
                    "city": "Austin",
                    "country": "US",
                    "line1": "1114 Bouldin Ave",
                    "line2": "Unit B",
                    "name": "Dana Whitfield",
                    "postal_code": "78704",
                    "state": "TX"
                  },
                  "buyer_fee_amount": {
                    "amount": "-1234.56",
                    "currency": "usd",
                    "decimals": 2,
                    "display_decimals": 2
                  },
                  "buyer_fee_percentage": 0,
                  "charge_at_subscription_start": false,
                  "checkout_link": "pay_xxxxxxxxxxxxxx.xxxxxxxxxxxxxxxx",
                  "created_at": "2026-01-01T12:00:00.000Z",
                  "customer_name": "Dana",
                  "deletable": false,
                  "discount_amount": {
                    "amount": "-1234.56",
                    "currency": "usd",
                    "decimals": 2,
                    "display_decimals": 2
                  },
                  "due_at": "due_at",
                  "email_address": "marcus@shinetime.example",
                  "id": "pay_xxxxxxxxxxxxxx",
                  "invoice_prefix": "invoice_prefix",
                  "issued_at": "2026-01-01T12:00:00.000Z",
                  "line_items": [
                    {
                      "description": "Deposit toward invoice #xxxxxxxx: $225.00 of $750.00, $525.00 left after this",
                      "discount_amount": {
                        "amount": "-1234.56",
                        "currency": "usd",
                        "decimals": 2,
                        "display_decimals": 2
                      },
                      "id": "li_xxxxxxxxxxxxxx",
                      "initial_price": {
                        "amount": "-1234.56",
                        "currency": "usd",
                        "decimals": 2,
                        "display_decimals": 2
                      },
                      "item_discount_amount": {
                        "amount": "-1234.56",
                        "currency": "usd",
                        "decimals": 2,
                        "display_decimals": 2
                      },
                      "label": "Deposit (30%)",
                      "product_id": "prod_xxxxxxxxxxxxxx",
                      "quantity": 1,
                      "subtotal": {
                        "amount": "-1234.56",
                        "currency": "usd",
                        "decimals": 2,
                        "display_decimals": 2
                      },
                      "tax_amount": {
                        "amount": "-1234.56",
                        "currency": "usd",
                        "decimals": 2,
                        "display_decimals": 2
                      },
                      "trial_period_days": 1,
                      "unit_amount": {
                        "amount": "-1234.56",
                        "currency": "usd",
                        "decimals": 2,
                        "display_decimals": 2
                      },
                      "variant_id": "plan_xxxxxxxxxxxxxx"
                    }
                  ],
                  "mailing_address_id": "mailing_address_id",
                  "member_id": "mber_xxxxxxxxxxxxxx",
                  "membership_id": "mem_xxxxxxxxxxxxxx",
                  "memo": "memo",
                  "metadata": {
                    "key": "value"
                  },
                  "number": "#xxxxxxxx",
                  "object": "invoice",
                  "overdue": false,
                  "paid_at": "paid_at",
                  "payment_method_configuration": {
                    "disabled": [
                      "card"
                    ],
                    "enabled": [
                      "card"
                    ],
                    "include_platform_defaults": true
                  },
                  "payment_method_id": "payt_xxxxxxxxxxxxxx",
                  "pdf_download_url": "https://whop.com/api/invoice_pdf/",
                  "quote": {
                    "accepted_at": "2026-01-01T12:00:00.000Z",
                    "amount_paid": {
                      "amount": "-1234.56",
                      "currency": "usd",
                      "decimals": 2,
                      "display_decimals": 2
                    },
                    "amount_remaining": {
                      "amount": "-1234.56",
                      "currency": "usd",
                      "decimals": 2,
                      "display_decimals": 2
                    },
                    "deposit_amount": {
                      "amount": "-1234.56",
                      "currency": "usd",
                      "decimals": 2,
                      "display_decimals": 2
                    },
                    "deposit_percentage": 1.1,
                    "invoice_ids": [
                      "invoice_ids"
                    ],
                    "payment_url": "payment_url",
                    "sent_at": "2026-01-01T12:00:00.000Z",
                    "signature_url": "https://whop-assets-example.s3.amazonaws.com/xxxxxxxxxxxxxxxxxxxxxxxxxxxx",
                    "signer_email": "signer_email",
                    "signer_name": "Dana Whitfield"
                  },
                  "recipient_emails": [
                    "marcus@shinetime.example"
                  ],
                  "reminders_enabled": true,
                  "scheduled_charge_at": "scheduled_charge_at",
                  "scheduled_collection_method": "charge_automatically",
                  "scheduled_send_at": "scheduled_send_at",
                  "scheduled_send_error": {
                    "code": "code",
                    "message": "message"
                  },
                  "sends_on_due_date": false,
                  "status": "draft",
                  "subscription_starts_at": "subscription_starts_at",
                  "subtotal": {
                    "amount": "-1234.56",
                    "currency": "usd",
                    "decimals": 2,
                    "display_decimals": 2
                  },
                  "tax_amount": {
                    "amount": "-1234.56",
                    "currency": "usd",
                    "decimals": 2,
                    "display_decimals": 2
                  },
                  "time_zone": "UTC",
                  "total": {
                    "amount": "-1234.56",
                    "currency": "usd",
                    "decimals": 2,
                    "display_decimals": 2
                  },
                  "totals_status": "estimated",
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
        let expectedResponse = Invoice(
            account: AccountSummary(
                id: "biz_xxxxxxxxxxxxxx",
                title: "Shine Time Auto Detailing"
            ),
            accountId: "biz_xxxxxxxxxxxxxx",
            amountDue: Money(
                amount: "-1234.56",
                currency: "usd",
                decimals: 2,
                displayDecimals: 2
            ),
            billToName: Nullable<String>.value("bill_to_name"),
            billingAddress: Nullable<PaymentAddress>.value(PaymentAddress(
                city: Nullable<String>.value("Austin"),
                country: Nullable<String>.value("US"),
                line1: Nullable<String>.value("1114 Bouldin Ave"),
                line2: Nullable<String>.value("Unit B"),
                name: Nullable<String>.value("Dana Whitfield"),
                postalCode: Nullable<String>.value("78704"),
                state: Nullable<String>.value("TX")
            )),
            buyerFeeAmount: Money(
                amount: "-1234.56",
                currency: "usd",
                decimals: 2,
                displayDecimals: 2
            ),
            buyerFeePercentage: 0,
            chargeAtSubscriptionStart: false,
            checkoutLink: Nullable<String>.value("pay_xxxxxxxxxxxxxx.xxxxxxxxxxxxxxxx"),
            createdAt: "2026-01-01T12:00:00.000Z",
            customerName: Nullable<String>.value("Dana"),
            deletable: false,
            discountAmount: Money(
                amount: "-1234.56",
                currency: "usd",
                decimals: 2,
                displayDecimals: 2
            ),
            dueAt: Nullable<String>.value("due_at"),
            emailAddress: Nullable<String>.value("marcus@shinetime.example"),
            id: "pay_xxxxxxxxxxxxxx",
            invoicePrefix: Nullable<String>.value("invoice_prefix"),
            issuedAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            lineItems: [
                InvoiceLineItem(
                    description: Nullable<String>.value("Deposit toward invoice #xxxxxxxx: $225.00 of $750.00, $525.00 left after this"),
                    discountAmount: Nullable<Money>.value(Money(
                        amount: "-1234.56",
                        currency: "usd",
                        decimals: 2,
                        displayDecimals: 2
                    )),
                    id: Nullable<String>.value("li_xxxxxxxxxxxxxx"),
                    initialPrice: Nullable<Money>.value(Money(
                        amount: "-1234.56",
                        currency: "usd",
                        decimals: 2,
                        displayDecimals: 2
                    )),
                    itemDiscountAmount: Money(
                        amount: "-1234.56",
                        currency: "usd",
                        decimals: 2,
                        displayDecimals: 2
                    ),
                    label: Nullable<String>.value("Deposit (30%)"),
                    productId: Nullable<String>.value("prod_xxxxxxxxxxxxxx"),
                    quantity: 1,
                    subtotal: Nullable<Money>.value(Money(
                        amount: "-1234.56",
                        currency: "usd",
                        decimals: 2,
                        displayDecimals: 2
                    )),
                    taxAmount: Nullable<Money>.value(Money(
                        amount: "-1234.56",
                        currency: "usd",
                        decimals: 2,
                        displayDecimals: 2
                    )),
                    trialPeriodDays: Nullable<Int>.value(1),
                    unitAmount: Nullable<Money>.value(Money(
                        amount: "-1234.56",
                        currency: "usd",
                        decimals: 2,
                        displayDecimals: 2
                    )),
                    variantId: Nullable<String>.value("plan_xxxxxxxxxxxxxx")
                )
            ],
            mailingAddressId: Nullable<String>.value("mailing_address_id"),
            memberId: Nullable<String>.value("mber_xxxxxxxxxxxxxx"),
            membershipId: Nullable<String>.value("mem_xxxxxxxxxxxxxx"),
            memo: Nullable<String>.value("memo"),
            metadata: [
                "key": "value"
            ],
            number: "#xxxxxxxx",
            object: InvoiceObject.invoice,
            overdue: false,
            paidAt: Nullable<String>.value("paid_at"),
            paymentMethodConfiguration: Nullable<CheckoutSessionPaymentMethodConfiguration>.value(CheckoutSessionPaymentMethodConfiguration(
                disabled: [
                    "card"
                ],
                enabled: [
                    "card"
                ],
                includePlatformDefaults: true
            )),
            paymentMethodId: Nullable<String>.value("payt_xxxxxxxxxxxxxx"),
            pdfDownloadUrl: Nullable<String>.value("https://whop.com/api/invoice_pdf/"),
            quote: Nullable<InvoiceQuote>.value(InvoiceQuote(
                acceptedAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
                amountPaid: Money(
                    amount: "-1234.56",
                    currency: "usd",
                    decimals: 2,
                    displayDecimals: 2
                ),
                amountRemaining: Money(
                    amount: "-1234.56",
                    currency: "usd",
                    decimals: 2,
                    displayDecimals: 2
                ),
                depositAmount: Nullable<Money>.value(Money(
                    amount: "-1234.56",
                    currency: "usd",
                    decimals: 2,
                    displayDecimals: 2
                )),
                depositPercentage: Nullable<Double>.value(1.1),
                invoiceIds: [
                    "invoice_ids"
                ],
                paymentUrl: Nullable<String>.value("payment_url"),
                sentAt: "2026-01-01T12:00:00.000Z",
                signatureUrl: Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/xxxxxxxxxxxxxxxxxxxxxxxxxxxx"),
                signerEmail: Nullable<String>.value("signer_email"),
                signerName: Nullable<String>.value("Dana Whitfield")
            )),
            recipientEmails: [
                "marcus@shinetime.example"
            ],
            remindersEnabled: true,
            scheduledChargeAt: Nullable<String>.value("scheduled_charge_at"),
            scheduledCollectionMethod: Nullable<InvoiceScheduledCollectionMethod>.value(InvoiceScheduledCollectionMethod.chargeAutomatically),
            scheduledSendAt: Nullable<String>.value("scheduled_send_at"),
            scheduledSendError: Nullable<InvoiceScheduledSendError>.value(InvoiceScheduledSendError(
                code: "code",
                message: "message"
            )),
            sendsOnDueDate: false,
            status: InvoiceStatus.draft,
            subscriptionStartsAt: Nullable<String>.value("subscription_starts_at"),
            subtotal: Money(
                amount: "-1234.56",
                currency: "usd",
                decimals: 2,
                displayDecimals: 2
            ),
            taxAmount: Nullable<Money>.value(Money(
                amount: "-1234.56",
                currency: "usd",
                decimals: 2,
                displayDecimals: 2
            )),
            timeZone: "UTC",
            total: Money(
                amount: "-1234.56",
                currency: "usd",
                decimals: 2,
                displayDecimals: 2
            ),
            totalsStatus: InvoiceTotalsStatus.estimated,
            updatedAt: "2026-01-01T12:00:00.000Z"
        )
        let response = try await client.invoices.create(
            request: .init(
                accountId: "biz_xxxxxxxxxxxxxx",
                items: [
                    CreateInvoicesRequestItemsItem(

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
                  "account": {
                    "id": "id",
                    "title": "title"
                  },
                  "account_id": "account_id",
                  "amount_due": {
                    "amount": "amount",
                    "currency": "currency",
                    "decimals": 1,
                    "display_decimals": 1
                  },
                  "bill_to_name": "bill_to_name",
                  "billing_address": {
                    "city": "city",
                    "country": "country",
                    "line1": "line1",
                    "line2": "line2",
                    "name": "name",
                    "postal_code": "postal_code",
                    "state": "state"
                  },
                  "buyer_fee_amount": {
                    "amount": "amount",
                    "currency": "currency",
                    "decimals": 1,
                    "display_decimals": 1
                  },
                  "buyer_fee_percentage": 1.1,
                  "charge_at_subscription_start": true,
                  "checkout_link": "checkout_link",
                  "created_at": "created_at",
                  "customer_name": "customer_name",
                  "deletable": true,
                  "discount_amount": {
                    "amount": "amount",
                    "currency": "currency",
                    "decimals": 1,
                    "display_decimals": 1
                  },
                  "due_at": "due_at",
                  "email_address": "email_address",
                  "id": "id",
                  "invoice_prefix": "invoice_prefix",
                  "issued_at": "issued_at",
                  "line_items": [
                    {
                      "description": "description",
                      "discount_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "id": "id",
                      "initial_price": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "item_discount_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "label": "label",
                      "product_id": "product_id",
                      "quantity": 1.1,
                      "subtotal": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "tax_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "trial_period_days": 1,
                      "unit_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "variant_id": "variant_id"
                    },
                    {
                      "description": "description",
                      "discount_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "id": "id",
                      "initial_price": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "item_discount_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "label": "label",
                      "product_id": "product_id",
                      "quantity": 1.1,
                      "subtotal": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "tax_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "trial_period_days": 1,
                      "unit_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "variant_id": "variant_id"
                    }
                  ],
                  "mailing_address_id": "mailing_address_id",
                  "member_id": "member_id",
                  "membership_id": "membership_id",
                  "memo": "memo",
                  "metadata": {
                    "metadata": "metadata"
                  },
                  "number": "number",
                  "object": "invoice",
                  "overdue": true,
                  "paid_at": "paid_at",
                  "payment_method_configuration": {
                    "disabled": [
                      "disabled",
                      "disabled"
                    ],
                    "enabled": [
                      "enabled",
                      "enabled"
                    ],
                    "include_platform_defaults": true
                  },
                  "payment_method_id": "payment_method_id",
                  "pdf_download_url": "pdf_download_url",
                  "quote": {
                    "accepted_at": "accepted_at",
                    "amount_paid": {
                      "amount": "amount",
                      "currency": "currency",
                      "decimals": 1,
                      "display_decimals": 1
                    },
                    "amount_remaining": {
                      "amount": "amount",
                      "currency": "currency",
                      "decimals": 1,
                      "display_decimals": 1
                    },
                    "deposit_amount": {
                      "amount": "amount",
                      "currency": "currency",
                      "decimals": 1,
                      "display_decimals": 1
                    },
                    "deposit_percentage": 1.1,
                    "invoice_ids": [
                      "invoice_ids",
                      "invoice_ids"
                    ],
                    "payment_url": "payment_url",
                    "sent_at": "sent_at",
                    "signature_url": "signature_url",
                    "signer_email": "signer_email",
                    "signer_name": "signer_name"
                  },
                  "recipient_emails": [
                    "recipient_emails",
                    "recipient_emails"
                  ],
                  "reminders_enabled": true,
                  "scheduled_charge_at": "scheduled_charge_at",
                  "scheduled_collection_method": "charge_automatically",
                  "scheduled_send_at": "scheduled_send_at",
                  "scheduled_send_error": {
                    "code": "code",
                    "message": "message"
                  },
                  "sends_on_due_date": true,
                  "status": "draft",
                  "subscription_starts_at": "subscription_starts_at",
                  "subtotal": {
                    "amount": "amount",
                    "currency": "currency",
                    "decimals": 1,
                    "display_decimals": 1
                  },
                  "tax_amount": {
                    "amount": "amount",
                    "currency": "currency",
                    "decimals": 1,
                    "display_decimals": 1
                  },
                  "time_zone": "time_zone",
                  "total": {
                    "amount": "amount",
                    "currency": "currency",
                    "decimals": 1,
                    "display_decimals": 1
                  },
                  "totals_status": "estimated",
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
        let expectedResponse = Invoice(
            account: AccountSummary(
                id: "id",
                title: "title"
            ),
            accountId: "account_id",
            amountDue: Money(
                amount: "amount",
                currency: "currency",
                decimals: 1,
                displayDecimals: 1
            ),
            billToName: Nullable<String>.value("bill_to_name"),
            billingAddress: Nullable<PaymentAddress>.value(PaymentAddress(
                city: Nullable<String>.value("city"),
                country: Nullable<String>.value("country"),
                line1: Nullable<String>.value("line1"),
                line2: Nullable<String>.value("line2"),
                name: Nullable<String>.value("name"),
                postalCode: Nullable<String>.value("postal_code"),
                state: Nullable<String>.value("state")
            )),
            buyerFeeAmount: Money(
                amount: "amount",
                currency: "currency",
                decimals: 1,
                displayDecimals: 1
            ),
            buyerFeePercentage: 1.1,
            chargeAtSubscriptionStart: true,
            checkoutLink: Nullable<String>.value("checkout_link"),
            createdAt: "created_at",
            customerName: Nullable<String>.value("customer_name"),
            deletable: true,
            discountAmount: Money(
                amount: "amount",
                currency: "currency",
                decimals: 1,
                displayDecimals: 1
            ),
            dueAt: Nullable<String>.value("due_at"),
            emailAddress: Nullable<String>.value("email_address"),
            id: "id",
            invoicePrefix: Nullable<String>.value("invoice_prefix"),
            issuedAt: Nullable<String>.value("issued_at"),
            lineItems: [
                InvoiceLineItem(
                    description: Nullable<String>.value("description"),
                    discountAmount: Nullable<Money>.value(Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    )),
                    id: Nullable<String>.value("id"),
                    initialPrice: Nullable<Money>.value(Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    )),
                    itemDiscountAmount: Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    ),
                    label: Nullable<String>.value("label"),
                    productId: Nullable<String>.value("product_id"),
                    quantity: 1.1,
                    subtotal: Nullable<Money>.value(Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    )),
                    taxAmount: Nullable<Money>.value(Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    )),
                    trialPeriodDays: Nullable<Int>.value(1),
                    unitAmount: Nullable<Money>.value(Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    )),
                    variantId: Nullable<String>.value("variant_id")
                ),
                InvoiceLineItem(
                    description: Nullable<String>.value("description"),
                    discountAmount: Nullable<Money>.value(Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    )),
                    id: Nullable<String>.value("id"),
                    initialPrice: Nullable<Money>.value(Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    )),
                    itemDiscountAmount: Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    ),
                    label: Nullable<String>.value("label"),
                    productId: Nullable<String>.value("product_id"),
                    quantity: 1.1,
                    subtotal: Nullable<Money>.value(Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    )),
                    taxAmount: Nullable<Money>.value(Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    )),
                    trialPeriodDays: Nullable<Int>.value(1),
                    unitAmount: Nullable<Money>.value(Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    )),
                    variantId: Nullable<String>.value("variant_id")
                )
            ],
            mailingAddressId: Nullable<String>.value("mailing_address_id"),
            memberId: Nullable<String>.value("member_id"),
            membershipId: Nullable<String>.value("membership_id"),
            memo: Nullable<String>.value("memo"),
            metadata: [
                "metadata": "metadata"
            ],
            number: "number",
            object: InvoiceObject.invoice,
            overdue: true,
            paidAt: Nullable<String>.value("paid_at"),
            paymentMethodConfiguration: Nullable<CheckoutSessionPaymentMethodConfiguration>.value(CheckoutSessionPaymentMethodConfiguration(
                disabled: [
                    "disabled",
                    "disabled"
                ],
                enabled: [
                    "enabled",
                    "enabled"
                ],
                includePlatformDefaults: true
            )),
            paymentMethodId: Nullable<String>.value("payment_method_id"),
            pdfDownloadUrl: Nullable<String>.value("pdf_download_url"),
            quote: Nullable<InvoiceQuote>.value(InvoiceQuote(
                acceptedAt: Nullable<String>.value("accepted_at"),
                amountPaid: Money(
                    amount: "amount",
                    currency: "currency",
                    decimals: 1,
                    displayDecimals: 1
                ),
                amountRemaining: Money(
                    amount: "amount",
                    currency: "currency",
                    decimals: 1,
                    displayDecimals: 1
                ),
                depositAmount: Nullable<Money>.value(Money(
                    amount: "amount",
                    currency: "currency",
                    decimals: 1,
                    displayDecimals: 1
                )),
                depositPercentage: Nullable<Double>.value(1.1),
                invoiceIds: [
                    "invoice_ids",
                    "invoice_ids"
                ],
                paymentUrl: Nullable<String>.value("payment_url"),
                sentAt: "sent_at",
                signatureUrl: Nullable<String>.value("signature_url"),
                signerEmail: Nullable<String>.value("signer_email"),
                signerName: Nullable<String>.value("signer_name")
            )),
            recipientEmails: [
                "recipient_emails",
                "recipient_emails"
            ],
            remindersEnabled: true,
            scheduledChargeAt: Nullable<String>.value("scheduled_charge_at"),
            scheduledCollectionMethod: Nullable<InvoiceScheduledCollectionMethod>.value(InvoiceScheduledCollectionMethod.chargeAutomatically),
            scheduledSendAt: Nullable<String>.value("scheduled_send_at"),
            scheduledSendError: Nullable<InvoiceScheduledSendError>.value(InvoiceScheduledSendError(
                code: "code",
                message: "message"
            )),
            sendsOnDueDate: true,
            status: InvoiceStatus.draft,
            subscriptionStartsAt: Nullable<String>.value("subscription_starts_at"),
            subtotal: Money(
                amount: "amount",
                currency: "currency",
                decimals: 1,
                displayDecimals: 1
            ),
            taxAmount: Nullable<Money>.value(Money(
                amount: "amount",
                currency: "currency",
                decimals: 1,
                displayDecimals: 1
            )),
            timeZone: "time_zone",
            total: Money(
                amount: "amount",
                currency: "currency",
                decimals: 1,
                displayDecimals: 1
            ),
            totalsStatus: InvoiceTotalsStatus.estimated,
            updatedAt: "updated_at"
        )
        let response = try await client.invoices.create(
            request: .init(
                accountId: "account_id",
                items: [
                    CreateInvoicesRequestItemsItem(

                    ),
                    CreateInvoicesRequestItemsItem(

                    )
                ]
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
                  "account": {
                    "id": "biz_xxxxxxxxxxxxxx",
                    "title": "Shine Time Auto Detailing"
                  },
                  "account_id": "biz_xxxxxxxxxxxxxx",
                  "amount_due": {
                    "amount": "-1234.56",
                    "currency": "usd",
                    "decimals": 2,
                    "display_decimals": 2
                  },
                  "bill_to_name": "bill_to_name",
                  "billing_address": {
                    "city": "Austin",
                    "country": "US",
                    "line1": "1114 Bouldin Ave",
                    "line2": "Unit B",
                    "name": "Dana Whitfield",
                    "postal_code": "78704",
                    "state": "TX"
                  },
                  "buyer_fee_amount": {
                    "amount": "-1234.56",
                    "currency": "usd",
                    "decimals": 2,
                    "display_decimals": 2
                  },
                  "buyer_fee_percentage": 0,
                  "charge_at_subscription_start": false,
                  "checkout_link": "pay_xxxxxxxxxxxxxx.xxxxxxxxxxxxxxxx",
                  "created_at": "2026-01-01T12:00:00.000Z",
                  "customer_name": "Dana",
                  "deletable": false,
                  "discount_amount": {
                    "amount": "-1234.56",
                    "currency": "usd",
                    "decimals": 2,
                    "display_decimals": 2
                  },
                  "due_at": "due_at",
                  "email_address": "marcus@shinetime.example",
                  "id": "pay_xxxxxxxxxxxxxx",
                  "invoice_prefix": "invoice_prefix",
                  "issued_at": "2026-01-01T12:00:00.000Z",
                  "line_items": [
                    {
                      "description": "Deposit toward invoice #xxxxxxxx: $225.00 of $750.00, $525.00 left after this",
                      "discount_amount": {
                        "amount": "-1234.56",
                        "currency": "usd",
                        "decimals": 2,
                        "display_decimals": 2
                      },
                      "id": "li_xxxxxxxxxxxxxx",
                      "initial_price": {
                        "amount": "-1234.56",
                        "currency": "usd",
                        "decimals": 2,
                        "display_decimals": 2
                      },
                      "item_discount_amount": {
                        "amount": "-1234.56",
                        "currency": "usd",
                        "decimals": 2,
                        "display_decimals": 2
                      },
                      "label": "Deposit (30%)",
                      "product_id": "prod_xxxxxxxxxxxxxx",
                      "quantity": 1,
                      "subtotal": {
                        "amount": "-1234.56",
                        "currency": "usd",
                        "decimals": 2,
                        "display_decimals": 2
                      },
                      "tax_amount": {
                        "amount": "-1234.56",
                        "currency": "usd",
                        "decimals": 2,
                        "display_decimals": 2
                      },
                      "trial_period_days": 1,
                      "unit_amount": {
                        "amount": "-1234.56",
                        "currency": "usd",
                        "decimals": 2,
                        "display_decimals": 2
                      },
                      "variant_id": "plan_xxxxxxxxxxxxxx"
                    }
                  ],
                  "mailing_address_id": "mailing_address_id",
                  "member_id": "mber_xxxxxxxxxxxxxx",
                  "membership_id": "mem_xxxxxxxxxxxxxx",
                  "memo": "memo",
                  "metadata": {
                    "key": "value"
                  },
                  "number": "#xxxxxxxx",
                  "object": "invoice",
                  "overdue": false,
                  "paid_at": "paid_at",
                  "payment_method_configuration": {
                    "disabled": [
                      "card"
                    ],
                    "enabled": [
                      "card"
                    ],
                    "include_platform_defaults": true
                  },
                  "payment_method_id": "payt_xxxxxxxxxxxxxx",
                  "pdf_download_url": "https://whop.com/api/invoice_pdf/",
                  "quote": {
                    "accepted_at": "2026-01-01T12:00:00.000Z",
                    "amount_paid": {
                      "amount": "-1234.56",
                      "currency": "usd",
                      "decimals": 2,
                      "display_decimals": 2
                    },
                    "amount_remaining": {
                      "amount": "-1234.56",
                      "currency": "usd",
                      "decimals": 2,
                      "display_decimals": 2
                    },
                    "deposit_amount": {
                      "amount": "-1234.56",
                      "currency": "usd",
                      "decimals": 2,
                      "display_decimals": 2
                    },
                    "deposit_percentage": 1.1,
                    "invoice_ids": [
                      "invoice_ids"
                    ],
                    "payment_url": "payment_url",
                    "sent_at": "2026-01-01T12:00:00.000Z",
                    "signature_url": "https://whop-assets-example.s3.amazonaws.com/xxxxxxxxxxxxxxxxxxxxxxxxxxxx",
                    "signer_email": "signer_email",
                    "signer_name": "Dana Whitfield"
                  },
                  "recipient_emails": [
                    "marcus@shinetime.example"
                  ],
                  "reminders_enabled": true,
                  "scheduled_charge_at": "scheduled_charge_at",
                  "scheduled_collection_method": "charge_automatically",
                  "scheduled_send_at": "scheduled_send_at",
                  "scheduled_send_error": {
                    "code": "code",
                    "message": "message"
                  },
                  "sends_on_due_date": false,
                  "status": "draft",
                  "subscription_starts_at": "subscription_starts_at",
                  "subtotal": {
                    "amount": "-1234.56",
                    "currency": "usd",
                    "decimals": 2,
                    "display_decimals": 2
                  },
                  "tax_amount": {
                    "amount": "-1234.56",
                    "currency": "usd",
                    "decimals": 2,
                    "display_decimals": 2
                  },
                  "time_zone": "UTC",
                  "total": {
                    "amount": "-1234.56",
                    "currency": "usd",
                    "decimals": 2,
                    "display_decimals": 2
                  },
                  "totals_status": "estimated",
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
        let expectedResponse = Invoice(
            account: AccountSummary(
                id: "biz_xxxxxxxxxxxxxx",
                title: "Shine Time Auto Detailing"
            ),
            accountId: "biz_xxxxxxxxxxxxxx",
            amountDue: Money(
                amount: "-1234.56",
                currency: "usd",
                decimals: 2,
                displayDecimals: 2
            ),
            billToName: Nullable<String>.value("bill_to_name"),
            billingAddress: Nullable<PaymentAddress>.value(PaymentAddress(
                city: Nullable<String>.value("Austin"),
                country: Nullable<String>.value("US"),
                line1: Nullable<String>.value("1114 Bouldin Ave"),
                line2: Nullable<String>.value("Unit B"),
                name: Nullable<String>.value("Dana Whitfield"),
                postalCode: Nullable<String>.value("78704"),
                state: Nullable<String>.value("TX")
            )),
            buyerFeeAmount: Money(
                amount: "-1234.56",
                currency: "usd",
                decimals: 2,
                displayDecimals: 2
            ),
            buyerFeePercentage: 0,
            chargeAtSubscriptionStart: false,
            checkoutLink: Nullable<String>.value("pay_xxxxxxxxxxxxxx.xxxxxxxxxxxxxxxx"),
            createdAt: "2026-01-01T12:00:00.000Z",
            customerName: Nullable<String>.value("Dana"),
            deletable: false,
            discountAmount: Money(
                amount: "-1234.56",
                currency: "usd",
                decimals: 2,
                displayDecimals: 2
            ),
            dueAt: Nullable<String>.value("due_at"),
            emailAddress: Nullable<String>.value("marcus@shinetime.example"),
            id: "pay_xxxxxxxxxxxxxx",
            invoicePrefix: Nullable<String>.value("invoice_prefix"),
            issuedAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            lineItems: [
                InvoiceLineItem(
                    description: Nullable<String>.value("Deposit toward invoice #xxxxxxxx: $225.00 of $750.00, $525.00 left after this"),
                    discountAmount: Nullable<Money>.value(Money(
                        amount: "-1234.56",
                        currency: "usd",
                        decimals: 2,
                        displayDecimals: 2
                    )),
                    id: Nullable<String>.value("li_xxxxxxxxxxxxxx"),
                    initialPrice: Nullable<Money>.value(Money(
                        amount: "-1234.56",
                        currency: "usd",
                        decimals: 2,
                        displayDecimals: 2
                    )),
                    itemDiscountAmount: Money(
                        amount: "-1234.56",
                        currency: "usd",
                        decimals: 2,
                        displayDecimals: 2
                    ),
                    label: Nullable<String>.value("Deposit (30%)"),
                    productId: Nullable<String>.value("prod_xxxxxxxxxxxxxx"),
                    quantity: 1,
                    subtotal: Nullable<Money>.value(Money(
                        amount: "-1234.56",
                        currency: "usd",
                        decimals: 2,
                        displayDecimals: 2
                    )),
                    taxAmount: Nullable<Money>.value(Money(
                        amount: "-1234.56",
                        currency: "usd",
                        decimals: 2,
                        displayDecimals: 2
                    )),
                    trialPeriodDays: Nullable<Int>.value(1),
                    unitAmount: Nullable<Money>.value(Money(
                        amount: "-1234.56",
                        currency: "usd",
                        decimals: 2,
                        displayDecimals: 2
                    )),
                    variantId: Nullable<String>.value("plan_xxxxxxxxxxxxxx")
                )
            ],
            mailingAddressId: Nullable<String>.value("mailing_address_id"),
            memberId: Nullable<String>.value("mber_xxxxxxxxxxxxxx"),
            membershipId: Nullable<String>.value("mem_xxxxxxxxxxxxxx"),
            memo: Nullable<String>.value("memo"),
            metadata: [
                "key": "value"
            ],
            number: "#xxxxxxxx",
            object: InvoiceObject.invoice,
            overdue: false,
            paidAt: Nullable<String>.value("paid_at"),
            paymentMethodConfiguration: Nullable<CheckoutSessionPaymentMethodConfiguration>.value(CheckoutSessionPaymentMethodConfiguration(
                disabled: [
                    "card"
                ],
                enabled: [
                    "card"
                ],
                includePlatformDefaults: true
            )),
            paymentMethodId: Nullable<String>.value("payt_xxxxxxxxxxxxxx"),
            pdfDownloadUrl: Nullable<String>.value("https://whop.com/api/invoice_pdf/"),
            quote: Nullable<InvoiceQuote>.value(InvoiceQuote(
                acceptedAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
                amountPaid: Money(
                    amount: "-1234.56",
                    currency: "usd",
                    decimals: 2,
                    displayDecimals: 2
                ),
                amountRemaining: Money(
                    amount: "-1234.56",
                    currency: "usd",
                    decimals: 2,
                    displayDecimals: 2
                ),
                depositAmount: Nullable<Money>.value(Money(
                    amount: "-1234.56",
                    currency: "usd",
                    decimals: 2,
                    displayDecimals: 2
                )),
                depositPercentage: Nullable<Double>.value(1.1),
                invoiceIds: [
                    "invoice_ids"
                ],
                paymentUrl: Nullable<String>.value("payment_url"),
                sentAt: "2026-01-01T12:00:00.000Z",
                signatureUrl: Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/xxxxxxxxxxxxxxxxxxxxxxxxxxxx"),
                signerEmail: Nullable<String>.value("signer_email"),
                signerName: Nullable<String>.value("Dana Whitfield")
            )),
            recipientEmails: [
                "marcus@shinetime.example"
            ],
            remindersEnabled: true,
            scheduledChargeAt: Nullable<String>.value("scheduled_charge_at"),
            scheduledCollectionMethod: Nullable<InvoiceScheduledCollectionMethod>.value(InvoiceScheduledCollectionMethod.chargeAutomatically),
            scheduledSendAt: Nullable<String>.value("scheduled_send_at"),
            scheduledSendError: Nullable<InvoiceScheduledSendError>.value(InvoiceScheduledSendError(
                code: "code",
                message: "message"
            )),
            sendsOnDueDate: false,
            status: InvoiceStatus.draft,
            subscriptionStartsAt: Nullable<String>.value("subscription_starts_at"),
            subtotal: Money(
                amount: "-1234.56",
                currency: "usd",
                decimals: 2,
                displayDecimals: 2
            ),
            taxAmount: Nullable<Money>.value(Money(
                amount: "-1234.56",
                currency: "usd",
                decimals: 2,
                displayDecimals: 2
            )),
            timeZone: "UTC",
            total: Money(
                amount: "-1234.56",
                currency: "usd",
                decimals: 2,
                displayDecimals: 2
            ),
            totalsStatus: InvoiceTotalsStatus.estimated,
            updatedAt: "2026-01-01T12:00:00.000Z"
        )
        let response = try await client.invoices.retrieve(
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
                  "account": {
                    "id": "id",
                    "title": "title"
                  },
                  "account_id": "account_id",
                  "amount_due": {
                    "amount": "amount",
                    "currency": "currency",
                    "decimals": 1,
                    "display_decimals": 1
                  },
                  "bill_to_name": "bill_to_name",
                  "billing_address": {
                    "city": "city",
                    "country": "country",
                    "line1": "line1",
                    "line2": "line2",
                    "name": "name",
                    "postal_code": "postal_code",
                    "state": "state"
                  },
                  "buyer_fee_amount": {
                    "amount": "amount",
                    "currency": "currency",
                    "decimals": 1,
                    "display_decimals": 1
                  },
                  "buyer_fee_percentage": 1.1,
                  "charge_at_subscription_start": true,
                  "checkout_link": "checkout_link",
                  "created_at": "created_at",
                  "customer_name": "customer_name",
                  "deletable": true,
                  "discount_amount": {
                    "amount": "amount",
                    "currency": "currency",
                    "decimals": 1,
                    "display_decimals": 1
                  },
                  "due_at": "due_at",
                  "email_address": "email_address",
                  "id": "id",
                  "invoice_prefix": "invoice_prefix",
                  "issued_at": "issued_at",
                  "line_items": [
                    {
                      "description": "description",
                      "discount_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "id": "id",
                      "initial_price": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "item_discount_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "label": "label",
                      "product_id": "product_id",
                      "quantity": 1.1,
                      "subtotal": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "tax_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "trial_period_days": 1,
                      "unit_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "variant_id": "variant_id"
                    },
                    {
                      "description": "description",
                      "discount_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "id": "id",
                      "initial_price": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "item_discount_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "label": "label",
                      "product_id": "product_id",
                      "quantity": 1.1,
                      "subtotal": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "tax_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "trial_period_days": 1,
                      "unit_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "variant_id": "variant_id"
                    }
                  ],
                  "mailing_address_id": "mailing_address_id",
                  "member_id": "member_id",
                  "membership_id": "membership_id",
                  "memo": "memo",
                  "metadata": {
                    "metadata": "metadata"
                  },
                  "number": "number",
                  "object": "invoice",
                  "overdue": true,
                  "paid_at": "paid_at",
                  "payment_method_configuration": {
                    "disabled": [
                      "disabled",
                      "disabled"
                    ],
                    "enabled": [
                      "enabled",
                      "enabled"
                    ],
                    "include_platform_defaults": true
                  },
                  "payment_method_id": "payment_method_id",
                  "pdf_download_url": "pdf_download_url",
                  "quote": {
                    "accepted_at": "accepted_at",
                    "amount_paid": {
                      "amount": "amount",
                      "currency": "currency",
                      "decimals": 1,
                      "display_decimals": 1
                    },
                    "amount_remaining": {
                      "amount": "amount",
                      "currency": "currency",
                      "decimals": 1,
                      "display_decimals": 1
                    },
                    "deposit_amount": {
                      "amount": "amount",
                      "currency": "currency",
                      "decimals": 1,
                      "display_decimals": 1
                    },
                    "deposit_percentage": 1.1,
                    "invoice_ids": [
                      "invoice_ids",
                      "invoice_ids"
                    ],
                    "payment_url": "payment_url",
                    "sent_at": "sent_at",
                    "signature_url": "signature_url",
                    "signer_email": "signer_email",
                    "signer_name": "signer_name"
                  },
                  "recipient_emails": [
                    "recipient_emails",
                    "recipient_emails"
                  ],
                  "reminders_enabled": true,
                  "scheduled_charge_at": "scheduled_charge_at",
                  "scheduled_collection_method": "charge_automatically",
                  "scheduled_send_at": "scheduled_send_at",
                  "scheduled_send_error": {
                    "code": "code",
                    "message": "message"
                  },
                  "sends_on_due_date": true,
                  "status": "draft",
                  "subscription_starts_at": "subscription_starts_at",
                  "subtotal": {
                    "amount": "amount",
                    "currency": "currency",
                    "decimals": 1,
                    "display_decimals": 1
                  },
                  "tax_amount": {
                    "amount": "amount",
                    "currency": "currency",
                    "decimals": 1,
                    "display_decimals": 1
                  },
                  "time_zone": "time_zone",
                  "total": {
                    "amount": "amount",
                    "currency": "currency",
                    "decimals": 1,
                    "display_decimals": 1
                  },
                  "totals_status": "estimated",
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
        let expectedResponse = Invoice(
            account: AccountSummary(
                id: "id",
                title: "title"
            ),
            accountId: "account_id",
            amountDue: Money(
                amount: "amount",
                currency: "currency",
                decimals: 1,
                displayDecimals: 1
            ),
            billToName: Nullable<String>.value("bill_to_name"),
            billingAddress: Nullable<PaymentAddress>.value(PaymentAddress(
                city: Nullable<String>.value("city"),
                country: Nullable<String>.value("country"),
                line1: Nullable<String>.value("line1"),
                line2: Nullable<String>.value("line2"),
                name: Nullable<String>.value("name"),
                postalCode: Nullable<String>.value("postal_code"),
                state: Nullable<String>.value("state")
            )),
            buyerFeeAmount: Money(
                amount: "amount",
                currency: "currency",
                decimals: 1,
                displayDecimals: 1
            ),
            buyerFeePercentage: 1.1,
            chargeAtSubscriptionStart: true,
            checkoutLink: Nullable<String>.value("checkout_link"),
            createdAt: "created_at",
            customerName: Nullable<String>.value("customer_name"),
            deletable: true,
            discountAmount: Money(
                amount: "amount",
                currency: "currency",
                decimals: 1,
                displayDecimals: 1
            ),
            dueAt: Nullable<String>.value("due_at"),
            emailAddress: Nullable<String>.value("email_address"),
            id: "id",
            invoicePrefix: Nullable<String>.value("invoice_prefix"),
            issuedAt: Nullable<String>.value("issued_at"),
            lineItems: [
                InvoiceLineItem(
                    description: Nullable<String>.value("description"),
                    discountAmount: Nullable<Money>.value(Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    )),
                    id: Nullable<String>.value("id"),
                    initialPrice: Nullable<Money>.value(Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    )),
                    itemDiscountAmount: Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    ),
                    label: Nullable<String>.value("label"),
                    productId: Nullable<String>.value("product_id"),
                    quantity: 1.1,
                    subtotal: Nullable<Money>.value(Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    )),
                    taxAmount: Nullable<Money>.value(Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    )),
                    trialPeriodDays: Nullable<Int>.value(1),
                    unitAmount: Nullable<Money>.value(Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    )),
                    variantId: Nullable<String>.value("variant_id")
                ),
                InvoiceLineItem(
                    description: Nullable<String>.value("description"),
                    discountAmount: Nullable<Money>.value(Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    )),
                    id: Nullable<String>.value("id"),
                    initialPrice: Nullable<Money>.value(Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    )),
                    itemDiscountAmount: Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    ),
                    label: Nullable<String>.value("label"),
                    productId: Nullable<String>.value("product_id"),
                    quantity: 1.1,
                    subtotal: Nullable<Money>.value(Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    )),
                    taxAmount: Nullable<Money>.value(Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    )),
                    trialPeriodDays: Nullable<Int>.value(1),
                    unitAmount: Nullable<Money>.value(Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    )),
                    variantId: Nullable<String>.value("variant_id")
                )
            ],
            mailingAddressId: Nullable<String>.value("mailing_address_id"),
            memberId: Nullable<String>.value("member_id"),
            membershipId: Nullable<String>.value("membership_id"),
            memo: Nullable<String>.value("memo"),
            metadata: [
                "metadata": "metadata"
            ],
            number: "number",
            object: InvoiceObject.invoice,
            overdue: true,
            paidAt: Nullable<String>.value("paid_at"),
            paymentMethodConfiguration: Nullable<CheckoutSessionPaymentMethodConfiguration>.value(CheckoutSessionPaymentMethodConfiguration(
                disabled: [
                    "disabled",
                    "disabled"
                ],
                enabled: [
                    "enabled",
                    "enabled"
                ],
                includePlatformDefaults: true
            )),
            paymentMethodId: Nullable<String>.value("payment_method_id"),
            pdfDownloadUrl: Nullable<String>.value("pdf_download_url"),
            quote: Nullable<InvoiceQuote>.value(InvoiceQuote(
                acceptedAt: Nullable<String>.value("accepted_at"),
                amountPaid: Money(
                    amount: "amount",
                    currency: "currency",
                    decimals: 1,
                    displayDecimals: 1
                ),
                amountRemaining: Money(
                    amount: "amount",
                    currency: "currency",
                    decimals: 1,
                    displayDecimals: 1
                ),
                depositAmount: Nullable<Money>.value(Money(
                    amount: "amount",
                    currency: "currency",
                    decimals: 1,
                    displayDecimals: 1
                )),
                depositPercentage: Nullable<Double>.value(1.1),
                invoiceIds: [
                    "invoice_ids",
                    "invoice_ids"
                ],
                paymentUrl: Nullable<String>.value("payment_url"),
                sentAt: "sent_at",
                signatureUrl: Nullable<String>.value("signature_url"),
                signerEmail: Nullable<String>.value("signer_email"),
                signerName: Nullable<String>.value("signer_name")
            )),
            recipientEmails: [
                "recipient_emails",
                "recipient_emails"
            ],
            remindersEnabled: true,
            scheduledChargeAt: Nullable<String>.value("scheduled_charge_at"),
            scheduledCollectionMethod: Nullable<InvoiceScheduledCollectionMethod>.value(InvoiceScheduledCollectionMethod.chargeAutomatically),
            scheduledSendAt: Nullable<String>.value("scheduled_send_at"),
            scheduledSendError: Nullable<InvoiceScheduledSendError>.value(InvoiceScheduledSendError(
                code: "code",
                message: "message"
            )),
            sendsOnDueDate: true,
            status: InvoiceStatus.draft,
            subscriptionStartsAt: Nullable<String>.value("subscription_starts_at"),
            subtotal: Money(
                amount: "amount",
                currency: "currency",
                decimals: 1,
                displayDecimals: 1
            ),
            taxAmount: Nullable<Money>.value(Money(
                amount: "amount",
                currency: "currency",
                decimals: 1,
                displayDecimals: 1
            )),
            timeZone: "time_zone",
            total: Money(
                amount: "amount",
                currency: "currency",
                decimals: 1,
                displayDecimals: 1
            ),
            totalsStatus: InvoiceTotalsStatus.estimated,
            updatedAt: "updated_at"
        )
        let response = try await client.invoices.retrieve(
            id: "id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func delete1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "deleted": true,
                  "id": "pay_xxxxxxxxxxxxxx"
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = DeleteInvoicesResponse(
            deleted: true,
            id: "pay_xxxxxxxxxxxxxx"
        )
        let response = try await client.invoices.delete(
            id: "id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func delete2() async throws -> Void {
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
        let expectedResponse = DeleteInvoicesResponse(
            deleted: true,
            id: "id"
        )
        let response = try await client.invoices.delete(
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
                  "account": {
                    "id": "biz_xxxxxxxxxxxxxx",
                    "title": "Shine Time Auto Detailing"
                  },
                  "account_id": "biz_xxxxxxxxxxxxxx",
                  "amount_due": {
                    "amount": "-1234.56",
                    "currency": "usd",
                    "decimals": 2,
                    "display_decimals": 2
                  },
                  "bill_to_name": "bill_to_name",
                  "billing_address": {
                    "city": "Austin",
                    "country": "US",
                    "line1": "1114 Bouldin Ave",
                    "line2": "Unit B",
                    "name": "Dana Whitfield",
                    "postal_code": "78704",
                    "state": "TX"
                  },
                  "buyer_fee_amount": {
                    "amount": "-1234.56",
                    "currency": "usd",
                    "decimals": 2,
                    "display_decimals": 2
                  },
                  "buyer_fee_percentage": 0,
                  "charge_at_subscription_start": false,
                  "checkout_link": "pay_xxxxxxxxxxxxxx.xxxxxxxxxxxxxxxx",
                  "created_at": "2026-01-01T12:00:00.000Z",
                  "customer_name": "Dana",
                  "deletable": false,
                  "discount_amount": {
                    "amount": "-1234.56",
                    "currency": "usd",
                    "decimals": 2,
                    "display_decimals": 2
                  },
                  "due_at": "due_at",
                  "email_address": "marcus@shinetime.example",
                  "id": "pay_xxxxxxxxxxxxxx",
                  "invoice_prefix": "invoice_prefix",
                  "issued_at": "2026-01-01T12:00:00.000Z",
                  "line_items": [
                    {
                      "description": "Deposit toward invoice #xxxxxxxx: $225.00 of $750.00, $525.00 left after this",
                      "discount_amount": {
                        "amount": "-1234.56",
                        "currency": "usd",
                        "decimals": 2,
                        "display_decimals": 2
                      },
                      "id": "li_xxxxxxxxxxxxxx",
                      "initial_price": {
                        "amount": "-1234.56",
                        "currency": "usd",
                        "decimals": 2,
                        "display_decimals": 2
                      },
                      "item_discount_amount": {
                        "amount": "-1234.56",
                        "currency": "usd",
                        "decimals": 2,
                        "display_decimals": 2
                      },
                      "label": "Deposit (30%)",
                      "product_id": "prod_xxxxxxxxxxxxxx",
                      "quantity": 1,
                      "subtotal": {
                        "amount": "-1234.56",
                        "currency": "usd",
                        "decimals": 2,
                        "display_decimals": 2
                      },
                      "tax_amount": {
                        "amount": "-1234.56",
                        "currency": "usd",
                        "decimals": 2,
                        "display_decimals": 2
                      },
                      "trial_period_days": 1,
                      "unit_amount": {
                        "amount": "-1234.56",
                        "currency": "usd",
                        "decimals": 2,
                        "display_decimals": 2
                      },
                      "variant_id": "plan_xxxxxxxxxxxxxx"
                    }
                  ],
                  "mailing_address_id": "mailing_address_id",
                  "member_id": "mber_xxxxxxxxxxxxxx",
                  "membership_id": "mem_xxxxxxxxxxxxxx",
                  "memo": "memo",
                  "metadata": {
                    "key": "value"
                  },
                  "number": "#xxxxxxxx",
                  "object": "invoice",
                  "overdue": false,
                  "paid_at": "paid_at",
                  "payment_method_configuration": {
                    "disabled": [
                      "card"
                    ],
                    "enabled": [
                      "card"
                    ],
                    "include_platform_defaults": true
                  },
                  "payment_method_id": "payt_xxxxxxxxxxxxxx",
                  "pdf_download_url": "https://whop.com/api/invoice_pdf/",
                  "quote": {
                    "accepted_at": "2026-01-01T12:00:00.000Z",
                    "amount_paid": {
                      "amount": "-1234.56",
                      "currency": "usd",
                      "decimals": 2,
                      "display_decimals": 2
                    },
                    "amount_remaining": {
                      "amount": "-1234.56",
                      "currency": "usd",
                      "decimals": 2,
                      "display_decimals": 2
                    },
                    "deposit_amount": {
                      "amount": "-1234.56",
                      "currency": "usd",
                      "decimals": 2,
                      "display_decimals": 2
                    },
                    "deposit_percentage": 1.1,
                    "invoice_ids": [
                      "invoice_ids"
                    ],
                    "payment_url": "payment_url",
                    "sent_at": "2026-01-01T12:00:00.000Z",
                    "signature_url": "https://whop-assets-example.s3.amazonaws.com/xxxxxxxxxxxxxxxxxxxxxxxxxxxx",
                    "signer_email": "signer_email",
                    "signer_name": "Dana Whitfield"
                  },
                  "recipient_emails": [
                    "marcus@shinetime.example"
                  ],
                  "reminders_enabled": true,
                  "scheduled_charge_at": "scheduled_charge_at",
                  "scheduled_collection_method": "charge_automatically",
                  "scheduled_send_at": "scheduled_send_at",
                  "scheduled_send_error": {
                    "code": "code",
                    "message": "message"
                  },
                  "sends_on_due_date": false,
                  "status": "draft",
                  "subscription_starts_at": "subscription_starts_at",
                  "subtotal": {
                    "amount": "-1234.56",
                    "currency": "usd",
                    "decimals": 2,
                    "display_decimals": 2
                  },
                  "tax_amount": {
                    "amount": "-1234.56",
                    "currency": "usd",
                    "decimals": 2,
                    "display_decimals": 2
                  },
                  "time_zone": "UTC",
                  "total": {
                    "amount": "-1234.56",
                    "currency": "usd",
                    "decimals": 2,
                    "display_decimals": 2
                  },
                  "totals_status": "estimated",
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
        let expectedResponse = Invoice(
            account: AccountSummary(
                id: "biz_xxxxxxxxxxxxxx",
                title: "Shine Time Auto Detailing"
            ),
            accountId: "biz_xxxxxxxxxxxxxx",
            amountDue: Money(
                amount: "-1234.56",
                currency: "usd",
                decimals: 2,
                displayDecimals: 2
            ),
            billToName: Nullable<String>.value("bill_to_name"),
            billingAddress: Nullable<PaymentAddress>.value(PaymentAddress(
                city: Nullable<String>.value("Austin"),
                country: Nullable<String>.value("US"),
                line1: Nullable<String>.value("1114 Bouldin Ave"),
                line2: Nullable<String>.value("Unit B"),
                name: Nullable<String>.value("Dana Whitfield"),
                postalCode: Nullable<String>.value("78704"),
                state: Nullable<String>.value("TX")
            )),
            buyerFeeAmount: Money(
                amount: "-1234.56",
                currency: "usd",
                decimals: 2,
                displayDecimals: 2
            ),
            buyerFeePercentage: 0,
            chargeAtSubscriptionStart: false,
            checkoutLink: Nullable<String>.value("pay_xxxxxxxxxxxxxx.xxxxxxxxxxxxxxxx"),
            createdAt: "2026-01-01T12:00:00.000Z",
            customerName: Nullable<String>.value("Dana"),
            deletable: false,
            discountAmount: Money(
                amount: "-1234.56",
                currency: "usd",
                decimals: 2,
                displayDecimals: 2
            ),
            dueAt: Nullable<String>.value("due_at"),
            emailAddress: Nullable<String>.value("marcus@shinetime.example"),
            id: "pay_xxxxxxxxxxxxxx",
            invoicePrefix: Nullable<String>.value("invoice_prefix"),
            issuedAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            lineItems: [
                InvoiceLineItem(
                    description: Nullable<String>.value("Deposit toward invoice #xxxxxxxx: $225.00 of $750.00, $525.00 left after this"),
                    discountAmount: Nullable<Money>.value(Money(
                        amount: "-1234.56",
                        currency: "usd",
                        decimals: 2,
                        displayDecimals: 2
                    )),
                    id: Nullable<String>.value("li_xxxxxxxxxxxxxx"),
                    initialPrice: Nullable<Money>.value(Money(
                        amount: "-1234.56",
                        currency: "usd",
                        decimals: 2,
                        displayDecimals: 2
                    )),
                    itemDiscountAmount: Money(
                        amount: "-1234.56",
                        currency: "usd",
                        decimals: 2,
                        displayDecimals: 2
                    ),
                    label: Nullable<String>.value("Deposit (30%)"),
                    productId: Nullable<String>.value("prod_xxxxxxxxxxxxxx"),
                    quantity: 1,
                    subtotal: Nullable<Money>.value(Money(
                        amount: "-1234.56",
                        currency: "usd",
                        decimals: 2,
                        displayDecimals: 2
                    )),
                    taxAmount: Nullable<Money>.value(Money(
                        amount: "-1234.56",
                        currency: "usd",
                        decimals: 2,
                        displayDecimals: 2
                    )),
                    trialPeriodDays: Nullable<Int>.value(1),
                    unitAmount: Nullable<Money>.value(Money(
                        amount: "-1234.56",
                        currency: "usd",
                        decimals: 2,
                        displayDecimals: 2
                    )),
                    variantId: Nullable<String>.value("plan_xxxxxxxxxxxxxx")
                )
            ],
            mailingAddressId: Nullable<String>.value("mailing_address_id"),
            memberId: Nullable<String>.value("mber_xxxxxxxxxxxxxx"),
            membershipId: Nullable<String>.value("mem_xxxxxxxxxxxxxx"),
            memo: Nullable<String>.value("memo"),
            metadata: [
                "key": "value"
            ],
            number: "#xxxxxxxx",
            object: InvoiceObject.invoice,
            overdue: false,
            paidAt: Nullable<String>.value("paid_at"),
            paymentMethodConfiguration: Nullable<CheckoutSessionPaymentMethodConfiguration>.value(CheckoutSessionPaymentMethodConfiguration(
                disabled: [
                    "card"
                ],
                enabled: [
                    "card"
                ],
                includePlatformDefaults: true
            )),
            paymentMethodId: Nullable<String>.value("payt_xxxxxxxxxxxxxx"),
            pdfDownloadUrl: Nullable<String>.value("https://whop.com/api/invoice_pdf/"),
            quote: Nullable<InvoiceQuote>.value(InvoiceQuote(
                acceptedAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
                amountPaid: Money(
                    amount: "-1234.56",
                    currency: "usd",
                    decimals: 2,
                    displayDecimals: 2
                ),
                amountRemaining: Money(
                    amount: "-1234.56",
                    currency: "usd",
                    decimals: 2,
                    displayDecimals: 2
                ),
                depositAmount: Nullable<Money>.value(Money(
                    amount: "-1234.56",
                    currency: "usd",
                    decimals: 2,
                    displayDecimals: 2
                )),
                depositPercentage: Nullable<Double>.value(1.1),
                invoiceIds: [
                    "invoice_ids"
                ],
                paymentUrl: Nullable<String>.value("payment_url"),
                sentAt: "2026-01-01T12:00:00.000Z",
                signatureUrl: Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/xxxxxxxxxxxxxxxxxxxxxxxxxxxx"),
                signerEmail: Nullable<String>.value("signer_email"),
                signerName: Nullable<String>.value("Dana Whitfield")
            )),
            recipientEmails: [
                "marcus@shinetime.example"
            ],
            remindersEnabled: true,
            scheduledChargeAt: Nullable<String>.value("scheduled_charge_at"),
            scheduledCollectionMethod: Nullable<InvoiceScheduledCollectionMethod>.value(InvoiceScheduledCollectionMethod.chargeAutomatically),
            scheduledSendAt: Nullable<String>.value("scheduled_send_at"),
            scheduledSendError: Nullable<InvoiceScheduledSendError>.value(InvoiceScheduledSendError(
                code: "code",
                message: "message"
            )),
            sendsOnDueDate: false,
            status: InvoiceStatus.draft,
            subscriptionStartsAt: Nullable<String>.value("subscription_starts_at"),
            subtotal: Money(
                amount: "-1234.56",
                currency: "usd",
                decimals: 2,
                displayDecimals: 2
            ),
            taxAmount: Nullable<Money>.value(Money(
                amount: "-1234.56",
                currency: "usd",
                decimals: 2,
                displayDecimals: 2
            )),
            timeZone: "UTC",
            total: Money(
                amount: "-1234.56",
                currency: "usd",
                decimals: 2,
                displayDecimals: 2
            ),
            totalsStatus: InvoiceTotalsStatus.estimated,
            updatedAt: "2026-01-01T12:00:00.000Z"
        )
        let response = try await client.invoices.update(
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
                  "account": {
                    "id": "id",
                    "title": "title"
                  },
                  "account_id": "account_id",
                  "amount_due": {
                    "amount": "amount",
                    "currency": "currency",
                    "decimals": 1,
                    "display_decimals": 1
                  },
                  "bill_to_name": "bill_to_name",
                  "billing_address": {
                    "city": "city",
                    "country": "country",
                    "line1": "line1",
                    "line2": "line2",
                    "name": "name",
                    "postal_code": "postal_code",
                    "state": "state"
                  },
                  "buyer_fee_amount": {
                    "amount": "amount",
                    "currency": "currency",
                    "decimals": 1,
                    "display_decimals": 1
                  },
                  "buyer_fee_percentage": 1.1,
                  "charge_at_subscription_start": true,
                  "checkout_link": "checkout_link",
                  "created_at": "created_at",
                  "customer_name": "customer_name",
                  "deletable": true,
                  "discount_amount": {
                    "amount": "amount",
                    "currency": "currency",
                    "decimals": 1,
                    "display_decimals": 1
                  },
                  "due_at": "due_at",
                  "email_address": "email_address",
                  "id": "id",
                  "invoice_prefix": "invoice_prefix",
                  "issued_at": "issued_at",
                  "line_items": [
                    {
                      "description": "description",
                      "discount_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "id": "id",
                      "initial_price": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "item_discount_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "label": "label",
                      "product_id": "product_id",
                      "quantity": 1.1,
                      "subtotal": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "tax_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "trial_period_days": 1,
                      "unit_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "variant_id": "variant_id"
                    },
                    {
                      "description": "description",
                      "discount_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "id": "id",
                      "initial_price": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "item_discount_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "label": "label",
                      "product_id": "product_id",
                      "quantity": 1.1,
                      "subtotal": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "tax_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "trial_period_days": 1,
                      "unit_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "variant_id": "variant_id"
                    }
                  ],
                  "mailing_address_id": "mailing_address_id",
                  "member_id": "member_id",
                  "membership_id": "membership_id",
                  "memo": "memo",
                  "metadata": {
                    "metadata": "metadata"
                  },
                  "number": "number",
                  "object": "invoice",
                  "overdue": true,
                  "paid_at": "paid_at",
                  "payment_method_configuration": {
                    "disabled": [
                      "disabled",
                      "disabled"
                    ],
                    "enabled": [
                      "enabled",
                      "enabled"
                    ],
                    "include_platform_defaults": true
                  },
                  "payment_method_id": "payment_method_id",
                  "pdf_download_url": "pdf_download_url",
                  "quote": {
                    "accepted_at": "accepted_at",
                    "amount_paid": {
                      "amount": "amount",
                      "currency": "currency",
                      "decimals": 1,
                      "display_decimals": 1
                    },
                    "amount_remaining": {
                      "amount": "amount",
                      "currency": "currency",
                      "decimals": 1,
                      "display_decimals": 1
                    },
                    "deposit_amount": {
                      "amount": "amount",
                      "currency": "currency",
                      "decimals": 1,
                      "display_decimals": 1
                    },
                    "deposit_percentage": 1.1,
                    "invoice_ids": [
                      "invoice_ids",
                      "invoice_ids"
                    ],
                    "payment_url": "payment_url",
                    "sent_at": "sent_at",
                    "signature_url": "signature_url",
                    "signer_email": "signer_email",
                    "signer_name": "signer_name"
                  },
                  "recipient_emails": [
                    "recipient_emails",
                    "recipient_emails"
                  ],
                  "reminders_enabled": true,
                  "scheduled_charge_at": "scheduled_charge_at",
                  "scheduled_collection_method": "charge_automatically",
                  "scheduled_send_at": "scheduled_send_at",
                  "scheduled_send_error": {
                    "code": "code",
                    "message": "message"
                  },
                  "sends_on_due_date": true,
                  "status": "draft",
                  "subscription_starts_at": "subscription_starts_at",
                  "subtotal": {
                    "amount": "amount",
                    "currency": "currency",
                    "decimals": 1,
                    "display_decimals": 1
                  },
                  "tax_amount": {
                    "amount": "amount",
                    "currency": "currency",
                    "decimals": 1,
                    "display_decimals": 1
                  },
                  "time_zone": "time_zone",
                  "total": {
                    "amount": "amount",
                    "currency": "currency",
                    "decimals": 1,
                    "display_decimals": 1
                  },
                  "totals_status": "estimated",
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
        let expectedResponse = Invoice(
            account: AccountSummary(
                id: "id",
                title: "title"
            ),
            accountId: "account_id",
            amountDue: Money(
                amount: "amount",
                currency: "currency",
                decimals: 1,
                displayDecimals: 1
            ),
            billToName: Nullable<String>.value("bill_to_name"),
            billingAddress: Nullable<PaymentAddress>.value(PaymentAddress(
                city: Nullable<String>.value("city"),
                country: Nullable<String>.value("country"),
                line1: Nullable<String>.value("line1"),
                line2: Nullable<String>.value("line2"),
                name: Nullable<String>.value("name"),
                postalCode: Nullable<String>.value("postal_code"),
                state: Nullable<String>.value("state")
            )),
            buyerFeeAmount: Money(
                amount: "amount",
                currency: "currency",
                decimals: 1,
                displayDecimals: 1
            ),
            buyerFeePercentage: 1.1,
            chargeAtSubscriptionStart: true,
            checkoutLink: Nullable<String>.value("checkout_link"),
            createdAt: "created_at",
            customerName: Nullable<String>.value("customer_name"),
            deletable: true,
            discountAmount: Money(
                amount: "amount",
                currency: "currency",
                decimals: 1,
                displayDecimals: 1
            ),
            dueAt: Nullable<String>.value("due_at"),
            emailAddress: Nullable<String>.value("email_address"),
            id: "id",
            invoicePrefix: Nullable<String>.value("invoice_prefix"),
            issuedAt: Nullable<String>.value("issued_at"),
            lineItems: [
                InvoiceLineItem(
                    description: Nullable<String>.value("description"),
                    discountAmount: Nullable<Money>.value(Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    )),
                    id: Nullable<String>.value("id"),
                    initialPrice: Nullable<Money>.value(Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    )),
                    itemDiscountAmount: Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    ),
                    label: Nullable<String>.value("label"),
                    productId: Nullable<String>.value("product_id"),
                    quantity: 1.1,
                    subtotal: Nullable<Money>.value(Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    )),
                    taxAmount: Nullable<Money>.value(Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    )),
                    trialPeriodDays: Nullable<Int>.value(1),
                    unitAmount: Nullable<Money>.value(Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    )),
                    variantId: Nullable<String>.value("variant_id")
                ),
                InvoiceLineItem(
                    description: Nullable<String>.value("description"),
                    discountAmount: Nullable<Money>.value(Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    )),
                    id: Nullable<String>.value("id"),
                    initialPrice: Nullable<Money>.value(Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    )),
                    itemDiscountAmount: Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    ),
                    label: Nullable<String>.value("label"),
                    productId: Nullable<String>.value("product_id"),
                    quantity: 1.1,
                    subtotal: Nullable<Money>.value(Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    )),
                    taxAmount: Nullable<Money>.value(Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    )),
                    trialPeriodDays: Nullable<Int>.value(1),
                    unitAmount: Nullable<Money>.value(Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    )),
                    variantId: Nullable<String>.value("variant_id")
                )
            ],
            mailingAddressId: Nullable<String>.value("mailing_address_id"),
            memberId: Nullable<String>.value("member_id"),
            membershipId: Nullable<String>.value("membership_id"),
            memo: Nullable<String>.value("memo"),
            metadata: [
                "metadata": "metadata"
            ],
            number: "number",
            object: InvoiceObject.invoice,
            overdue: true,
            paidAt: Nullable<String>.value("paid_at"),
            paymentMethodConfiguration: Nullable<CheckoutSessionPaymentMethodConfiguration>.value(CheckoutSessionPaymentMethodConfiguration(
                disabled: [
                    "disabled",
                    "disabled"
                ],
                enabled: [
                    "enabled",
                    "enabled"
                ],
                includePlatformDefaults: true
            )),
            paymentMethodId: Nullable<String>.value("payment_method_id"),
            pdfDownloadUrl: Nullable<String>.value("pdf_download_url"),
            quote: Nullable<InvoiceQuote>.value(InvoiceQuote(
                acceptedAt: Nullable<String>.value("accepted_at"),
                amountPaid: Money(
                    amount: "amount",
                    currency: "currency",
                    decimals: 1,
                    displayDecimals: 1
                ),
                amountRemaining: Money(
                    amount: "amount",
                    currency: "currency",
                    decimals: 1,
                    displayDecimals: 1
                ),
                depositAmount: Nullable<Money>.value(Money(
                    amount: "amount",
                    currency: "currency",
                    decimals: 1,
                    displayDecimals: 1
                )),
                depositPercentage: Nullable<Double>.value(1.1),
                invoiceIds: [
                    "invoice_ids",
                    "invoice_ids"
                ],
                paymentUrl: Nullable<String>.value("payment_url"),
                sentAt: "sent_at",
                signatureUrl: Nullable<String>.value("signature_url"),
                signerEmail: Nullable<String>.value("signer_email"),
                signerName: Nullable<String>.value("signer_name")
            )),
            recipientEmails: [
                "recipient_emails",
                "recipient_emails"
            ],
            remindersEnabled: true,
            scheduledChargeAt: Nullable<String>.value("scheduled_charge_at"),
            scheduledCollectionMethod: Nullable<InvoiceScheduledCollectionMethod>.value(InvoiceScheduledCollectionMethod.chargeAutomatically),
            scheduledSendAt: Nullable<String>.value("scheduled_send_at"),
            scheduledSendError: Nullable<InvoiceScheduledSendError>.value(InvoiceScheduledSendError(
                code: "code",
                message: "message"
            )),
            sendsOnDueDate: true,
            status: InvoiceStatus.draft,
            subscriptionStartsAt: Nullable<String>.value("subscription_starts_at"),
            subtotal: Money(
                amount: "amount",
                currency: "currency",
                decimals: 1,
                displayDecimals: 1
            ),
            taxAmount: Nullable<Money>.value(Money(
                amount: "amount",
                currency: "currency",
                decimals: 1,
                displayDecimals: 1
            )),
            timeZone: "time_zone",
            total: Money(
                amount: "amount",
                currency: "currency",
                decimals: 1,
                displayDecimals: 1
            ),
            totalsStatus: InvoiceTotalsStatus.estimated,
            updatedAt: "updated_at"
        )
        let response = try await client.invoices.update(
            id: "id",
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func charge1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "account": {
                    "id": "biz_xxxxxxxxxxxxxx",
                    "title": "Shine Time Auto Detailing"
                  },
                  "account_id": "biz_xxxxxxxxxxxxxx",
                  "amount_due": {
                    "amount": "-1234.56",
                    "currency": "usd",
                    "decimals": 2,
                    "display_decimals": 2
                  },
                  "bill_to_name": "bill_to_name",
                  "billing_address": {
                    "city": "Austin",
                    "country": "US",
                    "line1": "1114 Bouldin Ave",
                    "line2": "Unit B",
                    "name": "Dana Whitfield",
                    "postal_code": "78704",
                    "state": "TX"
                  },
                  "buyer_fee_amount": {
                    "amount": "-1234.56",
                    "currency": "usd",
                    "decimals": 2,
                    "display_decimals": 2
                  },
                  "buyer_fee_percentage": 0,
                  "charge_at_subscription_start": false,
                  "checkout_link": "pay_xxxxxxxxxxxxxx.xxxxxxxxxxxxxxxx",
                  "created_at": "2026-01-01T12:00:00.000Z",
                  "customer_name": "Dana",
                  "deletable": false,
                  "discount_amount": {
                    "amount": "-1234.56",
                    "currency": "usd",
                    "decimals": 2,
                    "display_decimals": 2
                  },
                  "due_at": "due_at",
                  "email_address": "marcus@shinetime.example",
                  "id": "pay_xxxxxxxxxxxxxx",
                  "invoice_prefix": "invoice_prefix",
                  "issued_at": "2026-01-01T12:00:00.000Z",
                  "line_items": [
                    {
                      "description": "Deposit toward invoice #xxxxxxxx: $225.00 of $750.00, $525.00 left after this",
                      "discount_amount": {
                        "amount": "-1234.56",
                        "currency": "usd",
                        "decimals": 2,
                        "display_decimals": 2
                      },
                      "id": "li_xxxxxxxxxxxxxx",
                      "initial_price": {
                        "amount": "-1234.56",
                        "currency": "usd",
                        "decimals": 2,
                        "display_decimals": 2
                      },
                      "item_discount_amount": {
                        "amount": "-1234.56",
                        "currency": "usd",
                        "decimals": 2,
                        "display_decimals": 2
                      },
                      "label": "Deposit (30%)",
                      "product_id": "prod_xxxxxxxxxxxxxx",
                      "quantity": 1,
                      "subtotal": {
                        "amount": "-1234.56",
                        "currency": "usd",
                        "decimals": 2,
                        "display_decimals": 2
                      },
                      "tax_amount": {
                        "amount": "-1234.56",
                        "currency": "usd",
                        "decimals": 2,
                        "display_decimals": 2
                      },
                      "trial_period_days": 1,
                      "unit_amount": {
                        "amount": "-1234.56",
                        "currency": "usd",
                        "decimals": 2,
                        "display_decimals": 2
                      },
                      "variant_id": "plan_xxxxxxxxxxxxxx"
                    }
                  ],
                  "mailing_address_id": "mailing_address_id",
                  "member_id": "mber_xxxxxxxxxxxxxx",
                  "membership_id": "mem_xxxxxxxxxxxxxx",
                  "memo": "memo",
                  "metadata": {
                    "key": "value"
                  },
                  "number": "#xxxxxxxx",
                  "object": "invoice",
                  "overdue": false,
                  "paid_at": "paid_at",
                  "payment_method_configuration": {
                    "disabled": [
                      "card"
                    ],
                    "enabled": [
                      "card"
                    ],
                    "include_platform_defaults": true
                  },
                  "payment_method_id": "payt_xxxxxxxxxxxxxx",
                  "pdf_download_url": "https://whop.com/api/invoice_pdf/",
                  "quote": {
                    "accepted_at": "2026-01-01T12:00:00.000Z",
                    "amount_paid": {
                      "amount": "-1234.56",
                      "currency": "usd",
                      "decimals": 2,
                      "display_decimals": 2
                    },
                    "amount_remaining": {
                      "amount": "-1234.56",
                      "currency": "usd",
                      "decimals": 2,
                      "display_decimals": 2
                    },
                    "deposit_amount": {
                      "amount": "-1234.56",
                      "currency": "usd",
                      "decimals": 2,
                      "display_decimals": 2
                    },
                    "deposit_percentage": 1.1,
                    "invoice_ids": [
                      "invoice_ids"
                    ],
                    "payment_url": "payment_url",
                    "sent_at": "2026-01-01T12:00:00.000Z",
                    "signature_url": "https://whop-assets-example.s3.amazonaws.com/xxxxxxxxxxxxxxxxxxxxxxxxxxxx",
                    "signer_email": "signer_email",
                    "signer_name": "Dana Whitfield"
                  },
                  "recipient_emails": [
                    "marcus@shinetime.example"
                  ],
                  "reminders_enabled": true,
                  "scheduled_charge_at": "scheduled_charge_at",
                  "scheduled_collection_method": "charge_automatically",
                  "scheduled_send_at": "scheduled_send_at",
                  "scheduled_send_error": {
                    "code": "code",
                    "message": "message"
                  },
                  "sends_on_due_date": false,
                  "status": "draft",
                  "subscription_starts_at": "subscription_starts_at",
                  "subtotal": {
                    "amount": "-1234.56",
                    "currency": "usd",
                    "decimals": 2,
                    "display_decimals": 2
                  },
                  "tax_amount": {
                    "amount": "-1234.56",
                    "currency": "usd",
                    "decimals": 2,
                    "display_decimals": 2
                  },
                  "time_zone": "UTC",
                  "total": {
                    "amount": "-1234.56",
                    "currency": "usd",
                    "decimals": 2,
                    "display_decimals": 2
                  },
                  "totals_status": "estimated",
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
        let expectedResponse = Invoice(
            account: AccountSummary(
                id: "biz_xxxxxxxxxxxxxx",
                title: "Shine Time Auto Detailing"
            ),
            accountId: "biz_xxxxxxxxxxxxxx",
            amountDue: Money(
                amount: "-1234.56",
                currency: "usd",
                decimals: 2,
                displayDecimals: 2
            ),
            billToName: Nullable<String>.value("bill_to_name"),
            billingAddress: Nullable<PaymentAddress>.value(PaymentAddress(
                city: Nullable<String>.value("Austin"),
                country: Nullable<String>.value("US"),
                line1: Nullable<String>.value("1114 Bouldin Ave"),
                line2: Nullable<String>.value("Unit B"),
                name: Nullable<String>.value("Dana Whitfield"),
                postalCode: Nullable<String>.value("78704"),
                state: Nullable<String>.value("TX")
            )),
            buyerFeeAmount: Money(
                amount: "-1234.56",
                currency: "usd",
                decimals: 2,
                displayDecimals: 2
            ),
            buyerFeePercentage: 0,
            chargeAtSubscriptionStart: false,
            checkoutLink: Nullable<String>.value("pay_xxxxxxxxxxxxxx.xxxxxxxxxxxxxxxx"),
            createdAt: "2026-01-01T12:00:00.000Z",
            customerName: Nullable<String>.value("Dana"),
            deletable: false,
            discountAmount: Money(
                amount: "-1234.56",
                currency: "usd",
                decimals: 2,
                displayDecimals: 2
            ),
            dueAt: Nullable<String>.value("due_at"),
            emailAddress: Nullable<String>.value("marcus@shinetime.example"),
            id: "pay_xxxxxxxxxxxxxx",
            invoicePrefix: Nullable<String>.value("invoice_prefix"),
            issuedAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            lineItems: [
                InvoiceLineItem(
                    description: Nullable<String>.value("Deposit toward invoice #xxxxxxxx: $225.00 of $750.00, $525.00 left after this"),
                    discountAmount: Nullable<Money>.value(Money(
                        amount: "-1234.56",
                        currency: "usd",
                        decimals: 2,
                        displayDecimals: 2
                    )),
                    id: Nullable<String>.value("li_xxxxxxxxxxxxxx"),
                    initialPrice: Nullable<Money>.value(Money(
                        amount: "-1234.56",
                        currency: "usd",
                        decimals: 2,
                        displayDecimals: 2
                    )),
                    itemDiscountAmount: Money(
                        amount: "-1234.56",
                        currency: "usd",
                        decimals: 2,
                        displayDecimals: 2
                    ),
                    label: Nullable<String>.value("Deposit (30%)"),
                    productId: Nullable<String>.value("prod_xxxxxxxxxxxxxx"),
                    quantity: 1,
                    subtotal: Nullable<Money>.value(Money(
                        amount: "-1234.56",
                        currency: "usd",
                        decimals: 2,
                        displayDecimals: 2
                    )),
                    taxAmount: Nullable<Money>.value(Money(
                        amount: "-1234.56",
                        currency: "usd",
                        decimals: 2,
                        displayDecimals: 2
                    )),
                    trialPeriodDays: Nullable<Int>.value(1),
                    unitAmount: Nullable<Money>.value(Money(
                        amount: "-1234.56",
                        currency: "usd",
                        decimals: 2,
                        displayDecimals: 2
                    )),
                    variantId: Nullable<String>.value("plan_xxxxxxxxxxxxxx")
                )
            ],
            mailingAddressId: Nullable<String>.value("mailing_address_id"),
            memberId: Nullable<String>.value("mber_xxxxxxxxxxxxxx"),
            membershipId: Nullable<String>.value("mem_xxxxxxxxxxxxxx"),
            memo: Nullable<String>.value("memo"),
            metadata: [
                "key": "value"
            ],
            number: "#xxxxxxxx",
            object: InvoiceObject.invoice,
            overdue: false,
            paidAt: Nullable<String>.value("paid_at"),
            paymentMethodConfiguration: Nullable<CheckoutSessionPaymentMethodConfiguration>.value(CheckoutSessionPaymentMethodConfiguration(
                disabled: [
                    "card"
                ],
                enabled: [
                    "card"
                ],
                includePlatformDefaults: true
            )),
            paymentMethodId: Nullable<String>.value("payt_xxxxxxxxxxxxxx"),
            pdfDownloadUrl: Nullable<String>.value("https://whop.com/api/invoice_pdf/"),
            quote: Nullable<InvoiceQuote>.value(InvoiceQuote(
                acceptedAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
                amountPaid: Money(
                    amount: "-1234.56",
                    currency: "usd",
                    decimals: 2,
                    displayDecimals: 2
                ),
                amountRemaining: Money(
                    amount: "-1234.56",
                    currency: "usd",
                    decimals: 2,
                    displayDecimals: 2
                ),
                depositAmount: Nullable<Money>.value(Money(
                    amount: "-1234.56",
                    currency: "usd",
                    decimals: 2,
                    displayDecimals: 2
                )),
                depositPercentage: Nullable<Double>.value(1.1),
                invoiceIds: [
                    "invoice_ids"
                ],
                paymentUrl: Nullable<String>.value("payment_url"),
                sentAt: "2026-01-01T12:00:00.000Z",
                signatureUrl: Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/xxxxxxxxxxxxxxxxxxxxxxxxxxxx"),
                signerEmail: Nullable<String>.value("signer_email"),
                signerName: Nullable<String>.value("Dana Whitfield")
            )),
            recipientEmails: [
                "marcus@shinetime.example"
            ],
            remindersEnabled: true,
            scheduledChargeAt: Nullable<String>.value("scheduled_charge_at"),
            scheduledCollectionMethod: Nullable<InvoiceScheduledCollectionMethod>.value(InvoiceScheduledCollectionMethod.chargeAutomatically),
            scheduledSendAt: Nullable<String>.value("scheduled_send_at"),
            scheduledSendError: Nullable<InvoiceScheduledSendError>.value(InvoiceScheduledSendError(
                code: "code",
                message: "message"
            )),
            sendsOnDueDate: false,
            status: InvoiceStatus.draft,
            subscriptionStartsAt: Nullable<String>.value("subscription_starts_at"),
            subtotal: Money(
                amount: "-1234.56",
                currency: "usd",
                decimals: 2,
                displayDecimals: 2
            ),
            taxAmount: Nullable<Money>.value(Money(
                amount: "-1234.56",
                currency: "usd",
                decimals: 2,
                displayDecimals: 2
            )),
            timeZone: "UTC",
            total: Money(
                amount: "-1234.56",
                currency: "usd",
                decimals: 2,
                displayDecimals: 2
            ),
            totalsStatus: InvoiceTotalsStatus.estimated,
            updatedAt: "2026-01-01T12:00:00.000Z"
        )
        let response = try await client.invoices.charge(
            id: "id",
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func charge2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "account": {
                    "id": "id",
                    "title": "title"
                  },
                  "account_id": "account_id",
                  "amount_due": {
                    "amount": "amount",
                    "currency": "currency",
                    "decimals": 1,
                    "display_decimals": 1
                  },
                  "bill_to_name": "bill_to_name",
                  "billing_address": {
                    "city": "city",
                    "country": "country",
                    "line1": "line1",
                    "line2": "line2",
                    "name": "name",
                    "postal_code": "postal_code",
                    "state": "state"
                  },
                  "buyer_fee_amount": {
                    "amount": "amount",
                    "currency": "currency",
                    "decimals": 1,
                    "display_decimals": 1
                  },
                  "buyer_fee_percentage": 1.1,
                  "charge_at_subscription_start": true,
                  "checkout_link": "checkout_link",
                  "created_at": "created_at",
                  "customer_name": "customer_name",
                  "deletable": true,
                  "discount_amount": {
                    "amount": "amount",
                    "currency": "currency",
                    "decimals": 1,
                    "display_decimals": 1
                  },
                  "due_at": "due_at",
                  "email_address": "email_address",
                  "id": "id",
                  "invoice_prefix": "invoice_prefix",
                  "issued_at": "issued_at",
                  "line_items": [
                    {
                      "description": "description",
                      "discount_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "id": "id",
                      "initial_price": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "item_discount_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "label": "label",
                      "product_id": "product_id",
                      "quantity": 1.1,
                      "subtotal": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "tax_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "trial_period_days": 1,
                      "unit_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "variant_id": "variant_id"
                    },
                    {
                      "description": "description",
                      "discount_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "id": "id",
                      "initial_price": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "item_discount_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "label": "label",
                      "product_id": "product_id",
                      "quantity": 1.1,
                      "subtotal": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "tax_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "trial_period_days": 1,
                      "unit_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "variant_id": "variant_id"
                    }
                  ],
                  "mailing_address_id": "mailing_address_id",
                  "member_id": "member_id",
                  "membership_id": "membership_id",
                  "memo": "memo",
                  "metadata": {
                    "metadata": "metadata"
                  },
                  "number": "number",
                  "object": "invoice",
                  "overdue": true,
                  "paid_at": "paid_at",
                  "payment_method_configuration": {
                    "disabled": [
                      "disabled",
                      "disabled"
                    ],
                    "enabled": [
                      "enabled",
                      "enabled"
                    ],
                    "include_platform_defaults": true
                  },
                  "payment_method_id": "payment_method_id",
                  "pdf_download_url": "pdf_download_url",
                  "quote": {
                    "accepted_at": "accepted_at",
                    "amount_paid": {
                      "amount": "amount",
                      "currency": "currency",
                      "decimals": 1,
                      "display_decimals": 1
                    },
                    "amount_remaining": {
                      "amount": "amount",
                      "currency": "currency",
                      "decimals": 1,
                      "display_decimals": 1
                    },
                    "deposit_amount": {
                      "amount": "amount",
                      "currency": "currency",
                      "decimals": 1,
                      "display_decimals": 1
                    },
                    "deposit_percentage": 1.1,
                    "invoice_ids": [
                      "invoice_ids",
                      "invoice_ids"
                    ],
                    "payment_url": "payment_url",
                    "sent_at": "sent_at",
                    "signature_url": "signature_url",
                    "signer_email": "signer_email",
                    "signer_name": "signer_name"
                  },
                  "recipient_emails": [
                    "recipient_emails",
                    "recipient_emails"
                  ],
                  "reminders_enabled": true,
                  "scheduled_charge_at": "scheduled_charge_at",
                  "scheduled_collection_method": "charge_automatically",
                  "scheduled_send_at": "scheduled_send_at",
                  "scheduled_send_error": {
                    "code": "code",
                    "message": "message"
                  },
                  "sends_on_due_date": true,
                  "status": "draft",
                  "subscription_starts_at": "subscription_starts_at",
                  "subtotal": {
                    "amount": "amount",
                    "currency": "currency",
                    "decimals": 1,
                    "display_decimals": 1
                  },
                  "tax_amount": {
                    "amount": "amount",
                    "currency": "currency",
                    "decimals": 1,
                    "display_decimals": 1
                  },
                  "time_zone": "time_zone",
                  "total": {
                    "amount": "amount",
                    "currency": "currency",
                    "decimals": 1,
                    "display_decimals": 1
                  },
                  "totals_status": "estimated",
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
        let expectedResponse = Invoice(
            account: AccountSummary(
                id: "id",
                title: "title"
            ),
            accountId: "account_id",
            amountDue: Money(
                amount: "amount",
                currency: "currency",
                decimals: 1,
                displayDecimals: 1
            ),
            billToName: Nullable<String>.value("bill_to_name"),
            billingAddress: Nullable<PaymentAddress>.value(PaymentAddress(
                city: Nullable<String>.value("city"),
                country: Nullable<String>.value("country"),
                line1: Nullable<String>.value("line1"),
                line2: Nullable<String>.value("line2"),
                name: Nullable<String>.value("name"),
                postalCode: Nullable<String>.value("postal_code"),
                state: Nullable<String>.value("state")
            )),
            buyerFeeAmount: Money(
                amount: "amount",
                currency: "currency",
                decimals: 1,
                displayDecimals: 1
            ),
            buyerFeePercentage: 1.1,
            chargeAtSubscriptionStart: true,
            checkoutLink: Nullable<String>.value("checkout_link"),
            createdAt: "created_at",
            customerName: Nullable<String>.value("customer_name"),
            deletable: true,
            discountAmount: Money(
                amount: "amount",
                currency: "currency",
                decimals: 1,
                displayDecimals: 1
            ),
            dueAt: Nullable<String>.value("due_at"),
            emailAddress: Nullable<String>.value("email_address"),
            id: "id",
            invoicePrefix: Nullable<String>.value("invoice_prefix"),
            issuedAt: Nullable<String>.value("issued_at"),
            lineItems: [
                InvoiceLineItem(
                    description: Nullable<String>.value("description"),
                    discountAmount: Nullable<Money>.value(Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    )),
                    id: Nullable<String>.value("id"),
                    initialPrice: Nullable<Money>.value(Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    )),
                    itemDiscountAmount: Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    ),
                    label: Nullable<String>.value("label"),
                    productId: Nullable<String>.value("product_id"),
                    quantity: 1.1,
                    subtotal: Nullable<Money>.value(Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    )),
                    taxAmount: Nullable<Money>.value(Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    )),
                    trialPeriodDays: Nullable<Int>.value(1),
                    unitAmount: Nullable<Money>.value(Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    )),
                    variantId: Nullable<String>.value("variant_id")
                ),
                InvoiceLineItem(
                    description: Nullable<String>.value("description"),
                    discountAmount: Nullable<Money>.value(Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    )),
                    id: Nullable<String>.value("id"),
                    initialPrice: Nullable<Money>.value(Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    )),
                    itemDiscountAmount: Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    ),
                    label: Nullable<String>.value("label"),
                    productId: Nullable<String>.value("product_id"),
                    quantity: 1.1,
                    subtotal: Nullable<Money>.value(Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    )),
                    taxAmount: Nullable<Money>.value(Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    )),
                    trialPeriodDays: Nullable<Int>.value(1),
                    unitAmount: Nullable<Money>.value(Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    )),
                    variantId: Nullable<String>.value("variant_id")
                )
            ],
            mailingAddressId: Nullable<String>.value("mailing_address_id"),
            memberId: Nullable<String>.value("member_id"),
            membershipId: Nullable<String>.value("membership_id"),
            memo: Nullable<String>.value("memo"),
            metadata: [
                "metadata": "metadata"
            ],
            number: "number",
            object: InvoiceObject.invoice,
            overdue: true,
            paidAt: Nullable<String>.value("paid_at"),
            paymentMethodConfiguration: Nullable<CheckoutSessionPaymentMethodConfiguration>.value(CheckoutSessionPaymentMethodConfiguration(
                disabled: [
                    "disabled",
                    "disabled"
                ],
                enabled: [
                    "enabled",
                    "enabled"
                ],
                includePlatformDefaults: true
            )),
            paymentMethodId: Nullable<String>.value("payment_method_id"),
            pdfDownloadUrl: Nullable<String>.value("pdf_download_url"),
            quote: Nullable<InvoiceQuote>.value(InvoiceQuote(
                acceptedAt: Nullable<String>.value("accepted_at"),
                amountPaid: Money(
                    amount: "amount",
                    currency: "currency",
                    decimals: 1,
                    displayDecimals: 1
                ),
                amountRemaining: Money(
                    amount: "amount",
                    currency: "currency",
                    decimals: 1,
                    displayDecimals: 1
                ),
                depositAmount: Nullable<Money>.value(Money(
                    amount: "amount",
                    currency: "currency",
                    decimals: 1,
                    displayDecimals: 1
                )),
                depositPercentage: Nullable<Double>.value(1.1),
                invoiceIds: [
                    "invoice_ids",
                    "invoice_ids"
                ],
                paymentUrl: Nullable<String>.value("payment_url"),
                sentAt: "sent_at",
                signatureUrl: Nullable<String>.value("signature_url"),
                signerEmail: Nullable<String>.value("signer_email"),
                signerName: Nullable<String>.value("signer_name")
            )),
            recipientEmails: [
                "recipient_emails",
                "recipient_emails"
            ],
            remindersEnabled: true,
            scheduledChargeAt: Nullable<String>.value("scheduled_charge_at"),
            scheduledCollectionMethod: Nullable<InvoiceScheduledCollectionMethod>.value(InvoiceScheduledCollectionMethod.chargeAutomatically),
            scheduledSendAt: Nullable<String>.value("scheduled_send_at"),
            scheduledSendError: Nullable<InvoiceScheduledSendError>.value(InvoiceScheduledSendError(
                code: "code",
                message: "message"
            )),
            sendsOnDueDate: true,
            status: InvoiceStatus.draft,
            subscriptionStartsAt: Nullable<String>.value("subscription_starts_at"),
            subtotal: Money(
                amount: "amount",
                currency: "currency",
                decimals: 1,
                displayDecimals: 1
            ),
            taxAmount: Nullable<Money>.value(Money(
                amount: "amount",
                currency: "currency",
                decimals: 1,
                displayDecimals: 1
            )),
            timeZone: "time_zone",
            total: Money(
                amount: "amount",
                currency: "currency",
                decimals: 1,
                displayDecimals: 1
            ),
            totalsStatus: InvoiceTotalsStatus.estimated,
            updatedAt: "updated_at"
        )
        let response = try await client.invoices.charge(
            id: "id",
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func generatePdf1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "expires_at": "2026-01-01T12:00:00.000Z",
                  "url": "https://content.whop.com/exports/2026-01-01/pdfs/receipt_pay_xxxxxxxxxxxxxx.pdf"
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = InvoicePdf(
            expiresAt: "2026-01-01T12:00:00.000Z",
            url: "https://content.whop.com/exports/2026-01-01/pdfs/receipt_pay_xxxxxxxxxxxxxx.pdf"
        )
        let response = try await client.invoices.generatePdf(
            id: "id",
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func generatePdf2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "expires_at": "expires_at",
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
        let expectedResponse = InvoicePdf(
            expiresAt: "expires_at",
            url: "url"
        )
        let response = try await client.invoices.generatePdf(
            id: "id",
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func issue1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "account": {
                    "id": "biz_xxxxxxxxxxxxxx",
                    "title": "Shine Time Auto Detailing"
                  },
                  "account_id": "biz_xxxxxxxxxxxxxx",
                  "amount_due": {
                    "amount": "-1234.56",
                    "currency": "usd",
                    "decimals": 2,
                    "display_decimals": 2
                  },
                  "bill_to_name": "bill_to_name",
                  "billing_address": {
                    "city": "Austin",
                    "country": "US",
                    "line1": "1114 Bouldin Ave",
                    "line2": "Unit B",
                    "name": "Dana Whitfield",
                    "postal_code": "78704",
                    "state": "TX"
                  },
                  "buyer_fee_amount": {
                    "amount": "-1234.56",
                    "currency": "usd",
                    "decimals": 2,
                    "display_decimals": 2
                  },
                  "buyer_fee_percentage": 0,
                  "charge_at_subscription_start": false,
                  "checkout_link": "pay_xxxxxxxxxxxxxx.xxxxxxxxxxxxxxxx",
                  "created_at": "2026-01-01T12:00:00.000Z",
                  "customer_name": "Dana",
                  "deletable": false,
                  "discount_amount": {
                    "amount": "-1234.56",
                    "currency": "usd",
                    "decimals": 2,
                    "display_decimals": 2
                  },
                  "due_at": "due_at",
                  "email_address": "marcus@shinetime.example",
                  "id": "pay_xxxxxxxxxxxxxx",
                  "invoice_prefix": "invoice_prefix",
                  "issued_at": "2026-01-01T12:00:00.000Z",
                  "line_items": [
                    {
                      "description": "Deposit toward invoice #xxxxxxxx: $225.00 of $750.00, $525.00 left after this",
                      "discount_amount": {
                        "amount": "-1234.56",
                        "currency": "usd",
                        "decimals": 2,
                        "display_decimals": 2
                      },
                      "id": "li_xxxxxxxxxxxxxx",
                      "initial_price": {
                        "amount": "-1234.56",
                        "currency": "usd",
                        "decimals": 2,
                        "display_decimals": 2
                      },
                      "item_discount_amount": {
                        "amount": "-1234.56",
                        "currency": "usd",
                        "decimals": 2,
                        "display_decimals": 2
                      },
                      "label": "Deposit (30%)",
                      "product_id": "prod_xxxxxxxxxxxxxx",
                      "quantity": 1,
                      "subtotal": {
                        "amount": "-1234.56",
                        "currency": "usd",
                        "decimals": 2,
                        "display_decimals": 2
                      },
                      "tax_amount": {
                        "amount": "-1234.56",
                        "currency": "usd",
                        "decimals": 2,
                        "display_decimals": 2
                      },
                      "trial_period_days": 1,
                      "unit_amount": {
                        "amount": "-1234.56",
                        "currency": "usd",
                        "decimals": 2,
                        "display_decimals": 2
                      },
                      "variant_id": "plan_xxxxxxxxxxxxxx"
                    }
                  ],
                  "mailing_address_id": "mailing_address_id",
                  "member_id": "mber_xxxxxxxxxxxxxx",
                  "membership_id": "mem_xxxxxxxxxxxxxx",
                  "memo": "memo",
                  "metadata": {
                    "key": "value"
                  },
                  "number": "#xxxxxxxx",
                  "object": "invoice",
                  "overdue": false,
                  "paid_at": "paid_at",
                  "payment_method_configuration": {
                    "disabled": [
                      "card"
                    ],
                    "enabled": [
                      "card"
                    ],
                    "include_platform_defaults": true
                  },
                  "payment_method_id": "payt_xxxxxxxxxxxxxx",
                  "pdf_download_url": "https://whop.com/api/invoice_pdf/",
                  "quote": {
                    "accepted_at": "2026-01-01T12:00:00.000Z",
                    "amount_paid": {
                      "amount": "-1234.56",
                      "currency": "usd",
                      "decimals": 2,
                      "display_decimals": 2
                    },
                    "amount_remaining": {
                      "amount": "-1234.56",
                      "currency": "usd",
                      "decimals": 2,
                      "display_decimals": 2
                    },
                    "deposit_amount": {
                      "amount": "-1234.56",
                      "currency": "usd",
                      "decimals": 2,
                      "display_decimals": 2
                    },
                    "deposit_percentage": 1.1,
                    "invoice_ids": [
                      "invoice_ids"
                    ],
                    "payment_url": "payment_url",
                    "sent_at": "2026-01-01T12:00:00.000Z",
                    "signature_url": "https://whop-assets-example.s3.amazonaws.com/xxxxxxxxxxxxxxxxxxxxxxxxxxxx",
                    "signer_email": "signer_email",
                    "signer_name": "Dana Whitfield"
                  },
                  "recipient_emails": [
                    "marcus@shinetime.example"
                  ],
                  "reminders_enabled": true,
                  "scheduled_charge_at": "scheduled_charge_at",
                  "scheduled_collection_method": "charge_automatically",
                  "scheduled_send_at": "scheduled_send_at",
                  "scheduled_send_error": {
                    "code": "code",
                    "message": "message"
                  },
                  "sends_on_due_date": false,
                  "status": "draft",
                  "subscription_starts_at": "subscription_starts_at",
                  "subtotal": {
                    "amount": "-1234.56",
                    "currency": "usd",
                    "decimals": 2,
                    "display_decimals": 2
                  },
                  "tax_amount": {
                    "amount": "-1234.56",
                    "currency": "usd",
                    "decimals": 2,
                    "display_decimals": 2
                  },
                  "time_zone": "UTC",
                  "total": {
                    "amount": "-1234.56",
                    "currency": "usd",
                    "decimals": 2,
                    "display_decimals": 2
                  },
                  "totals_status": "estimated",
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
        let expectedResponse = Invoice(
            account: AccountSummary(
                id: "biz_xxxxxxxxxxxxxx",
                title: "Shine Time Auto Detailing"
            ),
            accountId: "biz_xxxxxxxxxxxxxx",
            amountDue: Money(
                amount: "-1234.56",
                currency: "usd",
                decimals: 2,
                displayDecimals: 2
            ),
            billToName: Nullable<String>.value("bill_to_name"),
            billingAddress: Nullable<PaymentAddress>.value(PaymentAddress(
                city: Nullable<String>.value("Austin"),
                country: Nullable<String>.value("US"),
                line1: Nullable<String>.value("1114 Bouldin Ave"),
                line2: Nullable<String>.value("Unit B"),
                name: Nullable<String>.value("Dana Whitfield"),
                postalCode: Nullable<String>.value("78704"),
                state: Nullable<String>.value("TX")
            )),
            buyerFeeAmount: Money(
                amount: "-1234.56",
                currency: "usd",
                decimals: 2,
                displayDecimals: 2
            ),
            buyerFeePercentage: 0,
            chargeAtSubscriptionStart: false,
            checkoutLink: Nullable<String>.value("pay_xxxxxxxxxxxxxx.xxxxxxxxxxxxxxxx"),
            createdAt: "2026-01-01T12:00:00.000Z",
            customerName: Nullable<String>.value("Dana"),
            deletable: false,
            discountAmount: Money(
                amount: "-1234.56",
                currency: "usd",
                decimals: 2,
                displayDecimals: 2
            ),
            dueAt: Nullable<String>.value("due_at"),
            emailAddress: Nullable<String>.value("marcus@shinetime.example"),
            id: "pay_xxxxxxxxxxxxxx",
            invoicePrefix: Nullable<String>.value("invoice_prefix"),
            issuedAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            lineItems: [
                InvoiceLineItem(
                    description: Nullable<String>.value("Deposit toward invoice #xxxxxxxx: $225.00 of $750.00, $525.00 left after this"),
                    discountAmount: Nullable<Money>.value(Money(
                        amount: "-1234.56",
                        currency: "usd",
                        decimals: 2,
                        displayDecimals: 2
                    )),
                    id: Nullable<String>.value("li_xxxxxxxxxxxxxx"),
                    initialPrice: Nullable<Money>.value(Money(
                        amount: "-1234.56",
                        currency: "usd",
                        decimals: 2,
                        displayDecimals: 2
                    )),
                    itemDiscountAmount: Money(
                        amount: "-1234.56",
                        currency: "usd",
                        decimals: 2,
                        displayDecimals: 2
                    ),
                    label: Nullable<String>.value("Deposit (30%)"),
                    productId: Nullable<String>.value("prod_xxxxxxxxxxxxxx"),
                    quantity: 1,
                    subtotal: Nullable<Money>.value(Money(
                        amount: "-1234.56",
                        currency: "usd",
                        decimals: 2,
                        displayDecimals: 2
                    )),
                    taxAmount: Nullable<Money>.value(Money(
                        amount: "-1234.56",
                        currency: "usd",
                        decimals: 2,
                        displayDecimals: 2
                    )),
                    trialPeriodDays: Nullable<Int>.value(1),
                    unitAmount: Nullable<Money>.value(Money(
                        amount: "-1234.56",
                        currency: "usd",
                        decimals: 2,
                        displayDecimals: 2
                    )),
                    variantId: Nullable<String>.value("plan_xxxxxxxxxxxxxx")
                )
            ],
            mailingAddressId: Nullable<String>.value("mailing_address_id"),
            memberId: Nullable<String>.value("mber_xxxxxxxxxxxxxx"),
            membershipId: Nullable<String>.value("mem_xxxxxxxxxxxxxx"),
            memo: Nullable<String>.value("memo"),
            metadata: [
                "key": "value"
            ],
            number: "#xxxxxxxx",
            object: InvoiceObject.invoice,
            overdue: false,
            paidAt: Nullable<String>.value("paid_at"),
            paymentMethodConfiguration: Nullable<CheckoutSessionPaymentMethodConfiguration>.value(CheckoutSessionPaymentMethodConfiguration(
                disabled: [
                    "card"
                ],
                enabled: [
                    "card"
                ],
                includePlatformDefaults: true
            )),
            paymentMethodId: Nullable<String>.value("payt_xxxxxxxxxxxxxx"),
            pdfDownloadUrl: Nullable<String>.value("https://whop.com/api/invoice_pdf/"),
            quote: Nullable<InvoiceQuote>.value(InvoiceQuote(
                acceptedAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
                amountPaid: Money(
                    amount: "-1234.56",
                    currency: "usd",
                    decimals: 2,
                    displayDecimals: 2
                ),
                amountRemaining: Money(
                    amount: "-1234.56",
                    currency: "usd",
                    decimals: 2,
                    displayDecimals: 2
                ),
                depositAmount: Nullable<Money>.value(Money(
                    amount: "-1234.56",
                    currency: "usd",
                    decimals: 2,
                    displayDecimals: 2
                )),
                depositPercentage: Nullable<Double>.value(1.1),
                invoiceIds: [
                    "invoice_ids"
                ],
                paymentUrl: Nullable<String>.value("payment_url"),
                sentAt: "2026-01-01T12:00:00.000Z",
                signatureUrl: Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/xxxxxxxxxxxxxxxxxxxxxxxxxxxx"),
                signerEmail: Nullable<String>.value("signer_email"),
                signerName: Nullable<String>.value("Dana Whitfield")
            )),
            recipientEmails: [
                "marcus@shinetime.example"
            ],
            remindersEnabled: true,
            scheduledChargeAt: Nullable<String>.value("scheduled_charge_at"),
            scheduledCollectionMethod: Nullable<InvoiceScheduledCollectionMethod>.value(InvoiceScheduledCollectionMethod.chargeAutomatically),
            scheduledSendAt: Nullable<String>.value("scheduled_send_at"),
            scheduledSendError: Nullable<InvoiceScheduledSendError>.value(InvoiceScheduledSendError(
                code: "code",
                message: "message"
            )),
            sendsOnDueDate: false,
            status: InvoiceStatus.draft,
            subscriptionStartsAt: Nullable<String>.value("subscription_starts_at"),
            subtotal: Money(
                amount: "-1234.56",
                currency: "usd",
                decimals: 2,
                displayDecimals: 2
            ),
            taxAmount: Nullable<Money>.value(Money(
                amount: "-1234.56",
                currency: "usd",
                decimals: 2,
                displayDecimals: 2
            )),
            timeZone: "UTC",
            total: Money(
                amount: "-1234.56",
                currency: "usd",
                decimals: 2,
                displayDecimals: 2
            ),
            totalsStatus: InvoiceTotalsStatus.estimated,
            updatedAt: "2026-01-01T12:00:00.000Z"
        )
        let response = try await client.invoices.issue(
            id: "id",
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func issue2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "account": {
                    "id": "id",
                    "title": "title"
                  },
                  "account_id": "account_id",
                  "amount_due": {
                    "amount": "amount",
                    "currency": "currency",
                    "decimals": 1,
                    "display_decimals": 1
                  },
                  "bill_to_name": "bill_to_name",
                  "billing_address": {
                    "city": "city",
                    "country": "country",
                    "line1": "line1",
                    "line2": "line2",
                    "name": "name",
                    "postal_code": "postal_code",
                    "state": "state"
                  },
                  "buyer_fee_amount": {
                    "amount": "amount",
                    "currency": "currency",
                    "decimals": 1,
                    "display_decimals": 1
                  },
                  "buyer_fee_percentage": 1.1,
                  "charge_at_subscription_start": true,
                  "checkout_link": "checkout_link",
                  "created_at": "created_at",
                  "customer_name": "customer_name",
                  "deletable": true,
                  "discount_amount": {
                    "amount": "amount",
                    "currency": "currency",
                    "decimals": 1,
                    "display_decimals": 1
                  },
                  "due_at": "due_at",
                  "email_address": "email_address",
                  "id": "id",
                  "invoice_prefix": "invoice_prefix",
                  "issued_at": "issued_at",
                  "line_items": [
                    {
                      "description": "description",
                      "discount_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "id": "id",
                      "initial_price": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "item_discount_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "label": "label",
                      "product_id": "product_id",
                      "quantity": 1.1,
                      "subtotal": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "tax_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "trial_period_days": 1,
                      "unit_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "variant_id": "variant_id"
                    },
                    {
                      "description": "description",
                      "discount_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "id": "id",
                      "initial_price": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "item_discount_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "label": "label",
                      "product_id": "product_id",
                      "quantity": 1.1,
                      "subtotal": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "tax_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "trial_period_days": 1,
                      "unit_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "variant_id": "variant_id"
                    }
                  ],
                  "mailing_address_id": "mailing_address_id",
                  "member_id": "member_id",
                  "membership_id": "membership_id",
                  "memo": "memo",
                  "metadata": {
                    "metadata": "metadata"
                  },
                  "number": "number",
                  "object": "invoice",
                  "overdue": true,
                  "paid_at": "paid_at",
                  "payment_method_configuration": {
                    "disabled": [
                      "disabled",
                      "disabled"
                    ],
                    "enabled": [
                      "enabled",
                      "enabled"
                    ],
                    "include_platform_defaults": true
                  },
                  "payment_method_id": "payment_method_id",
                  "pdf_download_url": "pdf_download_url",
                  "quote": {
                    "accepted_at": "accepted_at",
                    "amount_paid": {
                      "amount": "amount",
                      "currency": "currency",
                      "decimals": 1,
                      "display_decimals": 1
                    },
                    "amount_remaining": {
                      "amount": "amount",
                      "currency": "currency",
                      "decimals": 1,
                      "display_decimals": 1
                    },
                    "deposit_amount": {
                      "amount": "amount",
                      "currency": "currency",
                      "decimals": 1,
                      "display_decimals": 1
                    },
                    "deposit_percentage": 1.1,
                    "invoice_ids": [
                      "invoice_ids",
                      "invoice_ids"
                    ],
                    "payment_url": "payment_url",
                    "sent_at": "sent_at",
                    "signature_url": "signature_url",
                    "signer_email": "signer_email",
                    "signer_name": "signer_name"
                  },
                  "recipient_emails": [
                    "recipient_emails",
                    "recipient_emails"
                  ],
                  "reminders_enabled": true,
                  "scheduled_charge_at": "scheduled_charge_at",
                  "scheduled_collection_method": "charge_automatically",
                  "scheduled_send_at": "scheduled_send_at",
                  "scheduled_send_error": {
                    "code": "code",
                    "message": "message"
                  },
                  "sends_on_due_date": true,
                  "status": "draft",
                  "subscription_starts_at": "subscription_starts_at",
                  "subtotal": {
                    "amount": "amount",
                    "currency": "currency",
                    "decimals": 1,
                    "display_decimals": 1
                  },
                  "tax_amount": {
                    "amount": "amount",
                    "currency": "currency",
                    "decimals": 1,
                    "display_decimals": 1
                  },
                  "time_zone": "time_zone",
                  "total": {
                    "amount": "amount",
                    "currency": "currency",
                    "decimals": 1,
                    "display_decimals": 1
                  },
                  "totals_status": "estimated",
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
        let expectedResponse = Invoice(
            account: AccountSummary(
                id: "id",
                title: "title"
            ),
            accountId: "account_id",
            amountDue: Money(
                amount: "amount",
                currency: "currency",
                decimals: 1,
                displayDecimals: 1
            ),
            billToName: Nullable<String>.value("bill_to_name"),
            billingAddress: Nullable<PaymentAddress>.value(PaymentAddress(
                city: Nullable<String>.value("city"),
                country: Nullable<String>.value("country"),
                line1: Nullable<String>.value("line1"),
                line2: Nullable<String>.value("line2"),
                name: Nullable<String>.value("name"),
                postalCode: Nullable<String>.value("postal_code"),
                state: Nullable<String>.value("state")
            )),
            buyerFeeAmount: Money(
                amount: "amount",
                currency: "currency",
                decimals: 1,
                displayDecimals: 1
            ),
            buyerFeePercentage: 1.1,
            chargeAtSubscriptionStart: true,
            checkoutLink: Nullable<String>.value("checkout_link"),
            createdAt: "created_at",
            customerName: Nullable<String>.value("customer_name"),
            deletable: true,
            discountAmount: Money(
                amount: "amount",
                currency: "currency",
                decimals: 1,
                displayDecimals: 1
            ),
            dueAt: Nullable<String>.value("due_at"),
            emailAddress: Nullable<String>.value("email_address"),
            id: "id",
            invoicePrefix: Nullable<String>.value("invoice_prefix"),
            issuedAt: Nullable<String>.value("issued_at"),
            lineItems: [
                InvoiceLineItem(
                    description: Nullable<String>.value("description"),
                    discountAmount: Nullable<Money>.value(Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    )),
                    id: Nullable<String>.value("id"),
                    initialPrice: Nullable<Money>.value(Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    )),
                    itemDiscountAmount: Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    ),
                    label: Nullable<String>.value("label"),
                    productId: Nullable<String>.value("product_id"),
                    quantity: 1.1,
                    subtotal: Nullable<Money>.value(Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    )),
                    taxAmount: Nullable<Money>.value(Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    )),
                    trialPeriodDays: Nullable<Int>.value(1),
                    unitAmount: Nullable<Money>.value(Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    )),
                    variantId: Nullable<String>.value("variant_id")
                ),
                InvoiceLineItem(
                    description: Nullable<String>.value("description"),
                    discountAmount: Nullable<Money>.value(Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    )),
                    id: Nullable<String>.value("id"),
                    initialPrice: Nullable<Money>.value(Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    )),
                    itemDiscountAmount: Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    ),
                    label: Nullable<String>.value("label"),
                    productId: Nullable<String>.value("product_id"),
                    quantity: 1.1,
                    subtotal: Nullable<Money>.value(Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    )),
                    taxAmount: Nullable<Money>.value(Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    )),
                    trialPeriodDays: Nullable<Int>.value(1),
                    unitAmount: Nullable<Money>.value(Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    )),
                    variantId: Nullable<String>.value("variant_id")
                )
            ],
            mailingAddressId: Nullable<String>.value("mailing_address_id"),
            memberId: Nullable<String>.value("member_id"),
            membershipId: Nullable<String>.value("membership_id"),
            memo: Nullable<String>.value("memo"),
            metadata: [
                "metadata": "metadata"
            ],
            number: "number",
            object: InvoiceObject.invoice,
            overdue: true,
            paidAt: Nullable<String>.value("paid_at"),
            paymentMethodConfiguration: Nullable<CheckoutSessionPaymentMethodConfiguration>.value(CheckoutSessionPaymentMethodConfiguration(
                disabled: [
                    "disabled",
                    "disabled"
                ],
                enabled: [
                    "enabled",
                    "enabled"
                ],
                includePlatformDefaults: true
            )),
            paymentMethodId: Nullable<String>.value("payment_method_id"),
            pdfDownloadUrl: Nullable<String>.value("pdf_download_url"),
            quote: Nullable<InvoiceQuote>.value(InvoiceQuote(
                acceptedAt: Nullable<String>.value("accepted_at"),
                amountPaid: Money(
                    amount: "amount",
                    currency: "currency",
                    decimals: 1,
                    displayDecimals: 1
                ),
                amountRemaining: Money(
                    amount: "amount",
                    currency: "currency",
                    decimals: 1,
                    displayDecimals: 1
                ),
                depositAmount: Nullable<Money>.value(Money(
                    amount: "amount",
                    currency: "currency",
                    decimals: 1,
                    displayDecimals: 1
                )),
                depositPercentage: Nullable<Double>.value(1.1),
                invoiceIds: [
                    "invoice_ids",
                    "invoice_ids"
                ],
                paymentUrl: Nullable<String>.value("payment_url"),
                sentAt: "sent_at",
                signatureUrl: Nullable<String>.value("signature_url"),
                signerEmail: Nullable<String>.value("signer_email"),
                signerName: Nullable<String>.value("signer_name")
            )),
            recipientEmails: [
                "recipient_emails",
                "recipient_emails"
            ],
            remindersEnabled: true,
            scheduledChargeAt: Nullable<String>.value("scheduled_charge_at"),
            scheduledCollectionMethod: Nullable<InvoiceScheduledCollectionMethod>.value(InvoiceScheduledCollectionMethod.chargeAutomatically),
            scheduledSendAt: Nullable<String>.value("scheduled_send_at"),
            scheduledSendError: Nullable<InvoiceScheduledSendError>.value(InvoiceScheduledSendError(
                code: "code",
                message: "message"
            )),
            sendsOnDueDate: true,
            status: InvoiceStatus.draft,
            subscriptionStartsAt: Nullable<String>.value("subscription_starts_at"),
            subtotal: Money(
                amount: "amount",
                currency: "currency",
                decimals: 1,
                displayDecimals: 1
            ),
            taxAmount: Nullable<Money>.value(Money(
                amount: "amount",
                currency: "currency",
                decimals: 1,
                displayDecimals: 1
            )),
            timeZone: "time_zone",
            total: Money(
                amount: "amount",
                currency: "currency",
                decimals: 1,
                displayDecimals: 1
            ),
            totalsStatus: InvoiceTotalsStatus.estimated,
            updatedAt: "updated_at"
        )
        let response = try await client.invoices.issue(
            id: "id",
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func markUncollectible1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "account": {
                    "id": "biz_xxxxxxxxxxxxxx",
                    "title": "Shine Time Auto Detailing"
                  },
                  "account_id": "biz_xxxxxxxxxxxxxx",
                  "amount_due": {
                    "amount": "-1234.56",
                    "currency": "usd",
                    "decimals": 2,
                    "display_decimals": 2
                  },
                  "bill_to_name": "bill_to_name",
                  "billing_address": {
                    "city": "Austin",
                    "country": "US",
                    "line1": "1114 Bouldin Ave",
                    "line2": "Unit B",
                    "name": "Dana Whitfield",
                    "postal_code": "78704",
                    "state": "TX"
                  },
                  "buyer_fee_amount": {
                    "amount": "-1234.56",
                    "currency": "usd",
                    "decimals": 2,
                    "display_decimals": 2
                  },
                  "buyer_fee_percentage": 0,
                  "charge_at_subscription_start": false,
                  "checkout_link": "pay_xxxxxxxxxxxxxx.xxxxxxxxxxxxxxxx",
                  "created_at": "2026-01-01T12:00:00.000Z",
                  "customer_name": "Dana",
                  "deletable": false,
                  "discount_amount": {
                    "amount": "-1234.56",
                    "currency": "usd",
                    "decimals": 2,
                    "display_decimals": 2
                  },
                  "due_at": "due_at",
                  "email_address": "marcus@shinetime.example",
                  "id": "pay_xxxxxxxxxxxxxx",
                  "invoice_prefix": "invoice_prefix",
                  "issued_at": "2026-01-01T12:00:00.000Z",
                  "line_items": [
                    {
                      "description": "Deposit toward invoice #xxxxxxxx: $225.00 of $750.00, $525.00 left after this",
                      "discount_amount": {
                        "amount": "-1234.56",
                        "currency": "usd",
                        "decimals": 2,
                        "display_decimals": 2
                      },
                      "id": "li_xxxxxxxxxxxxxx",
                      "initial_price": {
                        "amount": "-1234.56",
                        "currency": "usd",
                        "decimals": 2,
                        "display_decimals": 2
                      },
                      "item_discount_amount": {
                        "amount": "-1234.56",
                        "currency": "usd",
                        "decimals": 2,
                        "display_decimals": 2
                      },
                      "label": "Deposit (30%)",
                      "product_id": "prod_xxxxxxxxxxxxxx",
                      "quantity": 1,
                      "subtotal": {
                        "amount": "-1234.56",
                        "currency": "usd",
                        "decimals": 2,
                        "display_decimals": 2
                      },
                      "tax_amount": {
                        "amount": "-1234.56",
                        "currency": "usd",
                        "decimals": 2,
                        "display_decimals": 2
                      },
                      "trial_period_days": 1,
                      "unit_amount": {
                        "amount": "-1234.56",
                        "currency": "usd",
                        "decimals": 2,
                        "display_decimals": 2
                      },
                      "variant_id": "plan_xxxxxxxxxxxxxx"
                    }
                  ],
                  "mailing_address_id": "mailing_address_id",
                  "member_id": "mber_xxxxxxxxxxxxxx",
                  "membership_id": "mem_xxxxxxxxxxxxxx",
                  "memo": "memo",
                  "metadata": {
                    "key": "value"
                  },
                  "number": "#xxxxxxxx",
                  "object": "invoice",
                  "overdue": false,
                  "paid_at": "paid_at",
                  "payment_method_configuration": {
                    "disabled": [
                      "card"
                    ],
                    "enabled": [
                      "card"
                    ],
                    "include_platform_defaults": true
                  },
                  "payment_method_id": "payt_xxxxxxxxxxxxxx",
                  "pdf_download_url": "https://whop.com/api/invoice_pdf/",
                  "quote": {
                    "accepted_at": "2026-01-01T12:00:00.000Z",
                    "amount_paid": {
                      "amount": "-1234.56",
                      "currency": "usd",
                      "decimals": 2,
                      "display_decimals": 2
                    },
                    "amount_remaining": {
                      "amount": "-1234.56",
                      "currency": "usd",
                      "decimals": 2,
                      "display_decimals": 2
                    },
                    "deposit_amount": {
                      "amount": "-1234.56",
                      "currency": "usd",
                      "decimals": 2,
                      "display_decimals": 2
                    },
                    "deposit_percentage": 1.1,
                    "invoice_ids": [
                      "invoice_ids"
                    ],
                    "payment_url": "payment_url",
                    "sent_at": "2026-01-01T12:00:00.000Z",
                    "signature_url": "https://whop-assets-example.s3.amazonaws.com/xxxxxxxxxxxxxxxxxxxxxxxxxxxx",
                    "signer_email": "signer_email",
                    "signer_name": "Dana Whitfield"
                  },
                  "recipient_emails": [
                    "marcus@shinetime.example"
                  ],
                  "reminders_enabled": true,
                  "scheduled_charge_at": "scheduled_charge_at",
                  "scheduled_collection_method": "charge_automatically",
                  "scheduled_send_at": "scheduled_send_at",
                  "scheduled_send_error": {
                    "code": "code",
                    "message": "message"
                  },
                  "sends_on_due_date": false,
                  "status": "draft",
                  "subscription_starts_at": "subscription_starts_at",
                  "subtotal": {
                    "amount": "-1234.56",
                    "currency": "usd",
                    "decimals": 2,
                    "display_decimals": 2
                  },
                  "tax_amount": {
                    "amount": "-1234.56",
                    "currency": "usd",
                    "decimals": 2,
                    "display_decimals": 2
                  },
                  "time_zone": "UTC",
                  "total": {
                    "amount": "-1234.56",
                    "currency": "usd",
                    "decimals": 2,
                    "display_decimals": 2
                  },
                  "totals_status": "estimated",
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
        let expectedResponse = Invoice(
            account: AccountSummary(
                id: "biz_xxxxxxxxxxxxxx",
                title: "Shine Time Auto Detailing"
            ),
            accountId: "biz_xxxxxxxxxxxxxx",
            amountDue: Money(
                amount: "-1234.56",
                currency: "usd",
                decimals: 2,
                displayDecimals: 2
            ),
            billToName: Nullable<String>.value("bill_to_name"),
            billingAddress: Nullable<PaymentAddress>.value(PaymentAddress(
                city: Nullable<String>.value("Austin"),
                country: Nullable<String>.value("US"),
                line1: Nullable<String>.value("1114 Bouldin Ave"),
                line2: Nullable<String>.value("Unit B"),
                name: Nullable<String>.value("Dana Whitfield"),
                postalCode: Nullable<String>.value("78704"),
                state: Nullable<String>.value("TX")
            )),
            buyerFeeAmount: Money(
                amount: "-1234.56",
                currency: "usd",
                decimals: 2,
                displayDecimals: 2
            ),
            buyerFeePercentage: 0,
            chargeAtSubscriptionStart: false,
            checkoutLink: Nullable<String>.value("pay_xxxxxxxxxxxxxx.xxxxxxxxxxxxxxxx"),
            createdAt: "2026-01-01T12:00:00.000Z",
            customerName: Nullable<String>.value("Dana"),
            deletable: false,
            discountAmount: Money(
                amount: "-1234.56",
                currency: "usd",
                decimals: 2,
                displayDecimals: 2
            ),
            dueAt: Nullable<String>.value("due_at"),
            emailAddress: Nullable<String>.value("marcus@shinetime.example"),
            id: "pay_xxxxxxxxxxxxxx",
            invoicePrefix: Nullable<String>.value("invoice_prefix"),
            issuedAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            lineItems: [
                InvoiceLineItem(
                    description: Nullable<String>.value("Deposit toward invoice #xxxxxxxx: $225.00 of $750.00, $525.00 left after this"),
                    discountAmount: Nullable<Money>.value(Money(
                        amount: "-1234.56",
                        currency: "usd",
                        decimals: 2,
                        displayDecimals: 2
                    )),
                    id: Nullable<String>.value("li_xxxxxxxxxxxxxx"),
                    initialPrice: Nullable<Money>.value(Money(
                        amount: "-1234.56",
                        currency: "usd",
                        decimals: 2,
                        displayDecimals: 2
                    )),
                    itemDiscountAmount: Money(
                        amount: "-1234.56",
                        currency: "usd",
                        decimals: 2,
                        displayDecimals: 2
                    ),
                    label: Nullable<String>.value("Deposit (30%)"),
                    productId: Nullable<String>.value("prod_xxxxxxxxxxxxxx"),
                    quantity: 1,
                    subtotal: Nullable<Money>.value(Money(
                        amount: "-1234.56",
                        currency: "usd",
                        decimals: 2,
                        displayDecimals: 2
                    )),
                    taxAmount: Nullable<Money>.value(Money(
                        amount: "-1234.56",
                        currency: "usd",
                        decimals: 2,
                        displayDecimals: 2
                    )),
                    trialPeriodDays: Nullable<Int>.value(1),
                    unitAmount: Nullable<Money>.value(Money(
                        amount: "-1234.56",
                        currency: "usd",
                        decimals: 2,
                        displayDecimals: 2
                    )),
                    variantId: Nullable<String>.value("plan_xxxxxxxxxxxxxx")
                )
            ],
            mailingAddressId: Nullable<String>.value("mailing_address_id"),
            memberId: Nullable<String>.value("mber_xxxxxxxxxxxxxx"),
            membershipId: Nullable<String>.value("mem_xxxxxxxxxxxxxx"),
            memo: Nullable<String>.value("memo"),
            metadata: [
                "key": "value"
            ],
            number: "#xxxxxxxx",
            object: InvoiceObject.invoice,
            overdue: false,
            paidAt: Nullable<String>.value("paid_at"),
            paymentMethodConfiguration: Nullable<CheckoutSessionPaymentMethodConfiguration>.value(CheckoutSessionPaymentMethodConfiguration(
                disabled: [
                    "card"
                ],
                enabled: [
                    "card"
                ],
                includePlatformDefaults: true
            )),
            paymentMethodId: Nullable<String>.value("payt_xxxxxxxxxxxxxx"),
            pdfDownloadUrl: Nullable<String>.value("https://whop.com/api/invoice_pdf/"),
            quote: Nullable<InvoiceQuote>.value(InvoiceQuote(
                acceptedAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
                amountPaid: Money(
                    amount: "-1234.56",
                    currency: "usd",
                    decimals: 2,
                    displayDecimals: 2
                ),
                amountRemaining: Money(
                    amount: "-1234.56",
                    currency: "usd",
                    decimals: 2,
                    displayDecimals: 2
                ),
                depositAmount: Nullable<Money>.value(Money(
                    amount: "-1234.56",
                    currency: "usd",
                    decimals: 2,
                    displayDecimals: 2
                )),
                depositPercentage: Nullable<Double>.value(1.1),
                invoiceIds: [
                    "invoice_ids"
                ],
                paymentUrl: Nullable<String>.value("payment_url"),
                sentAt: "2026-01-01T12:00:00.000Z",
                signatureUrl: Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/xxxxxxxxxxxxxxxxxxxxxxxxxxxx"),
                signerEmail: Nullable<String>.value("signer_email"),
                signerName: Nullable<String>.value("Dana Whitfield")
            )),
            recipientEmails: [
                "marcus@shinetime.example"
            ],
            remindersEnabled: true,
            scheduledChargeAt: Nullable<String>.value("scheduled_charge_at"),
            scheduledCollectionMethod: Nullable<InvoiceScheduledCollectionMethod>.value(InvoiceScheduledCollectionMethod.chargeAutomatically),
            scheduledSendAt: Nullable<String>.value("scheduled_send_at"),
            scheduledSendError: Nullable<InvoiceScheduledSendError>.value(InvoiceScheduledSendError(
                code: "code",
                message: "message"
            )),
            sendsOnDueDate: false,
            status: InvoiceStatus.draft,
            subscriptionStartsAt: Nullable<String>.value("subscription_starts_at"),
            subtotal: Money(
                amount: "-1234.56",
                currency: "usd",
                decimals: 2,
                displayDecimals: 2
            ),
            taxAmount: Nullable<Money>.value(Money(
                amount: "-1234.56",
                currency: "usd",
                decimals: 2,
                displayDecimals: 2
            )),
            timeZone: "UTC",
            total: Money(
                amount: "-1234.56",
                currency: "usd",
                decimals: 2,
                displayDecimals: 2
            ),
            totalsStatus: InvoiceTotalsStatus.estimated,
            updatedAt: "2026-01-01T12:00:00.000Z"
        )
        let response = try await client.invoices.markUncollectible(
            id: "id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func markUncollectible2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "account": {
                    "id": "id",
                    "title": "title"
                  },
                  "account_id": "account_id",
                  "amount_due": {
                    "amount": "amount",
                    "currency": "currency",
                    "decimals": 1,
                    "display_decimals": 1
                  },
                  "bill_to_name": "bill_to_name",
                  "billing_address": {
                    "city": "city",
                    "country": "country",
                    "line1": "line1",
                    "line2": "line2",
                    "name": "name",
                    "postal_code": "postal_code",
                    "state": "state"
                  },
                  "buyer_fee_amount": {
                    "amount": "amount",
                    "currency": "currency",
                    "decimals": 1,
                    "display_decimals": 1
                  },
                  "buyer_fee_percentage": 1.1,
                  "charge_at_subscription_start": true,
                  "checkout_link": "checkout_link",
                  "created_at": "created_at",
                  "customer_name": "customer_name",
                  "deletable": true,
                  "discount_amount": {
                    "amount": "amount",
                    "currency": "currency",
                    "decimals": 1,
                    "display_decimals": 1
                  },
                  "due_at": "due_at",
                  "email_address": "email_address",
                  "id": "id",
                  "invoice_prefix": "invoice_prefix",
                  "issued_at": "issued_at",
                  "line_items": [
                    {
                      "description": "description",
                      "discount_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "id": "id",
                      "initial_price": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "item_discount_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "label": "label",
                      "product_id": "product_id",
                      "quantity": 1.1,
                      "subtotal": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "tax_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "trial_period_days": 1,
                      "unit_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "variant_id": "variant_id"
                    },
                    {
                      "description": "description",
                      "discount_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "id": "id",
                      "initial_price": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "item_discount_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "label": "label",
                      "product_id": "product_id",
                      "quantity": 1.1,
                      "subtotal": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "tax_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "trial_period_days": 1,
                      "unit_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "variant_id": "variant_id"
                    }
                  ],
                  "mailing_address_id": "mailing_address_id",
                  "member_id": "member_id",
                  "membership_id": "membership_id",
                  "memo": "memo",
                  "metadata": {
                    "metadata": "metadata"
                  },
                  "number": "number",
                  "object": "invoice",
                  "overdue": true,
                  "paid_at": "paid_at",
                  "payment_method_configuration": {
                    "disabled": [
                      "disabled",
                      "disabled"
                    ],
                    "enabled": [
                      "enabled",
                      "enabled"
                    ],
                    "include_platform_defaults": true
                  },
                  "payment_method_id": "payment_method_id",
                  "pdf_download_url": "pdf_download_url",
                  "quote": {
                    "accepted_at": "accepted_at",
                    "amount_paid": {
                      "amount": "amount",
                      "currency": "currency",
                      "decimals": 1,
                      "display_decimals": 1
                    },
                    "amount_remaining": {
                      "amount": "amount",
                      "currency": "currency",
                      "decimals": 1,
                      "display_decimals": 1
                    },
                    "deposit_amount": {
                      "amount": "amount",
                      "currency": "currency",
                      "decimals": 1,
                      "display_decimals": 1
                    },
                    "deposit_percentage": 1.1,
                    "invoice_ids": [
                      "invoice_ids",
                      "invoice_ids"
                    ],
                    "payment_url": "payment_url",
                    "sent_at": "sent_at",
                    "signature_url": "signature_url",
                    "signer_email": "signer_email",
                    "signer_name": "signer_name"
                  },
                  "recipient_emails": [
                    "recipient_emails",
                    "recipient_emails"
                  ],
                  "reminders_enabled": true,
                  "scheduled_charge_at": "scheduled_charge_at",
                  "scheduled_collection_method": "charge_automatically",
                  "scheduled_send_at": "scheduled_send_at",
                  "scheduled_send_error": {
                    "code": "code",
                    "message": "message"
                  },
                  "sends_on_due_date": true,
                  "status": "draft",
                  "subscription_starts_at": "subscription_starts_at",
                  "subtotal": {
                    "amount": "amount",
                    "currency": "currency",
                    "decimals": 1,
                    "display_decimals": 1
                  },
                  "tax_amount": {
                    "amount": "amount",
                    "currency": "currency",
                    "decimals": 1,
                    "display_decimals": 1
                  },
                  "time_zone": "time_zone",
                  "total": {
                    "amount": "amount",
                    "currency": "currency",
                    "decimals": 1,
                    "display_decimals": 1
                  },
                  "totals_status": "estimated",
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
        let expectedResponse = Invoice(
            account: AccountSummary(
                id: "id",
                title: "title"
            ),
            accountId: "account_id",
            amountDue: Money(
                amount: "amount",
                currency: "currency",
                decimals: 1,
                displayDecimals: 1
            ),
            billToName: Nullable<String>.value("bill_to_name"),
            billingAddress: Nullable<PaymentAddress>.value(PaymentAddress(
                city: Nullable<String>.value("city"),
                country: Nullable<String>.value("country"),
                line1: Nullable<String>.value("line1"),
                line2: Nullable<String>.value("line2"),
                name: Nullable<String>.value("name"),
                postalCode: Nullable<String>.value("postal_code"),
                state: Nullable<String>.value("state")
            )),
            buyerFeeAmount: Money(
                amount: "amount",
                currency: "currency",
                decimals: 1,
                displayDecimals: 1
            ),
            buyerFeePercentage: 1.1,
            chargeAtSubscriptionStart: true,
            checkoutLink: Nullable<String>.value("checkout_link"),
            createdAt: "created_at",
            customerName: Nullable<String>.value("customer_name"),
            deletable: true,
            discountAmount: Money(
                amount: "amount",
                currency: "currency",
                decimals: 1,
                displayDecimals: 1
            ),
            dueAt: Nullable<String>.value("due_at"),
            emailAddress: Nullable<String>.value("email_address"),
            id: "id",
            invoicePrefix: Nullable<String>.value("invoice_prefix"),
            issuedAt: Nullable<String>.value("issued_at"),
            lineItems: [
                InvoiceLineItem(
                    description: Nullable<String>.value("description"),
                    discountAmount: Nullable<Money>.value(Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    )),
                    id: Nullable<String>.value("id"),
                    initialPrice: Nullable<Money>.value(Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    )),
                    itemDiscountAmount: Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    ),
                    label: Nullable<String>.value("label"),
                    productId: Nullable<String>.value("product_id"),
                    quantity: 1.1,
                    subtotal: Nullable<Money>.value(Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    )),
                    taxAmount: Nullable<Money>.value(Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    )),
                    trialPeriodDays: Nullable<Int>.value(1),
                    unitAmount: Nullable<Money>.value(Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    )),
                    variantId: Nullable<String>.value("variant_id")
                ),
                InvoiceLineItem(
                    description: Nullable<String>.value("description"),
                    discountAmount: Nullable<Money>.value(Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    )),
                    id: Nullable<String>.value("id"),
                    initialPrice: Nullable<Money>.value(Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    )),
                    itemDiscountAmount: Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    ),
                    label: Nullable<String>.value("label"),
                    productId: Nullable<String>.value("product_id"),
                    quantity: 1.1,
                    subtotal: Nullable<Money>.value(Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    )),
                    taxAmount: Nullable<Money>.value(Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    )),
                    trialPeriodDays: Nullable<Int>.value(1),
                    unitAmount: Nullable<Money>.value(Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    )),
                    variantId: Nullable<String>.value("variant_id")
                )
            ],
            mailingAddressId: Nullable<String>.value("mailing_address_id"),
            memberId: Nullable<String>.value("member_id"),
            membershipId: Nullable<String>.value("membership_id"),
            memo: Nullable<String>.value("memo"),
            metadata: [
                "metadata": "metadata"
            ],
            number: "number",
            object: InvoiceObject.invoice,
            overdue: true,
            paidAt: Nullable<String>.value("paid_at"),
            paymentMethodConfiguration: Nullable<CheckoutSessionPaymentMethodConfiguration>.value(CheckoutSessionPaymentMethodConfiguration(
                disabled: [
                    "disabled",
                    "disabled"
                ],
                enabled: [
                    "enabled",
                    "enabled"
                ],
                includePlatformDefaults: true
            )),
            paymentMethodId: Nullable<String>.value("payment_method_id"),
            pdfDownloadUrl: Nullable<String>.value("pdf_download_url"),
            quote: Nullable<InvoiceQuote>.value(InvoiceQuote(
                acceptedAt: Nullable<String>.value("accepted_at"),
                amountPaid: Money(
                    amount: "amount",
                    currency: "currency",
                    decimals: 1,
                    displayDecimals: 1
                ),
                amountRemaining: Money(
                    amount: "amount",
                    currency: "currency",
                    decimals: 1,
                    displayDecimals: 1
                ),
                depositAmount: Nullable<Money>.value(Money(
                    amount: "amount",
                    currency: "currency",
                    decimals: 1,
                    displayDecimals: 1
                )),
                depositPercentage: Nullable<Double>.value(1.1),
                invoiceIds: [
                    "invoice_ids",
                    "invoice_ids"
                ],
                paymentUrl: Nullable<String>.value("payment_url"),
                sentAt: "sent_at",
                signatureUrl: Nullable<String>.value("signature_url"),
                signerEmail: Nullable<String>.value("signer_email"),
                signerName: Nullable<String>.value("signer_name")
            )),
            recipientEmails: [
                "recipient_emails",
                "recipient_emails"
            ],
            remindersEnabled: true,
            scheduledChargeAt: Nullable<String>.value("scheduled_charge_at"),
            scheduledCollectionMethod: Nullable<InvoiceScheduledCollectionMethod>.value(InvoiceScheduledCollectionMethod.chargeAutomatically),
            scheduledSendAt: Nullable<String>.value("scheduled_send_at"),
            scheduledSendError: Nullable<InvoiceScheduledSendError>.value(InvoiceScheduledSendError(
                code: "code",
                message: "message"
            )),
            sendsOnDueDate: true,
            status: InvoiceStatus.draft,
            subscriptionStartsAt: Nullable<String>.value("subscription_starts_at"),
            subtotal: Money(
                amount: "amount",
                currency: "currency",
                decimals: 1,
                displayDecimals: 1
            ),
            taxAmount: Nullable<Money>.value(Money(
                amount: "amount",
                currency: "currency",
                decimals: 1,
                displayDecimals: 1
            )),
            timeZone: "time_zone",
            total: Money(
                amount: "amount",
                currency: "currency",
                decimals: 1,
                displayDecimals: 1
            ),
            totalsStatus: InvoiceTotalsStatus.estimated,
            updatedAt: "updated_at"
        )
        let response = try await client.invoices.markUncollectible(
            id: "id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func send1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "account": {
                    "id": "biz_xxxxxxxxxxxxxx",
                    "title": "Shine Time Auto Detailing"
                  },
                  "account_id": "biz_xxxxxxxxxxxxxx",
                  "amount_due": {
                    "amount": "-1234.56",
                    "currency": "usd",
                    "decimals": 2,
                    "display_decimals": 2
                  },
                  "bill_to_name": "bill_to_name",
                  "billing_address": {
                    "city": "Austin",
                    "country": "US",
                    "line1": "1114 Bouldin Ave",
                    "line2": "Unit B",
                    "name": "Dana Whitfield",
                    "postal_code": "78704",
                    "state": "TX"
                  },
                  "buyer_fee_amount": {
                    "amount": "-1234.56",
                    "currency": "usd",
                    "decimals": 2,
                    "display_decimals": 2
                  },
                  "buyer_fee_percentage": 0,
                  "charge_at_subscription_start": false,
                  "checkout_link": "pay_xxxxxxxxxxxxxx.xxxxxxxxxxxxxxxx",
                  "created_at": "2026-01-01T12:00:00.000Z",
                  "customer_name": "Dana",
                  "deletable": false,
                  "discount_amount": {
                    "amount": "-1234.56",
                    "currency": "usd",
                    "decimals": 2,
                    "display_decimals": 2
                  },
                  "due_at": "due_at",
                  "email_address": "marcus@shinetime.example",
                  "id": "pay_xxxxxxxxxxxxxx",
                  "invoice_prefix": "invoice_prefix",
                  "issued_at": "2026-01-01T12:00:00.000Z",
                  "line_items": [
                    {
                      "description": "Deposit toward invoice #xxxxxxxx: $225.00 of $750.00, $525.00 left after this",
                      "discount_amount": {
                        "amount": "-1234.56",
                        "currency": "usd",
                        "decimals": 2,
                        "display_decimals": 2
                      },
                      "id": "li_xxxxxxxxxxxxxx",
                      "initial_price": {
                        "amount": "-1234.56",
                        "currency": "usd",
                        "decimals": 2,
                        "display_decimals": 2
                      },
                      "item_discount_amount": {
                        "amount": "-1234.56",
                        "currency": "usd",
                        "decimals": 2,
                        "display_decimals": 2
                      },
                      "label": "Deposit (30%)",
                      "product_id": "prod_xxxxxxxxxxxxxx",
                      "quantity": 1,
                      "subtotal": {
                        "amount": "-1234.56",
                        "currency": "usd",
                        "decimals": 2,
                        "display_decimals": 2
                      },
                      "tax_amount": {
                        "amount": "-1234.56",
                        "currency": "usd",
                        "decimals": 2,
                        "display_decimals": 2
                      },
                      "trial_period_days": 1,
                      "unit_amount": {
                        "amount": "-1234.56",
                        "currency": "usd",
                        "decimals": 2,
                        "display_decimals": 2
                      },
                      "variant_id": "plan_xxxxxxxxxxxxxx"
                    }
                  ],
                  "mailing_address_id": "mailing_address_id",
                  "member_id": "mber_xxxxxxxxxxxxxx",
                  "membership_id": "mem_xxxxxxxxxxxxxx",
                  "memo": "memo",
                  "metadata": {
                    "key": "value"
                  },
                  "number": "#xxxxxxxx",
                  "object": "invoice",
                  "overdue": false,
                  "paid_at": "paid_at",
                  "payment_method_configuration": {
                    "disabled": [
                      "card"
                    ],
                    "enabled": [
                      "card"
                    ],
                    "include_platform_defaults": true
                  },
                  "payment_method_id": "payt_xxxxxxxxxxxxxx",
                  "pdf_download_url": "https://whop.com/api/invoice_pdf/",
                  "quote": {
                    "accepted_at": "2026-01-01T12:00:00.000Z",
                    "amount_paid": {
                      "amount": "-1234.56",
                      "currency": "usd",
                      "decimals": 2,
                      "display_decimals": 2
                    },
                    "amount_remaining": {
                      "amount": "-1234.56",
                      "currency": "usd",
                      "decimals": 2,
                      "display_decimals": 2
                    },
                    "deposit_amount": {
                      "amount": "-1234.56",
                      "currency": "usd",
                      "decimals": 2,
                      "display_decimals": 2
                    },
                    "deposit_percentage": 1.1,
                    "invoice_ids": [
                      "invoice_ids"
                    ],
                    "payment_url": "payment_url",
                    "sent_at": "2026-01-01T12:00:00.000Z",
                    "signature_url": "https://whop-assets-example.s3.amazonaws.com/xxxxxxxxxxxxxxxxxxxxxxxxxxxx",
                    "signer_email": "signer_email",
                    "signer_name": "Dana Whitfield"
                  },
                  "recipient_emails": [
                    "marcus@shinetime.example"
                  ],
                  "reminders_enabled": true,
                  "scheduled_charge_at": "scheduled_charge_at",
                  "scheduled_collection_method": "charge_automatically",
                  "scheduled_send_at": "scheduled_send_at",
                  "scheduled_send_error": {
                    "code": "code",
                    "message": "message"
                  },
                  "sends_on_due_date": false,
                  "status": "draft",
                  "subscription_starts_at": "subscription_starts_at",
                  "subtotal": {
                    "amount": "-1234.56",
                    "currency": "usd",
                    "decimals": 2,
                    "display_decimals": 2
                  },
                  "tax_amount": {
                    "amount": "-1234.56",
                    "currency": "usd",
                    "decimals": 2,
                    "display_decimals": 2
                  },
                  "time_zone": "UTC",
                  "total": {
                    "amount": "-1234.56",
                    "currency": "usd",
                    "decimals": 2,
                    "display_decimals": 2
                  },
                  "totals_status": "estimated",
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
        let expectedResponse = Invoice(
            account: AccountSummary(
                id: "biz_xxxxxxxxxxxxxx",
                title: "Shine Time Auto Detailing"
            ),
            accountId: "biz_xxxxxxxxxxxxxx",
            amountDue: Money(
                amount: "-1234.56",
                currency: "usd",
                decimals: 2,
                displayDecimals: 2
            ),
            billToName: Nullable<String>.value("bill_to_name"),
            billingAddress: Nullable<PaymentAddress>.value(PaymentAddress(
                city: Nullable<String>.value("Austin"),
                country: Nullable<String>.value("US"),
                line1: Nullable<String>.value("1114 Bouldin Ave"),
                line2: Nullable<String>.value("Unit B"),
                name: Nullable<String>.value("Dana Whitfield"),
                postalCode: Nullable<String>.value("78704"),
                state: Nullable<String>.value("TX")
            )),
            buyerFeeAmount: Money(
                amount: "-1234.56",
                currency: "usd",
                decimals: 2,
                displayDecimals: 2
            ),
            buyerFeePercentage: 0,
            chargeAtSubscriptionStart: false,
            checkoutLink: Nullable<String>.value("pay_xxxxxxxxxxxxxx.xxxxxxxxxxxxxxxx"),
            createdAt: "2026-01-01T12:00:00.000Z",
            customerName: Nullable<String>.value("Dana"),
            deletable: false,
            discountAmount: Money(
                amount: "-1234.56",
                currency: "usd",
                decimals: 2,
                displayDecimals: 2
            ),
            dueAt: Nullable<String>.value("due_at"),
            emailAddress: Nullable<String>.value("marcus@shinetime.example"),
            id: "pay_xxxxxxxxxxxxxx",
            invoicePrefix: Nullable<String>.value("invoice_prefix"),
            issuedAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            lineItems: [
                InvoiceLineItem(
                    description: Nullable<String>.value("Deposit toward invoice #xxxxxxxx: $225.00 of $750.00, $525.00 left after this"),
                    discountAmount: Nullable<Money>.value(Money(
                        amount: "-1234.56",
                        currency: "usd",
                        decimals: 2,
                        displayDecimals: 2
                    )),
                    id: Nullable<String>.value("li_xxxxxxxxxxxxxx"),
                    initialPrice: Nullable<Money>.value(Money(
                        amount: "-1234.56",
                        currency: "usd",
                        decimals: 2,
                        displayDecimals: 2
                    )),
                    itemDiscountAmount: Money(
                        amount: "-1234.56",
                        currency: "usd",
                        decimals: 2,
                        displayDecimals: 2
                    ),
                    label: Nullable<String>.value("Deposit (30%)"),
                    productId: Nullable<String>.value("prod_xxxxxxxxxxxxxx"),
                    quantity: 1,
                    subtotal: Nullable<Money>.value(Money(
                        amount: "-1234.56",
                        currency: "usd",
                        decimals: 2,
                        displayDecimals: 2
                    )),
                    taxAmount: Nullable<Money>.value(Money(
                        amount: "-1234.56",
                        currency: "usd",
                        decimals: 2,
                        displayDecimals: 2
                    )),
                    trialPeriodDays: Nullable<Int>.value(1),
                    unitAmount: Nullable<Money>.value(Money(
                        amount: "-1234.56",
                        currency: "usd",
                        decimals: 2,
                        displayDecimals: 2
                    )),
                    variantId: Nullable<String>.value("plan_xxxxxxxxxxxxxx")
                )
            ],
            mailingAddressId: Nullable<String>.value("mailing_address_id"),
            memberId: Nullable<String>.value("mber_xxxxxxxxxxxxxx"),
            membershipId: Nullable<String>.value("mem_xxxxxxxxxxxxxx"),
            memo: Nullable<String>.value("memo"),
            metadata: [
                "key": "value"
            ],
            number: "#xxxxxxxx",
            object: InvoiceObject.invoice,
            overdue: false,
            paidAt: Nullable<String>.value("paid_at"),
            paymentMethodConfiguration: Nullable<CheckoutSessionPaymentMethodConfiguration>.value(CheckoutSessionPaymentMethodConfiguration(
                disabled: [
                    "card"
                ],
                enabled: [
                    "card"
                ],
                includePlatformDefaults: true
            )),
            paymentMethodId: Nullable<String>.value("payt_xxxxxxxxxxxxxx"),
            pdfDownloadUrl: Nullable<String>.value("https://whop.com/api/invoice_pdf/"),
            quote: Nullable<InvoiceQuote>.value(InvoiceQuote(
                acceptedAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
                amountPaid: Money(
                    amount: "-1234.56",
                    currency: "usd",
                    decimals: 2,
                    displayDecimals: 2
                ),
                amountRemaining: Money(
                    amount: "-1234.56",
                    currency: "usd",
                    decimals: 2,
                    displayDecimals: 2
                ),
                depositAmount: Nullable<Money>.value(Money(
                    amount: "-1234.56",
                    currency: "usd",
                    decimals: 2,
                    displayDecimals: 2
                )),
                depositPercentage: Nullable<Double>.value(1.1),
                invoiceIds: [
                    "invoice_ids"
                ],
                paymentUrl: Nullable<String>.value("payment_url"),
                sentAt: "2026-01-01T12:00:00.000Z",
                signatureUrl: Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/xxxxxxxxxxxxxxxxxxxxxxxxxxxx"),
                signerEmail: Nullable<String>.value("signer_email"),
                signerName: Nullable<String>.value("Dana Whitfield")
            )),
            recipientEmails: [
                "marcus@shinetime.example"
            ],
            remindersEnabled: true,
            scheduledChargeAt: Nullable<String>.value("scheduled_charge_at"),
            scheduledCollectionMethod: Nullable<InvoiceScheduledCollectionMethod>.value(InvoiceScheduledCollectionMethod.chargeAutomatically),
            scheduledSendAt: Nullable<String>.value("scheduled_send_at"),
            scheduledSendError: Nullable<InvoiceScheduledSendError>.value(InvoiceScheduledSendError(
                code: "code",
                message: "message"
            )),
            sendsOnDueDate: false,
            status: InvoiceStatus.draft,
            subscriptionStartsAt: Nullable<String>.value("subscription_starts_at"),
            subtotal: Money(
                amount: "-1234.56",
                currency: "usd",
                decimals: 2,
                displayDecimals: 2
            ),
            taxAmount: Nullable<Money>.value(Money(
                amount: "-1234.56",
                currency: "usd",
                decimals: 2,
                displayDecimals: 2
            )),
            timeZone: "UTC",
            total: Money(
                amount: "-1234.56",
                currency: "usd",
                decimals: 2,
                displayDecimals: 2
            ),
            totalsStatus: InvoiceTotalsStatus.estimated,
            updatedAt: "2026-01-01T12:00:00.000Z"
        )
        let response = try await client.invoices.send(
            id: "id",
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func send2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "account": {
                    "id": "id",
                    "title": "title"
                  },
                  "account_id": "account_id",
                  "amount_due": {
                    "amount": "amount",
                    "currency": "currency",
                    "decimals": 1,
                    "display_decimals": 1
                  },
                  "bill_to_name": "bill_to_name",
                  "billing_address": {
                    "city": "city",
                    "country": "country",
                    "line1": "line1",
                    "line2": "line2",
                    "name": "name",
                    "postal_code": "postal_code",
                    "state": "state"
                  },
                  "buyer_fee_amount": {
                    "amount": "amount",
                    "currency": "currency",
                    "decimals": 1,
                    "display_decimals": 1
                  },
                  "buyer_fee_percentage": 1.1,
                  "charge_at_subscription_start": true,
                  "checkout_link": "checkout_link",
                  "created_at": "created_at",
                  "customer_name": "customer_name",
                  "deletable": true,
                  "discount_amount": {
                    "amount": "amount",
                    "currency": "currency",
                    "decimals": 1,
                    "display_decimals": 1
                  },
                  "due_at": "due_at",
                  "email_address": "email_address",
                  "id": "id",
                  "invoice_prefix": "invoice_prefix",
                  "issued_at": "issued_at",
                  "line_items": [
                    {
                      "description": "description",
                      "discount_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "id": "id",
                      "initial_price": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "item_discount_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "label": "label",
                      "product_id": "product_id",
                      "quantity": 1.1,
                      "subtotal": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "tax_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "trial_period_days": 1,
                      "unit_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "variant_id": "variant_id"
                    },
                    {
                      "description": "description",
                      "discount_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "id": "id",
                      "initial_price": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "item_discount_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "label": "label",
                      "product_id": "product_id",
                      "quantity": 1.1,
                      "subtotal": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "tax_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "trial_period_days": 1,
                      "unit_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "variant_id": "variant_id"
                    }
                  ],
                  "mailing_address_id": "mailing_address_id",
                  "member_id": "member_id",
                  "membership_id": "membership_id",
                  "memo": "memo",
                  "metadata": {
                    "metadata": "metadata"
                  },
                  "number": "number",
                  "object": "invoice",
                  "overdue": true,
                  "paid_at": "paid_at",
                  "payment_method_configuration": {
                    "disabled": [
                      "disabled",
                      "disabled"
                    ],
                    "enabled": [
                      "enabled",
                      "enabled"
                    ],
                    "include_platform_defaults": true
                  },
                  "payment_method_id": "payment_method_id",
                  "pdf_download_url": "pdf_download_url",
                  "quote": {
                    "accepted_at": "accepted_at",
                    "amount_paid": {
                      "amount": "amount",
                      "currency": "currency",
                      "decimals": 1,
                      "display_decimals": 1
                    },
                    "amount_remaining": {
                      "amount": "amount",
                      "currency": "currency",
                      "decimals": 1,
                      "display_decimals": 1
                    },
                    "deposit_amount": {
                      "amount": "amount",
                      "currency": "currency",
                      "decimals": 1,
                      "display_decimals": 1
                    },
                    "deposit_percentage": 1.1,
                    "invoice_ids": [
                      "invoice_ids",
                      "invoice_ids"
                    ],
                    "payment_url": "payment_url",
                    "sent_at": "sent_at",
                    "signature_url": "signature_url",
                    "signer_email": "signer_email",
                    "signer_name": "signer_name"
                  },
                  "recipient_emails": [
                    "recipient_emails",
                    "recipient_emails"
                  ],
                  "reminders_enabled": true,
                  "scheduled_charge_at": "scheduled_charge_at",
                  "scheduled_collection_method": "charge_automatically",
                  "scheduled_send_at": "scheduled_send_at",
                  "scheduled_send_error": {
                    "code": "code",
                    "message": "message"
                  },
                  "sends_on_due_date": true,
                  "status": "draft",
                  "subscription_starts_at": "subscription_starts_at",
                  "subtotal": {
                    "amount": "amount",
                    "currency": "currency",
                    "decimals": 1,
                    "display_decimals": 1
                  },
                  "tax_amount": {
                    "amount": "amount",
                    "currency": "currency",
                    "decimals": 1,
                    "display_decimals": 1
                  },
                  "time_zone": "time_zone",
                  "total": {
                    "amount": "amount",
                    "currency": "currency",
                    "decimals": 1,
                    "display_decimals": 1
                  },
                  "totals_status": "estimated",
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
        let expectedResponse = Invoice(
            account: AccountSummary(
                id: "id",
                title: "title"
            ),
            accountId: "account_id",
            amountDue: Money(
                amount: "amount",
                currency: "currency",
                decimals: 1,
                displayDecimals: 1
            ),
            billToName: Nullable<String>.value("bill_to_name"),
            billingAddress: Nullable<PaymentAddress>.value(PaymentAddress(
                city: Nullable<String>.value("city"),
                country: Nullable<String>.value("country"),
                line1: Nullable<String>.value("line1"),
                line2: Nullable<String>.value("line2"),
                name: Nullable<String>.value("name"),
                postalCode: Nullable<String>.value("postal_code"),
                state: Nullable<String>.value("state")
            )),
            buyerFeeAmount: Money(
                amount: "amount",
                currency: "currency",
                decimals: 1,
                displayDecimals: 1
            ),
            buyerFeePercentage: 1.1,
            chargeAtSubscriptionStart: true,
            checkoutLink: Nullable<String>.value("checkout_link"),
            createdAt: "created_at",
            customerName: Nullable<String>.value("customer_name"),
            deletable: true,
            discountAmount: Money(
                amount: "amount",
                currency: "currency",
                decimals: 1,
                displayDecimals: 1
            ),
            dueAt: Nullable<String>.value("due_at"),
            emailAddress: Nullable<String>.value("email_address"),
            id: "id",
            invoicePrefix: Nullable<String>.value("invoice_prefix"),
            issuedAt: Nullable<String>.value("issued_at"),
            lineItems: [
                InvoiceLineItem(
                    description: Nullable<String>.value("description"),
                    discountAmount: Nullable<Money>.value(Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    )),
                    id: Nullable<String>.value("id"),
                    initialPrice: Nullable<Money>.value(Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    )),
                    itemDiscountAmount: Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    ),
                    label: Nullable<String>.value("label"),
                    productId: Nullable<String>.value("product_id"),
                    quantity: 1.1,
                    subtotal: Nullable<Money>.value(Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    )),
                    taxAmount: Nullable<Money>.value(Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    )),
                    trialPeriodDays: Nullable<Int>.value(1),
                    unitAmount: Nullable<Money>.value(Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    )),
                    variantId: Nullable<String>.value("variant_id")
                ),
                InvoiceLineItem(
                    description: Nullable<String>.value("description"),
                    discountAmount: Nullable<Money>.value(Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    )),
                    id: Nullable<String>.value("id"),
                    initialPrice: Nullable<Money>.value(Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    )),
                    itemDiscountAmount: Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    ),
                    label: Nullable<String>.value("label"),
                    productId: Nullable<String>.value("product_id"),
                    quantity: 1.1,
                    subtotal: Nullable<Money>.value(Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    )),
                    taxAmount: Nullable<Money>.value(Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    )),
                    trialPeriodDays: Nullable<Int>.value(1),
                    unitAmount: Nullable<Money>.value(Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    )),
                    variantId: Nullable<String>.value("variant_id")
                )
            ],
            mailingAddressId: Nullable<String>.value("mailing_address_id"),
            memberId: Nullable<String>.value("member_id"),
            membershipId: Nullable<String>.value("membership_id"),
            memo: Nullable<String>.value("memo"),
            metadata: [
                "metadata": "metadata"
            ],
            number: "number",
            object: InvoiceObject.invoice,
            overdue: true,
            paidAt: Nullable<String>.value("paid_at"),
            paymentMethodConfiguration: Nullable<CheckoutSessionPaymentMethodConfiguration>.value(CheckoutSessionPaymentMethodConfiguration(
                disabled: [
                    "disabled",
                    "disabled"
                ],
                enabled: [
                    "enabled",
                    "enabled"
                ],
                includePlatformDefaults: true
            )),
            paymentMethodId: Nullable<String>.value("payment_method_id"),
            pdfDownloadUrl: Nullable<String>.value("pdf_download_url"),
            quote: Nullable<InvoiceQuote>.value(InvoiceQuote(
                acceptedAt: Nullable<String>.value("accepted_at"),
                amountPaid: Money(
                    amount: "amount",
                    currency: "currency",
                    decimals: 1,
                    displayDecimals: 1
                ),
                amountRemaining: Money(
                    amount: "amount",
                    currency: "currency",
                    decimals: 1,
                    displayDecimals: 1
                ),
                depositAmount: Nullable<Money>.value(Money(
                    amount: "amount",
                    currency: "currency",
                    decimals: 1,
                    displayDecimals: 1
                )),
                depositPercentage: Nullable<Double>.value(1.1),
                invoiceIds: [
                    "invoice_ids",
                    "invoice_ids"
                ],
                paymentUrl: Nullable<String>.value("payment_url"),
                sentAt: "sent_at",
                signatureUrl: Nullable<String>.value("signature_url"),
                signerEmail: Nullable<String>.value("signer_email"),
                signerName: Nullable<String>.value("signer_name")
            )),
            recipientEmails: [
                "recipient_emails",
                "recipient_emails"
            ],
            remindersEnabled: true,
            scheduledChargeAt: Nullable<String>.value("scheduled_charge_at"),
            scheduledCollectionMethod: Nullable<InvoiceScheduledCollectionMethod>.value(InvoiceScheduledCollectionMethod.chargeAutomatically),
            scheduledSendAt: Nullable<String>.value("scheduled_send_at"),
            scheduledSendError: Nullable<InvoiceScheduledSendError>.value(InvoiceScheduledSendError(
                code: "code",
                message: "message"
            )),
            sendsOnDueDate: true,
            status: InvoiceStatus.draft,
            subscriptionStartsAt: Nullable<String>.value("subscription_starts_at"),
            subtotal: Money(
                amount: "amount",
                currency: "currency",
                decimals: 1,
                displayDecimals: 1
            ),
            taxAmount: Nullable<Money>.value(Money(
                amount: "amount",
                currency: "currency",
                decimals: 1,
                displayDecimals: 1
            )),
            timeZone: "time_zone",
            total: Money(
                amount: "amount",
                currency: "currency",
                decimals: 1,
                displayDecimals: 1
            ),
            totalsStatus: InvoiceTotalsStatus.estimated,
            updatedAt: "updated_at"
        )
        let response = try await client.invoices.send(
            id: "id",
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func unschedule1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "account": {
                    "id": "biz_xxxxxxxxxxxxxx",
                    "title": "Shine Time Auto Detailing"
                  },
                  "account_id": "biz_xxxxxxxxxxxxxx",
                  "amount_due": {
                    "amount": "-1234.56",
                    "currency": "usd",
                    "decimals": 2,
                    "display_decimals": 2
                  },
                  "bill_to_name": "bill_to_name",
                  "billing_address": {
                    "city": "Austin",
                    "country": "US",
                    "line1": "1114 Bouldin Ave",
                    "line2": "Unit B",
                    "name": "Dana Whitfield",
                    "postal_code": "78704",
                    "state": "TX"
                  },
                  "buyer_fee_amount": {
                    "amount": "-1234.56",
                    "currency": "usd",
                    "decimals": 2,
                    "display_decimals": 2
                  },
                  "buyer_fee_percentage": 0,
                  "charge_at_subscription_start": false,
                  "checkout_link": "pay_xxxxxxxxxxxxxx.xxxxxxxxxxxxxxxx",
                  "created_at": "2026-01-01T12:00:00.000Z",
                  "customer_name": "Dana",
                  "deletable": false,
                  "discount_amount": {
                    "amount": "-1234.56",
                    "currency": "usd",
                    "decimals": 2,
                    "display_decimals": 2
                  },
                  "due_at": "due_at",
                  "email_address": "marcus@shinetime.example",
                  "id": "pay_xxxxxxxxxxxxxx",
                  "invoice_prefix": "invoice_prefix",
                  "issued_at": "2026-01-01T12:00:00.000Z",
                  "line_items": [
                    {
                      "description": "Deposit toward invoice #xxxxxxxx: $225.00 of $750.00, $525.00 left after this",
                      "discount_amount": {
                        "amount": "-1234.56",
                        "currency": "usd",
                        "decimals": 2,
                        "display_decimals": 2
                      },
                      "id": "li_xxxxxxxxxxxxxx",
                      "initial_price": {
                        "amount": "-1234.56",
                        "currency": "usd",
                        "decimals": 2,
                        "display_decimals": 2
                      },
                      "item_discount_amount": {
                        "amount": "-1234.56",
                        "currency": "usd",
                        "decimals": 2,
                        "display_decimals": 2
                      },
                      "label": "Deposit (30%)",
                      "product_id": "prod_xxxxxxxxxxxxxx",
                      "quantity": 1,
                      "subtotal": {
                        "amount": "-1234.56",
                        "currency": "usd",
                        "decimals": 2,
                        "display_decimals": 2
                      },
                      "tax_amount": {
                        "amount": "-1234.56",
                        "currency": "usd",
                        "decimals": 2,
                        "display_decimals": 2
                      },
                      "trial_period_days": 1,
                      "unit_amount": {
                        "amount": "-1234.56",
                        "currency": "usd",
                        "decimals": 2,
                        "display_decimals": 2
                      },
                      "variant_id": "plan_xxxxxxxxxxxxxx"
                    }
                  ],
                  "mailing_address_id": "mailing_address_id",
                  "member_id": "mber_xxxxxxxxxxxxxx",
                  "membership_id": "mem_xxxxxxxxxxxxxx",
                  "memo": "memo",
                  "metadata": {
                    "key": "value"
                  },
                  "number": "#xxxxxxxx",
                  "object": "invoice",
                  "overdue": false,
                  "paid_at": "paid_at",
                  "payment_method_configuration": {
                    "disabled": [
                      "card"
                    ],
                    "enabled": [
                      "card"
                    ],
                    "include_platform_defaults": true
                  },
                  "payment_method_id": "payt_xxxxxxxxxxxxxx",
                  "pdf_download_url": "https://whop.com/api/invoice_pdf/",
                  "quote": {
                    "accepted_at": "2026-01-01T12:00:00.000Z",
                    "amount_paid": {
                      "amount": "-1234.56",
                      "currency": "usd",
                      "decimals": 2,
                      "display_decimals": 2
                    },
                    "amount_remaining": {
                      "amount": "-1234.56",
                      "currency": "usd",
                      "decimals": 2,
                      "display_decimals": 2
                    },
                    "deposit_amount": {
                      "amount": "-1234.56",
                      "currency": "usd",
                      "decimals": 2,
                      "display_decimals": 2
                    },
                    "deposit_percentage": 1.1,
                    "invoice_ids": [
                      "invoice_ids"
                    ],
                    "payment_url": "payment_url",
                    "sent_at": "2026-01-01T12:00:00.000Z",
                    "signature_url": "https://whop-assets-example.s3.amazonaws.com/xxxxxxxxxxxxxxxxxxxxxxxxxxxx",
                    "signer_email": "signer_email",
                    "signer_name": "Dana Whitfield"
                  },
                  "recipient_emails": [
                    "marcus@shinetime.example"
                  ],
                  "reminders_enabled": true,
                  "scheduled_charge_at": "scheduled_charge_at",
                  "scheduled_collection_method": "charge_automatically",
                  "scheduled_send_at": "scheduled_send_at",
                  "scheduled_send_error": {
                    "code": "code",
                    "message": "message"
                  },
                  "sends_on_due_date": false,
                  "status": "draft",
                  "subscription_starts_at": "subscription_starts_at",
                  "subtotal": {
                    "amount": "-1234.56",
                    "currency": "usd",
                    "decimals": 2,
                    "display_decimals": 2
                  },
                  "tax_amount": {
                    "amount": "-1234.56",
                    "currency": "usd",
                    "decimals": 2,
                    "display_decimals": 2
                  },
                  "time_zone": "UTC",
                  "total": {
                    "amount": "-1234.56",
                    "currency": "usd",
                    "decimals": 2,
                    "display_decimals": 2
                  },
                  "totals_status": "estimated",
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
        let expectedResponse = Invoice(
            account: AccountSummary(
                id: "biz_xxxxxxxxxxxxxx",
                title: "Shine Time Auto Detailing"
            ),
            accountId: "biz_xxxxxxxxxxxxxx",
            amountDue: Money(
                amount: "-1234.56",
                currency: "usd",
                decimals: 2,
                displayDecimals: 2
            ),
            billToName: Nullable<String>.value("bill_to_name"),
            billingAddress: Nullable<PaymentAddress>.value(PaymentAddress(
                city: Nullable<String>.value("Austin"),
                country: Nullable<String>.value("US"),
                line1: Nullable<String>.value("1114 Bouldin Ave"),
                line2: Nullable<String>.value("Unit B"),
                name: Nullable<String>.value("Dana Whitfield"),
                postalCode: Nullable<String>.value("78704"),
                state: Nullable<String>.value("TX")
            )),
            buyerFeeAmount: Money(
                amount: "-1234.56",
                currency: "usd",
                decimals: 2,
                displayDecimals: 2
            ),
            buyerFeePercentage: 0,
            chargeAtSubscriptionStart: false,
            checkoutLink: Nullable<String>.value("pay_xxxxxxxxxxxxxx.xxxxxxxxxxxxxxxx"),
            createdAt: "2026-01-01T12:00:00.000Z",
            customerName: Nullable<String>.value("Dana"),
            deletable: false,
            discountAmount: Money(
                amount: "-1234.56",
                currency: "usd",
                decimals: 2,
                displayDecimals: 2
            ),
            dueAt: Nullable<String>.value("due_at"),
            emailAddress: Nullable<String>.value("marcus@shinetime.example"),
            id: "pay_xxxxxxxxxxxxxx",
            invoicePrefix: Nullable<String>.value("invoice_prefix"),
            issuedAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            lineItems: [
                InvoiceLineItem(
                    description: Nullable<String>.value("Deposit toward invoice #xxxxxxxx: $225.00 of $750.00, $525.00 left after this"),
                    discountAmount: Nullable<Money>.value(Money(
                        amount: "-1234.56",
                        currency: "usd",
                        decimals: 2,
                        displayDecimals: 2
                    )),
                    id: Nullable<String>.value("li_xxxxxxxxxxxxxx"),
                    initialPrice: Nullable<Money>.value(Money(
                        amount: "-1234.56",
                        currency: "usd",
                        decimals: 2,
                        displayDecimals: 2
                    )),
                    itemDiscountAmount: Money(
                        amount: "-1234.56",
                        currency: "usd",
                        decimals: 2,
                        displayDecimals: 2
                    ),
                    label: Nullable<String>.value("Deposit (30%)"),
                    productId: Nullable<String>.value("prod_xxxxxxxxxxxxxx"),
                    quantity: 1,
                    subtotal: Nullable<Money>.value(Money(
                        amount: "-1234.56",
                        currency: "usd",
                        decimals: 2,
                        displayDecimals: 2
                    )),
                    taxAmount: Nullable<Money>.value(Money(
                        amount: "-1234.56",
                        currency: "usd",
                        decimals: 2,
                        displayDecimals: 2
                    )),
                    trialPeriodDays: Nullable<Int>.value(1),
                    unitAmount: Nullable<Money>.value(Money(
                        amount: "-1234.56",
                        currency: "usd",
                        decimals: 2,
                        displayDecimals: 2
                    )),
                    variantId: Nullable<String>.value("plan_xxxxxxxxxxxxxx")
                )
            ],
            mailingAddressId: Nullable<String>.value("mailing_address_id"),
            memberId: Nullable<String>.value("mber_xxxxxxxxxxxxxx"),
            membershipId: Nullable<String>.value("mem_xxxxxxxxxxxxxx"),
            memo: Nullable<String>.value("memo"),
            metadata: [
                "key": "value"
            ],
            number: "#xxxxxxxx",
            object: InvoiceObject.invoice,
            overdue: false,
            paidAt: Nullable<String>.value("paid_at"),
            paymentMethodConfiguration: Nullable<CheckoutSessionPaymentMethodConfiguration>.value(CheckoutSessionPaymentMethodConfiguration(
                disabled: [
                    "card"
                ],
                enabled: [
                    "card"
                ],
                includePlatformDefaults: true
            )),
            paymentMethodId: Nullable<String>.value("payt_xxxxxxxxxxxxxx"),
            pdfDownloadUrl: Nullable<String>.value("https://whop.com/api/invoice_pdf/"),
            quote: Nullable<InvoiceQuote>.value(InvoiceQuote(
                acceptedAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
                amountPaid: Money(
                    amount: "-1234.56",
                    currency: "usd",
                    decimals: 2,
                    displayDecimals: 2
                ),
                amountRemaining: Money(
                    amount: "-1234.56",
                    currency: "usd",
                    decimals: 2,
                    displayDecimals: 2
                ),
                depositAmount: Nullable<Money>.value(Money(
                    amount: "-1234.56",
                    currency: "usd",
                    decimals: 2,
                    displayDecimals: 2
                )),
                depositPercentage: Nullable<Double>.value(1.1),
                invoiceIds: [
                    "invoice_ids"
                ],
                paymentUrl: Nullable<String>.value("payment_url"),
                sentAt: "2026-01-01T12:00:00.000Z",
                signatureUrl: Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/xxxxxxxxxxxxxxxxxxxxxxxxxxxx"),
                signerEmail: Nullable<String>.value("signer_email"),
                signerName: Nullable<String>.value("Dana Whitfield")
            )),
            recipientEmails: [
                "marcus@shinetime.example"
            ],
            remindersEnabled: true,
            scheduledChargeAt: Nullable<String>.value("scheduled_charge_at"),
            scheduledCollectionMethod: Nullable<InvoiceScheduledCollectionMethod>.value(InvoiceScheduledCollectionMethod.chargeAutomatically),
            scheduledSendAt: Nullable<String>.value("scheduled_send_at"),
            scheduledSendError: Nullable<InvoiceScheduledSendError>.value(InvoiceScheduledSendError(
                code: "code",
                message: "message"
            )),
            sendsOnDueDate: false,
            status: InvoiceStatus.draft,
            subscriptionStartsAt: Nullable<String>.value("subscription_starts_at"),
            subtotal: Money(
                amount: "-1234.56",
                currency: "usd",
                decimals: 2,
                displayDecimals: 2
            ),
            taxAmount: Nullable<Money>.value(Money(
                amount: "-1234.56",
                currency: "usd",
                decimals: 2,
                displayDecimals: 2
            )),
            timeZone: "UTC",
            total: Money(
                amount: "-1234.56",
                currency: "usd",
                decimals: 2,
                displayDecimals: 2
            ),
            totalsStatus: InvoiceTotalsStatus.estimated,
            updatedAt: "2026-01-01T12:00:00.000Z"
        )
        let response = try await client.invoices.unschedule(
            id: "id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func unschedule2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "account": {
                    "id": "id",
                    "title": "title"
                  },
                  "account_id": "account_id",
                  "amount_due": {
                    "amount": "amount",
                    "currency": "currency",
                    "decimals": 1,
                    "display_decimals": 1
                  },
                  "bill_to_name": "bill_to_name",
                  "billing_address": {
                    "city": "city",
                    "country": "country",
                    "line1": "line1",
                    "line2": "line2",
                    "name": "name",
                    "postal_code": "postal_code",
                    "state": "state"
                  },
                  "buyer_fee_amount": {
                    "amount": "amount",
                    "currency": "currency",
                    "decimals": 1,
                    "display_decimals": 1
                  },
                  "buyer_fee_percentage": 1.1,
                  "charge_at_subscription_start": true,
                  "checkout_link": "checkout_link",
                  "created_at": "created_at",
                  "customer_name": "customer_name",
                  "deletable": true,
                  "discount_amount": {
                    "amount": "amount",
                    "currency": "currency",
                    "decimals": 1,
                    "display_decimals": 1
                  },
                  "due_at": "due_at",
                  "email_address": "email_address",
                  "id": "id",
                  "invoice_prefix": "invoice_prefix",
                  "issued_at": "issued_at",
                  "line_items": [
                    {
                      "description": "description",
                      "discount_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "id": "id",
                      "initial_price": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "item_discount_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "label": "label",
                      "product_id": "product_id",
                      "quantity": 1.1,
                      "subtotal": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "tax_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "trial_period_days": 1,
                      "unit_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "variant_id": "variant_id"
                    },
                    {
                      "description": "description",
                      "discount_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "id": "id",
                      "initial_price": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "item_discount_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "label": "label",
                      "product_id": "product_id",
                      "quantity": 1.1,
                      "subtotal": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "tax_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "trial_period_days": 1,
                      "unit_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "variant_id": "variant_id"
                    }
                  ],
                  "mailing_address_id": "mailing_address_id",
                  "member_id": "member_id",
                  "membership_id": "membership_id",
                  "memo": "memo",
                  "metadata": {
                    "metadata": "metadata"
                  },
                  "number": "number",
                  "object": "invoice",
                  "overdue": true,
                  "paid_at": "paid_at",
                  "payment_method_configuration": {
                    "disabled": [
                      "disabled",
                      "disabled"
                    ],
                    "enabled": [
                      "enabled",
                      "enabled"
                    ],
                    "include_platform_defaults": true
                  },
                  "payment_method_id": "payment_method_id",
                  "pdf_download_url": "pdf_download_url",
                  "quote": {
                    "accepted_at": "accepted_at",
                    "amount_paid": {
                      "amount": "amount",
                      "currency": "currency",
                      "decimals": 1,
                      "display_decimals": 1
                    },
                    "amount_remaining": {
                      "amount": "amount",
                      "currency": "currency",
                      "decimals": 1,
                      "display_decimals": 1
                    },
                    "deposit_amount": {
                      "amount": "amount",
                      "currency": "currency",
                      "decimals": 1,
                      "display_decimals": 1
                    },
                    "deposit_percentage": 1.1,
                    "invoice_ids": [
                      "invoice_ids",
                      "invoice_ids"
                    ],
                    "payment_url": "payment_url",
                    "sent_at": "sent_at",
                    "signature_url": "signature_url",
                    "signer_email": "signer_email",
                    "signer_name": "signer_name"
                  },
                  "recipient_emails": [
                    "recipient_emails",
                    "recipient_emails"
                  ],
                  "reminders_enabled": true,
                  "scheduled_charge_at": "scheduled_charge_at",
                  "scheduled_collection_method": "charge_automatically",
                  "scheduled_send_at": "scheduled_send_at",
                  "scheduled_send_error": {
                    "code": "code",
                    "message": "message"
                  },
                  "sends_on_due_date": true,
                  "status": "draft",
                  "subscription_starts_at": "subscription_starts_at",
                  "subtotal": {
                    "amount": "amount",
                    "currency": "currency",
                    "decimals": 1,
                    "display_decimals": 1
                  },
                  "tax_amount": {
                    "amount": "amount",
                    "currency": "currency",
                    "decimals": 1,
                    "display_decimals": 1
                  },
                  "time_zone": "time_zone",
                  "total": {
                    "amount": "amount",
                    "currency": "currency",
                    "decimals": 1,
                    "display_decimals": 1
                  },
                  "totals_status": "estimated",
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
        let expectedResponse = Invoice(
            account: AccountSummary(
                id: "id",
                title: "title"
            ),
            accountId: "account_id",
            amountDue: Money(
                amount: "amount",
                currency: "currency",
                decimals: 1,
                displayDecimals: 1
            ),
            billToName: Nullable<String>.value("bill_to_name"),
            billingAddress: Nullable<PaymentAddress>.value(PaymentAddress(
                city: Nullable<String>.value("city"),
                country: Nullable<String>.value("country"),
                line1: Nullable<String>.value("line1"),
                line2: Nullable<String>.value("line2"),
                name: Nullable<String>.value("name"),
                postalCode: Nullable<String>.value("postal_code"),
                state: Nullable<String>.value("state")
            )),
            buyerFeeAmount: Money(
                amount: "amount",
                currency: "currency",
                decimals: 1,
                displayDecimals: 1
            ),
            buyerFeePercentage: 1.1,
            chargeAtSubscriptionStart: true,
            checkoutLink: Nullable<String>.value("checkout_link"),
            createdAt: "created_at",
            customerName: Nullable<String>.value("customer_name"),
            deletable: true,
            discountAmount: Money(
                amount: "amount",
                currency: "currency",
                decimals: 1,
                displayDecimals: 1
            ),
            dueAt: Nullable<String>.value("due_at"),
            emailAddress: Nullable<String>.value("email_address"),
            id: "id",
            invoicePrefix: Nullable<String>.value("invoice_prefix"),
            issuedAt: Nullable<String>.value("issued_at"),
            lineItems: [
                InvoiceLineItem(
                    description: Nullable<String>.value("description"),
                    discountAmount: Nullable<Money>.value(Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    )),
                    id: Nullable<String>.value("id"),
                    initialPrice: Nullable<Money>.value(Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    )),
                    itemDiscountAmount: Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    ),
                    label: Nullable<String>.value("label"),
                    productId: Nullable<String>.value("product_id"),
                    quantity: 1.1,
                    subtotal: Nullable<Money>.value(Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    )),
                    taxAmount: Nullable<Money>.value(Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    )),
                    trialPeriodDays: Nullable<Int>.value(1),
                    unitAmount: Nullable<Money>.value(Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    )),
                    variantId: Nullable<String>.value("variant_id")
                ),
                InvoiceLineItem(
                    description: Nullable<String>.value("description"),
                    discountAmount: Nullable<Money>.value(Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    )),
                    id: Nullable<String>.value("id"),
                    initialPrice: Nullable<Money>.value(Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    )),
                    itemDiscountAmount: Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    ),
                    label: Nullable<String>.value("label"),
                    productId: Nullable<String>.value("product_id"),
                    quantity: 1.1,
                    subtotal: Nullable<Money>.value(Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    )),
                    taxAmount: Nullable<Money>.value(Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    )),
                    trialPeriodDays: Nullable<Int>.value(1),
                    unitAmount: Nullable<Money>.value(Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    )),
                    variantId: Nullable<String>.value("variant_id")
                )
            ],
            mailingAddressId: Nullable<String>.value("mailing_address_id"),
            memberId: Nullable<String>.value("member_id"),
            membershipId: Nullable<String>.value("membership_id"),
            memo: Nullable<String>.value("memo"),
            metadata: [
                "metadata": "metadata"
            ],
            number: "number",
            object: InvoiceObject.invoice,
            overdue: true,
            paidAt: Nullable<String>.value("paid_at"),
            paymentMethodConfiguration: Nullable<CheckoutSessionPaymentMethodConfiguration>.value(CheckoutSessionPaymentMethodConfiguration(
                disabled: [
                    "disabled",
                    "disabled"
                ],
                enabled: [
                    "enabled",
                    "enabled"
                ],
                includePlatformDefaults: true
            )),
            paymentMethodId: Nullable<String>.value("payment_method_id"),
            pdfDownloadUrl: Nullable<String>.value("pdf_download_url"),
            quote: Nullable<InvoiceQuote>.value(InvoiceQuote(
                acceptedAt: Nullable<String>.value("accepted_at"),
                amountPaid: Money(
                    amount: "amount",
                    currency: "currency",
                    decimals: 1,
                    displayDecimals: 1
                ),
                amountRemaining: Money(
                    amount: "amount",
                    currency: "currency",
                    decimals: 1,
                    displayDecimals: 1
                ),
                depositAmount: Nullable<Money>.value(Money(
                    amount: "amount",
                    currency: "currency",
                    decimals: 1,
                    displayDecimals: 1
                )),
                depositPercentage: Nullable<Double>.value(1.1),
                invoiceIds: [
                    "invoice_ids",
                    "invoice_ids"
                ],
                paymentUrl: Nullable<String>.value("payment_url"),
                sentAt: "sent_at",
                signatureUrl: Nullable<String>.value("signature_url"),
                signerEmail: Nullable<String>.value("signer_email"),
                signerName: Nullable<String>.value("signer_name")
            )),
            recipientEmails: [
                "recipient_emails",
                "recipient_emails"
            ],
            remindersEnabled: true,
            scheduledChargeAt: Nullable<String>.value("scheduled_charge_at"),
            scheduledCollectionMethod: Nullable<InvoiceScheduledCollectionMethod>.value(InvoiceScheduledCollectionMethod.chargeAutomatically),
            scheduledSendAt: Nullable<String>.value("scheduled_send_at"),
            scheduledSendError: Nullable<InvoiceScheduledSendError>.value(InvoiceScheduledSendError(
                code: "code",
                message: "message"
            )),
            sendsOnDueDate: true,
            status: InvoiceStatus.draft,
            subscriptionStartsAt: Nullable<String>.value("subscription_starts_at"),
            subtotal: Money(
                amount: "amount",
                currency: "currency",
                decimals: 1,
                displayDecimals: 1
            ),
            taxAmount: Nullable<Money>.value(Money(
                amount: "amount",
                currency: "currency",
                decimals: 1,
                displayDecimals: 1
            )),
            timeZone: "time_zone",
            total: Money(
                amount: "amount",
                currency: "currency",
                decimals: 1,
                displayDecimals: 1
            ),
            totalsStatus: InvoiceTotalsStatus.estimated,
            updatedAt: "updated_at"
        )
        let response = try await client.invoices.unschedule(
            id: "id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func void1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "account": {
                    "id": "biz_xxxxxxxxxxxxxx",
                    "title": "Shine Time Auto Detailing"
                  },
                  "account_id": "biz_xxxxxxxxxxxxxx",
                  "amount_due": {
                    "amount": "-1234.56",
                    "currency": "usd",
                    "decimals": 2,
                    "display_decimals": 2
                  },
                  "bill_to_name": "bill_to_name",
                  "billing_address": {
                    "city": "Austin",
                    "country": "US",
                    "line1": "1114 Bouldin Ave",
                    "line2": "Unit B",
                    "name": "Dana Whitfield",
                    "postal_code": "78704",
                    "state": "TX"
                  },
                  "buyer_fee_amount": {
                    "amount": "-1234.56",
                    "currency": "usd",
                    "decimals": 2,
                    "display_decimals": 2
                  },
                  "buyer_fee_percentage": 0,
                  "charge_at_subscription_start": false,
                  "checkout_link": "pay_xxxxxxxxxxxxxx.xxxxxxxxxxxxxxxx",
                  "created_at": "2026-01-01T12:00:00.000Z",
                  "customer_name": "Dana",
                  "deletable": false,
                  "discount_amount": {
                    "amount": "-1234.56",
                    "currency": "usd",
                    "decimals": 2,
                    "display_decimals": 2
                  },
                  "due_at": "due_at",
                  "email_address": "marcus@shinetime.example",
                  "id": "pay_xxxxxxxxxxxxxx",
                  "invoice_prefix": "invoice_prefix",
                  "issued_at": "2026-01-01T12:00:00.000Z",
                  "line_items": [
                    {
                      "description": "Deposit toward invoice #xxxxxxxx: $225.00 of $750.00, $525.00 left after this",
                      "discount_amount": {
                        "amount": "-1234.56",
                        "currency": "usd",
                        "decimals": 2,
                        "display_decimals": 2
                      },
                      "id": "li_xxxxxxxxxxxxxx",
                      "initial_price": {
                        "amount": "-1234.56",
                        "currency": "usd",
                        "decimals": 2,
                        "display_decimals": 2
                      },
                      "item_discount_amount": {
                        "amount": "-1234.56",
                        "currency": "usd",
                        "decimals": 2,
                        "display_decimals": 2
                      },
                      "label": "Deposit (30%)",
                      "product_id": "prod_xxxxxxxxxxxxxx",
                      "quantity": 1,
                      "subtotal": {
                        "amount": "-1234.56",
                        "currency": "usd",
                        "decimals": 2,
                        "display_decimals": 2
                      },
                      "tax_amount": {
                        "amount": "-1234.56",
                        "currency": "usd",
                        "decimals": 2,
                        "display_decimals": 2
                      },
                      "trial_period_days": 1,
                      "unit_amount": {
                        "amount": "-1234.56",
                        "currency": "usd",
                        "decimals": 2,
                        "display_decimals": 2
                      },
                      "variant_id": "plan_xxxxxxxxxxxxxx"
                    }
                  ],
                  "mailing_address_id": "mailing_address_id",
                  "member_id": "mber_xxxxxxxxxxxxxx",
                  "membership_id": "mem_xxxxxxxxxxxxxx",
                  "memo": "memo",
                  "metadata": {
                    "key": "value"
                  },
                  "number": "#xxxxxxxx",
                  "object": "invoice",
                  "overdue": false,
                  "paid_at": "paid_at",
                  "payment_method_configuration": {
                    "disabled": [
                      "card"
                    ],
                    "enabled": [
                      "card"
                    ],
                    "include_platform_defaults": true
                  },
                  "payment_method_id": "payt_xxxxxxxxxxxxxx",
                  "pdf_download_url": "https://whop.com/api/invoice_pdf/",
                  "quote": {
                    "accepted_at": "2026-01-01T12:00:00.000Z",
                    "amount_paid": {
                      "amount": "-1234.56",
                      "currency": "usd",
                      "decimals": 2,
                      "display_decimals": 2
                    },
                    "amount_remaining": {
                      "amount": "-1234.56",
                      "currency": "usd",
                      "decimals": 2,
                      "display_decimals": 2
                    },
                    "deposit_amount": {
                      "amount": "-1234.56",
                      "currency": "usd",
                      "decimals": 2,
                      "display_decimals": 2
                    },
                    "deposit_percentage": 1.1,
                    "invoice_ids": [
                      "invoice_ids"
                    ],
                    "payment_url": "payment_url",
                    "sent_at": "2026-01-01T12:00:00.000Z",
                    "signature_url": "https://whop-assets-example.s3.amazonaws.com/xxxxxxxxxxxxxxxxxxxxxxxxxxxx",
                    "signer_email": "signer_email",
                    "signer_name": "Dana Whitfield"
                  },
                  "recipient_emails": [
                    "marcus@shinetime.example"
                  ],
                  "reminders_enabled": true,
                  "scheduled_charge_at": "scheduled_charge_at",
                  "scheduled_collection_method": "charge_automatically",
                  "scheduled_send_at": "scheduled_send_at",
                  "scheduled_send_error": {
                    "code": "code",
                    "message": "message"
                  },
                  "sends_on_due_date": false,
                  "status": "draft",
                  "subscription_starts_at": "subscription_starts_at",
                  "subtotal": {
                    "amount": "-1234.56",
                    "currency": "usd",
                    "decimals": 2,
                    "display_decimals": 2
                  },
                  "tax_amount": {
                    "amount": "-1234.56",
                    "currency": "usd",
                    "decimals": 2,
                    "display_decimals": 2
                  },
                  "time_zone": "UTC",
                  "total": {
                    "amount": "-1234.56",
                    "currency": "usd",
                    "decimals": 2,
                    "display_decimals": 2
                  },
                  "totals_status": "estimated",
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
        let expectedResponse = Invoice(
            account: AccountSummary(
                id: "biz_xxxxxxxxxxxxxx",
                title: "Shine Time Auto Detailing"
            ),
            accountId: "biz_xxxxxxxxxxxxxx",
            amountDue: Money(
                amount: "-1234.56",
                currency: "usd",
                decimals: 2,
                displayDecimals: 2
            ),
            billToName: Nullable<String>.value("bill_to_name"),
            billingAddress: Nullable<PaymentAddress>.value(PaymentAddress(
                city: Nullable<String>.value("Austin"),
                country: Nullable<String>.value("US"),
                line1: Nullable<String>.value("1114 Bouldin Ave"),
                line2: Nullable<String>.value("Unit B"),
                name: Nullable<String>.value("Dana Whitfield"),
                postalCode: Nullable<String>.value("78704"),
                state: Nullable<String>.value("TX")
            )),
            buyerFeeAmount: Money(
                amount: "-1234.56",
                currency: "usd",
                decimals: 2,
                displayDecimals: 2
            ),
            buyerFeePercentage: 0,
            chargeAtSubscriptionStart: false,
            checkoutLink: Nullable<String>.value("pay_xxxxxxxxxxxxxx.xxxxxxxxxxxxxxxx"),
            createdAt: "2026-01-01T12:00:00.000Z",
            customerName: Nullable<String>.value("Dana"),
            deletable: false,
            discountAmount: Money(
                amount: "-1234.56",
                currency: "usd",
                decimals: 2,
                displayDecimals: 2
            ),
            dueAt: Nullable<String>.value("due_at"),
            emailAddress: Nullable<String>.value("marcus@shinetime.example"),
            id: "pay_xxxxxxxxxxxxxx",
            invoicePrefix: Nullable<String>.value("invoice_prefix"),
            issuedAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            lineItems: [
                InvoiceLineItem(
                    description: Nullable<String>.value("Deposit toward invoice #xxxxxxxx: $225.00 of $750.00, $525.00 left after this"),
                    discountAmount: Nullable<Money>.value(Money(
                        amount: "-1234.56",
                        currency: "usd",
                        decimals: 2,
                        displayDecimals: 2
                    )),
                    id: Nullable<String>.value("li_xxxxxxxxxxxxxx"),
                    initialPrice: Nullable<Money>.value(Money(
                        amount: "-1234.56",
                        currency: "usd",
                        decimals: 2,
                        displayDecimals: 2
                    )),
                    itemDiscountAmount: Money(
                        amount: "-1234.56",
                        currency: "usd",
                        decimals: 2,
                        displayDecimals: 2
                    ),
                    label: Nullable<String>.value("Deposit (30%)"),
                    productId: Nullable<String>.value("prod_xxxxxxxxxxxxxx"),
                    quantity: 1,
                    subtotal: Nullable<Money>.value(Money(
                        amount: "-1234.56",
                        currency: "usd",
                        decimals: 2,
                        displayDecimals: 2
                    )),
                    taxAmount: Nullable<Money>.value(Money(
                        amount: "-1234.56",
                        currency: "usd",
                        decimals: 2,
                        displayDecimals: 2
                    )),
                    trialPeriodDays: Nullable<Int>.value(1),
                    unitAmount: Nullable<Money>.value(Money(
                        amount: "-1234.56",
                        currency: "usd",
                        decimals: 2,
                        displayDecimals: 2
                    )),
                    variantId: Nullable<String>.value("plan_xxxxxxxxxxxxxx")
                )
            ],
            mailingAddressId: Nullable<String>.value("mailing_address_id"),
            memberId: Nullable<String>.value("mber_xxxxxxxxxxxxxx"),
            membershipId: Nullable<String>.value("mem_xxxxxxxxxxxxxx"),
            memo: Nullable<String>.value("memo"),
            metadata: [
                "key": "value"
            ],
            number: "#xxxxxxxx",
            object: InvoiceObject.invoice,
            overdue: false,
            paidAt: Nullable<String>.value("paid_at"),
            paymentMethodConfiguration: Nullable<CheckoutSessionPaymentMethodConfiguration>.value(CheckoutSessionPaymentMethodConfiguration(
                disabled: [
                    "card"
                ],
                enabled: [
                    "card"
                ],
                includePlatformDefaults: true
            )),
            paymentMethodId: Nullable<String>.value("payt_xxxxxxxxxxxxxx"),
            pdfDownloadUrl: Nullable<String>.value("https://whop.com/api/invoice_pdf/"),
            quote: Nullable<InvoiceQuote>.value(InvoiceQuote(
                acceptedAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
                amountPaid: Money(
                    amount: "-1234.56",
                    currency: "usd",
                    decimals: 2,
                    displayDecimals: 2
                ),
                amountRemaining: Money(
                    amount: "-1234.56",
                    currency: "usd",
                    decimals: 2,
                    displayDecimals: 2
                ),
                depositAmount: Nullable<Money>.value(Money(
                    amount: "-1234.56",
                    currency: "usd",
                    decimals: 2,
                    displayDecimals: 2
                )),
                depositPercentage: Nullable<Double>.value(1.1),
                invoiceIds: [
                    "invoice_ids"
                ],
                paymentUrl: Nullable<String>.value("payment_url"),
                sentAt: "2026-01-01T12:00:00.000Z",
                signatureUrl: Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/xxxxxxxxxxxxxxxxxxxxxxxxxxxx"),
                signerEmail: Nullable<String>.value("signer_email"),
                signerName: Nullable<String>.value("Dana Whitfield")
            )),
            recipientEmails: [
                "marcus@shinetime.example"
            ],
            remindersEnabled: true,
            scheduledChargeAt: Nullable<String>.value("scheduled_charge_at"),
            scheduledCollectionMethod: Nullable<InvoiceScheduledCollectionMethod>.value(InvoiceScheduledCollectionMethod.chargeAutomatically),
            scheduledSendAt: Nullable<String>.value("scheduled_send_at"),
            scheduledSendError: Nullable<InvoiceScheduledSendError>.value(InvoiceScheduledSendError(
                code: "code",
                message: "message"
            )),
            sendsOnDueDate: false,
            status: InvoiceStatus.draft,
            subscriptionStartsAt: Nullable<String>.value("subscription_starts_at"),
            subtotal: Money(
                amount: "-1234.56",
                currency: "usd",
                decimals: 2,
                displayDecimals: 2
            ),
            taxAmount: Nullable<Money>.value(Money(
                amount: "-1234.56",
                currency: "usd",
                decimals: 2,
                displayDecimals: 2
            )),
            timeZone: "UTC",
            total: Money(
                amount: "-1234.56",
                currency: "usd",
                decimals: 2,
                displayDecimals: 2
            ),
            totalsStatus: InvoiceTotalsStatus.estimated,
            updatedAt: "2026-01-01T12:00:00.000Z"
        )
        let response = try await client.invoices.void(
            id: "id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func void2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "account": {
                    "id": "id",
                    "title": "title"
                  },
                  "account_id": "account_id",
                  "amount_due": {
                    "amount": "amount",
                    "currency": "currency",
                    "decimals": 1,
                    "display_decimals": 1
                  },
                  "bill_to_name": "bill_to_name",
                  "billing_address": {
                    "city": "city",
                    "country": "country",
                    "line1": "line1",
                    "line2": "line2",
                    "name": "name",
                    "postal_code": "postal_code",
                    "state": "state"
                  },
                  "buyer_fee_amount": {
                    "amount": "amount",
                    "currency": "currency",
                    "decimals": 1,
                    "display_decimals": 1
                  },
                  "buyer_fee_percentage": 1.1,
                  "charge_at_subscription_start": true,
                  "checkout_link": "checkout_link",
                  "created_at": "created_at",
                  "customer_name": "customer_name",
                  "deletable": true,
                  "discount_amount": {
                    "amount": "amount",
                    "currency": "currency",
                    "decimals": 1,
                    "display_decimals": 1
                  },
                  "due_at": "due_at",
                  "email_address": "email_address",
                  "id": "id",
                  "invoice_prefix": "invoice_prefix",
                  "issued_at": "issued_at",
                  "line_items": [
                    {
                      "description": "description",
                      "discount_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "id": "id",
                      "initial_price": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "item_discount_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "label": "label",
                      "product_id": "product_id",
                      "quantity": 1.1,
                      "subtotal": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "tax_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "trial_period_days": 1,
                      "unit_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "variant_id": "variant_id"
                    },
                    {
                      "description": "description",
                      "discount_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "id": "id",
                      "initial_price": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "item_discount_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "label": "label",
                      "product_id": "product_id",
                      "quantity": 1.1,
                      "subtotal": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "tax_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "trial_period_days": 1,
                      "unit_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "variant_id": "variant_id"
                    }
                  ],
                  "mailing_address_id": "mailing_address_id",
                  "member_id": "member_id",
                  "membership_id": "membership_id",
                  "memo": "memo",
                  "metadata": {
                    "metadata": "metadata"
                  },
                  "number": "number",
                  "object": "invoice",
                  "overdue": true,
                  "paid_at": "paid_at",
                  "payment_method_configuration": {
                    "disabled": [
                      "disabled",
                      "disabled"
                    ],
                    "enabled": [
                      "enabled",
                      "enabled"
                    ],
                    "include_platform_defaults": true
                  },
                  "payment_method_id": "payment_method_id",
                  "pdf_download_url": "pdf_download_url",
                  "quote": {
                    "accepted_at": "accepted_at",
                    "amount_paid": {
                      "amount": "amount",
                      "currency": "currency",
                      "decimals": 1,
                      "display_decimals": 1
                    },
                    "amount_remaining": {
                      "amount": "amount",
                      "currency": "currency",
                      "decimals": 1,
                      "display_decimals": 1
                    },
                    "deposit_amount": {
                      "amount": "amount",
                      "currency": "currency",
                      "decimals": 1,
                      "display_decimals": 1
                    },
                    "deposit_percentage": 1.1,
                    "invoice_ids": [
                      "invoice_ids",
                      "invoice_ids"
                    ],
                    "payment_url": "payment_url",
                    "sent_at": "sent_at",
                    "signature_url": "signature_url",
                    "signer_email": "signer_email",
                    "signer_name": "signer_name"
                  },
                  "recipient_emails": [
                    "recipient_emails",
                    "recipient_emails"
                  ],
                  "reminders_enabled": true,
                  "scheduled_charge_at": "scheduled_charge_at",
                  "scheduled_collection_method": "charge_automatically",
                  "scheduled_send_at": "scheduled_send_at",
                  "scheduled_send_error": {
                    "code": "code",
                    "message": "message"
                  },
                  "sends_on_due_date": true,
                  "status": "draft",
                  "subscription_starts_at": "subscription_starts_at",
                  "subtotal": {
                    "amount": "amount",
                    "currency": "currency",
                    "decimals": 1,
                    "display_decimals": 1
                  },
                  "tax_amount": {
                    "amount": "amount",
                    "currency": "currency",
                    "decimals": 1,
                    "display_decimals": 1
                  },
                  "time_zone": "time_zone",
                  "total": {
                    "amount": "amount",
                    "currency": "currency",
                    "decimals": 1,
                    "display_decimals": 1
                  },
                  "totals_status": "estimated",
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
        let expectedResponse = Invoice(
            account: AccountSummary(
                id: "id",
                title: "title"
            ),
            accountId: "account_id",
            amountDue: Money(
                amount: "amount",
                currency: "currency",
                decimals: 1,
                displayDecimals: 1
            ),
            billToName: Nullable<String>.value("bill_to_name"),
            billingAddress: Nullable<PaymentAddress>.value(PaymentAddress(
                city: Nullable<String>.value("city"),
                country: Nullable<String>.value("country"),
                line1: Nullable<String>.value("line1"),
                line2: Nullable<String>.value("line2"),
                name: Nullable<String>.value("name"),
                postalCode: Nullable<String>.value("postal_code"),
                state: Nullable<String>.value("state")
            )),
            buyerFeeAmount: Money(
                amount: "amount",
                currency: "currency",
                decimals: 1,
                displayDecimals: 1
            ),
            buyerFeePercentage: 1.1,
            chargeAtSubscriptionStart: true,
            checkoutLink: Nullable<String>.value("checkout_link"),
            createdAt: "created_at",
            customerName: Nullable<String>.value("customer_name"),
            deletable: true,
            discountAmount: Money(
                amount: "amount",
                currency: "currency",
                decimals: 1,
                displayDecimals: 1
            ),
            dueAt: Nullable<String>.value("due_at"),
            emailAddress: Nullable<String>.value("email_address"),
            id: "id",
            invoicePrefix: Nullable<String>.value("invoice_prefix"),
            issuedAt: Nullable<String>.value("issued_at"),
            lineItems: [
                InvoiceLineItem(
                    description: Nullable<String>.value("description"),
                    discountAmount: Nullable<Money>.value(Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    )),
                    id: Nullable<String>.value("id"),
                    initialPrice: Nullable<Money>.value(Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    )),
                    itemDiscountAmount: Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    ),
                    label: Nullable<String>.value("label"),
                    productId: Nullable<String>.value("product_id"),
                    quantity: 1.1,
                    subtotal: Nullable<Money>.value(Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    )),
                    taxAmount: Nullable<Money>.value(Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    )),
                    trialPeriodDays: Nullable<Int>.value(1),
                    unitAmount: Nullable<Money>.value(Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    )),
                    variantId: Nullable<String>.value("variant_id")
                ),
                InvoiceLineItem(
                    description: Nullable<String>.value("description"),
                    discountAmount: Nullable<Money>.value(Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    )),
                    id: Nullable<String>.value("id"),
                    initialPrice: Nullable<Money>.value(Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    )),
                    itemDiscountAmount: Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    ),
                    label: Nullable<String>.value("label"),
                    productId: Nullable<String>.value("product_id"),
                    quantity: 1.1,
                    subtotal: Nullable<Money>.value(Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    )),
                    taxAmount: Nullable<Money>.value(Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    )),
                    trialPeriodDays: Nullable<Int>.value(1),
                    unitAmount: Nullable<Money>.value(Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    )),
                    variantId: Nullable<String>.value("variant_id")
                )
            ],
            mailingAddressId: Nullable<String>.value("mailing_address_id"),
            memberId: Nullable<String>.value("member_id"),
            membershipId: Nullable<String>.value("membership_id"),
            memo: Nullable<String>.value("memo"),
            metadata: [
                "metadata": "metadata"
            ],
            number: "number",
            object: InvoiceObject.invoice,
            overdue: true,
            paidAt: Nullable<String>.value("paid_at"),
            paymentMethodConfiguration: Nullable<CheckoutSessionPaymentMethodConfiguration>.value(CheckoutSessionPaymentMethodConfiguration(
                disabled: [
                    "disabled",
                    "disabled"
                ],
                enabled: [
                    "enabled",
                    "enabled"
                ],
                includePlatformDefaults: true
            )),
            paymentMethodId: Nullable<String>.value("payment_method_id"),
            pdfDownloadUrl: Nullable<String>.value("pdf_download_url"),
            quote: Nullable<InvoiceQuote>.value(InvoiceQuote(
                acceptedAt: Nullable<String>.value("accepted_at"),
                amountPaid: Money(
                    amount: "amount",
                    currency: "currency",
                    decimals: 1,
                    displayDecimals: 1
                ),
                amountRemaining: Money(
                    amount: "amount",
                    currency: "currency",
                    decimals: 1,
                    displayDecimals: 1
                ),
                depositAmount: Nullable<Money>.value(Money(
                    amount: "amount",
                    currency: "currency",
                    decimals: 1,
                    displayDecimals: 1
                )),
                depositPercentage: Nullable<Double>.value(1.1),
                invoiceIds: [
                    "invoice_ids",
                    "invoice_ids"
                ],
                paymentUrl: Nullable<String>.value("payment_url"),
                sentAt: "sent_at",
                signatureUrl: Nullable<String>.value("signature_url"),
                signerEmail: Nullable<String>.value("signer_email"),
                signerName: Nullable<String>.value("signer_name")
            )),
            recipientEmails: [
                "recipient_emails",
                "recipient_emails"
            ],
            remindersEnabled: true,
            scheduledChargeAt: Nullable<String>.value("scheduled_charge_at"),
            scheduledCollectionMethod: Nullable<InvoiceScheduledCollectionMethod>.value(InvoiceScheduledCollectionMethod.chargeAutomatically),
            scheduledSendAt: Nullable<String>.value("scheduled_send_at"),
            scheduledSendError: Nullable<InvoiceScheduledSendError>.value(InvoiceScheduledSendError(
                code: "code",
                message: "message"
            )),
            sendsOnDueDate: true,
            status: InvoiceStatus.draft,
            subscriptionStartsAt: Nullable<String>.value("subscription_starts_at"),
            subtotal: Money(
                amount: "amount",
                currency: "currency",
                decimals: 1,
                displayDecimals: 1
            ),
            taxAmount: Nullable<Money>.value(Money(
                amount: "amount",
                currency: "currency",
                decimals: 1,
                displayDecimals: 1
            )),
            timeZone: "time_zone",
            total: Money(
                amount: "amount",
                currency: "currency",
                decimals: 1,
                displayDecimals: 1
            ),
            totalsStatus: InvoiceTotalsStatus.estimated,
            updatedAt: "updated_at"
        )
        let response = try await client.invoices.void(
            id: "id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }
}
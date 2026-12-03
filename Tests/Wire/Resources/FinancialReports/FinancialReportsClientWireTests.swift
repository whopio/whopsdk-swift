import Foundation
import Testing
import WhopSDK

@Suite("FinancialReportsClient Wire Tests") struct FinancialReportsClientWireTests {
    @Test func retrieve1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "balances": [
                    {
                      "balance": "main",
                      "closing_balance": {
                        "amount": "-1234.56",
                        "currency": "usd",
                        "decimals": 2,
                        "display_decimals": 2
                      },
                      "closing_units": {
                        "amount": "-1234.56",
                        "currency": "usd",
                        "decimals": 2,
                        "display_decimals": 2
                      },
                      "currency": "usd",
                      "movements": [
                        {
                          "amount": {
                            "amount": "-1234.56",
                            "currency": "usd",
                            "decimals": 2,
                            "display_decimals": 2
                          },
                          "counterpart_balance": null,
                          "line_category": "payment_gross",
                          "units": {
                            "amount": "-1234.56",
                            "currency": "usd",
                            "decimals": 2,
                            "display_decimals": 2
                          }
                        }
                      ],
                      "opening_balance": {
                        "amount": "-1234.56",
                        "currency": "usd",
                        "decimals": 2,
                        "display_decimals": 2
                      },
                      "opening_units": {
                        "amount": "-1234.56",
                        "currency": "usd",
                        "decimals": 2,
                        "display_decimals": 2
                      }
                    }
                  ],
                  "beginning_balance": 11480.02,
                  "currencies": [
                    "usd"
                  ],
                  "ending_balance": 23750.55,
                  "fx_excluded_currencies": [
                    "ngn"
                  ],
                  "payment_fee_breakdown": [
                    {
                      "amount": {
                        "amount": "-1234.56",
                        "currency": "usd",
                        "decimals": 2,
                        "display_decimals": 2
                      },
                      "category": "app_store_payments",
                      "payment_method": "payment_method",
                      "period": "period"
                    }
                  ],
                  "report_type": "balance_summary",
                  "rows": [
                    {
                      "account_ik_path": "assets/wallets/wallet/available",
                      "account_name": "Available balance",
                      "account_type": "asset",
                      "amount": 23750.55,
                      "grouping": "advertising",
                      "line_category": "accelerated_settlement_fee",
                      "line_count": 214,
                      "period": "2026-05",
                      "profit_and_loss_section": "revenue"
                    }
                  ],
                  "savings": {
                    "closing_share_price": "1.012456",
                    "closing_shares": "595059.289957",
                    "opening_share_price": "1.006773",
                    "opening_shares": "447636.747365",
                    "shares_swapped_in": "840474.554687",
                    "shares_swapped_out": "693052.012095",
                    "value_swapped_in": {
                      "amount": "-1234.56",
                      "currency": "usd",
                      "decimals": 2,
                      "display_decimals": 2
                    },
                    "value_swapped_out": {
                      "amount": "-1234.56",
                      "currency": "usd",
                      "decimals": 2,
                      "display_decimals": 2
                    }
                  },
                  "total": 23750.55
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = RetrieveFinancialReportsResponse(
            balances: Optional([
                RetrieveFinancialReportsResponseBalancesItem(
                    balance: RetrieveFinancialReportsResponseBalancesItemBalance.main,
                    closingBalance: Money(
                        amount: "-1234.56",
                        currency: "usd",
                        decimals: 2,
                        displayDecimals: 2
                    ),
                    closingUnits: Money(
                        amount: "-1234.56",
                        currency: "usd",
                        decimals: 2,
                        displayDecimals: 2
                    ),
                    currency: "usd",
                    movements: [
                        RetrieveFinancialReportsResponseBalancesItemMovementsItem(
                            amount: Money(
                                amount: "-1234.56",
                                currency: "usd",
                                decimals: 2,
                                displayDecimals: 2
                            ),
                            counterpartBalance: .null,
                            lineCategory: "payment_gross",
                            units: Money(
                                amount: "-1234.56",
                                currency: "usd",
                                decimals: 2,
                                displayDecimals: 2
                            )
                        )
                    ],
                    openingBalance: Money(
                        amount: "-1234.56",
                        currency: "usd",
                        decimals: 2,
                        displayDecimals: 2
                    ),
                    openingUnits: Money(
                        amount: "-1234.56",
                        currency: "usd",
                        decimals: 2,
                        displayDecimals: 2
                    )
                )
            ]),
            beginningBalance: Optional(Nullable<Double>.value(11480.02)),
            currencies: Optional([
                "usd"
            ]),
            endingBalance: Optional(Nullable<Double>.value(23750.55)),
            fxExcludedCurrencies: Optional([
                "ngn"
            ]),
            paymentFeeBreakdown: Optional([
                RetrieveFinancialReportsResponsePaymentFeeBreakdownItem(
                    amount: Money(
                        amount: "-1234.56",
                        currency: "usd",
                        decimals: 2,
                        displayDecimals: 2
                    ),
                    category: RetrieveFinancialReportsResponsePaymentFeeBreakdownItemCategory.appStorePayments,
                    paymentMethod: "payment_method",
                    period: "period"
                )
            ]),
            reportType: RetrieveFinancialReportsResponseReportType.balanceSummary,
            rows: [
                RetrieveFinancialReportsResponseRowsItem(
                    accountIkPath: Optional(Nullable<String>.value("assets/wallets/wallet/available")),
                    accountName: Optional(Nullable<String>.value("Available balance")),
                    accountType: Optional(Nullable<String>.value("asset")),
                    amount: 23750.55,
                    grouping: RetrieveFinancialReportsResponseRowsItemGrouping.advertising,
                    lineCategory: RetrieveFinancialReportsResponseRowsItemLineCategory.acceleratedSettlementFee,
                    lineCount: Optional(Nullable<Int>.value(214)),
                    period: "2026-05",
                    profitAndLossSection: Optional(Nullable<RetrieveFinancialReportsResponseRowsItemProfitAndLossSection>.value(RetrieveFinancialReportsResponseRowsItemProfitAndLossSection.revenue))
                )
            ],
            savings: Optional(RetrieveFinancialReportsResponseSavings(
                closingSharePrice: Nullable<String>.value("1.012456"),
                closingShares: "595059.289957",
                openingSharePrice: Nullable<String>.value("1.006773"),
                openingShares: "447636.747365",
                sharesSwappedIn: "840474.554687",
                sharesSwappedOut: "693052.012095",
                valueSwappedIn: Money(
                    amount: "-1234.56",
                    currency: "usd",
                    decimals: 2,
                    displayDecimals: 2
                ),
                valueSwappedOut: Money(
                    amount: "-1234.56",
                    currency: "usd",
                    decimals: 2,
                    displayDecimals: 2
                )
            )),
            total: 23750.55
        )
        let response = try await client.financialReports.retrieve(
            accountId: "account_id",
            reportType: .balanceSummary,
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
                  "balances": [
                    {
                      "balance": "main",
                      "closing_balance": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "closing_units": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "currency": "currency",
                      "movements": [
                        {
                          "amount": {
                            "amount": "amount",
                            "currency": "currency",
                            "decimals": 1,
                            "display_decimals": 1
                          },
                          "counterpart_balance": "main",
                          "line_category": "line_category",
                          "units": {
                            "amount": "amount",
                            "currency": "currency",
                            "decimals": 1,
                            "display_decimals": 1
                          }
                        },
                        {
                          "amount": {
                            "amount": "amount",
                            "currency": "currency",
                            "decimals": 1,
                            "display_decimals": 1
                          },
                          "counterpart_balance": "main",
                          "line_category": "line_category",
                          "units": {
                            "amount": "amount",
                            "currency": "currency",
                            "decimals": 1,
                            "display_decimals": 1
                          }
                        }
                      ],
                      "opening_balance": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "opening_units": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      }
                    },
                    {
                      "balance": "main",
                      "closing_balance": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "closing_units": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "currency": "currency",
                      "movements": [
                        {
                          "amount": {
                            "amount": "amount",
                            "currency": "currency",
                            "decimals": 1,
                            "display_decimals": 1
                          },
                          "counterpart_balance": "main",
                          "line_category": "line_category",
                          "units": {
                            "amount": "amount",
                            "currency": "currency",
                            "decimals": 1,
                            "display_decimals": 1
                          }
                        },
                        {
                          "amount": {
                            "amount": "amount",
                            "currency": "currency",
                            "decimals": 1,
                            "display_decimals": 1
                          },
                          "counterpart_balance": "main",
                          "line_category": "line_category",
                          "units": {
                            "amount": "amount",
                            "currency": "currency",
                            "decimals": 1,
                            "display_decimals": 1
                          }
                        }
                      ],
                      "opening_balance": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "opening_units": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      }
                    }
                  ],
                  "beginning_balance": 1.1,
                  "currencies": [
                    "currencies",
                    "currencies"
                  ],
                  "ending_balance": 1.1,
                  "fx_excluded_currencies": [
                    "fx_excluded_currencies",
                    "fx_excluded_currencies"
                  ],
                  "payment_fee_breakdown": [
                    {
                      "amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "category": "app_store_payments",
                      "payment_method": "payment_method",
                      "period": "period"
                    },
                    {
                      "amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "category": "app_store_payments",
                      "payment_method": "payment_method",
                      "period": "period"
                    }
                  ],
                  "report_type": "balance_summary",
                  "rows": [
                    {
                      "account_ik_path": "account_ik_path",
                      "account_name": "account_name",
                      "account_type": "account_type",
                      "amount": 1.1,
                      "grouping": "advertising",
                      "line_category": "accelerated_settlement_fee",
                      "line_count": 1,
                      "period": "period",
                      "profit_and_loss_section": "revenue"
                    },
                    {
                      "account_ik_path": "account_ik_path",
                      "account_name": "account_name",
                      "account_type": "account_type",
                      "amount": 1.1,
                      "grouping": "advertising",
                      "line_category": "accelerated_settlement_fee",
                      "line_count": 1,
                      "period": "period",
                      "profit_and_loss_section": "revenue"
                    }
                  ],
                  "savings": {
                    "closing_share_price": "closing_share_price",
                    "closing_shares": "closing_shares",
                    "opening_share_price": "opening_share_price",
                    "opening_shares": "opening_shares",
                    "shares_swapped_in": "shares_swapped_in",
                    "shares_swapped_out": "shares_swapped_out",
                    "value_swapped_in": {
                      "amount": "amount",
                      "currency": "currency",
                      "decimals": 1,
                      "display_decimals": 1
                    },
                    "value_swapped_out": {
                      "amount": "amount",
                      "currency": "currency",
                      "decimals": 1,
                      "display_decimals": 1
                    }
                  },
                  "total": 1.1
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = RetrieveFinancialReportsResponse(
            balances: Optional([
                RetrieveFinancialReportsResponseBalancesItem(
                    balance: RetrieveFinancialReportsResponseBalancesItemBalance.main,
                    closingBalance: Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    ),
                    closingUnits: Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    ),
                    currency: "currency",
                    movements: [
                        RetrieveFinancialReportsResponseBalancesItemMovementsItem(
                            amount: Money(
                                amount: "amount",
                                currency: "currency",
                                decimals: 1,
                                displayDecimals: 1
                            ),
                            counterpartBalance: Nullable<RetrieveFinancialReportsResponseBalancesItemMovementsItemCounterpartBalance>.value(RetrieveFinancialReportsResponseBalancesItemMovementsItemCounterpartBalance.main),
                            lineCategory: "line_category",
                            units: Money(
                                amount: "amount",
                                currency: "currency",
                                decimals: 1,
                                displayDecimals: 1
                            )
                        ),
                        RetrieveFinancialReportsResponseBalancesItemMovementsItem(
                            amount: Money(
                                amount: "amount",
                                currency: "currency",
                                decimals: 1,
                                displayDecimals: 1
                            ),
                            counterpartBalance: Nullable<RetrieveFinancialReportsResponseBalancesItemMovementsItemCounterpartBalance>.value(RetrieveFinancialReportsResponseBalancesItemMovementsItemCounterpartBalance.main),
                            lineCategory: "line_category",
                            units: Money(
                                amount: "amount",
                                currency: "currency",
                                decimals: 1,
                                displayDecimals: 1
                            )
                        )
                    ],
                    openingBalance: Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    ),
                    openingUnits: Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    )
                ),
                RetrieveFinancialReportsResponseBalancesItem(
                    balance: RetrieveFinancialReportsResponseBalancesItemBalance.main,
                    closingBalance: Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    ),
                    closingUnits: Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    ),
                    currency: "currency",
                    movements: [
                        RetrieveFinancialReportsResponseBalancesItemMovementsItem(
                            amount: Money(
                                amount: "amount",
                                currency: "currency",
                                decimals: 1,
                                displayDecimals: 1
                            ),
                            counterpartBalance: Nullable<RetrieveFinancialReportsResponseBalancesItemMovementsItemCounterpartBalance>.value(RetrieveFinancialReportsResponseBalancesItemMovementsItemCounterpartBalance.main),
                            lineCategory: "line_category",
                            units: Money(
                                amount: "amount",
                                currency: "currency",
                                decimals: 1,
                                displayDecimals: 1
                            )
                        ),
                        RetrieveFinancialReportsResponseBalancesItemMovementsItem(
                            amount: Money(
                                amount: "amount",
                                currency: "currency",
                                decimals: 1,
                                displayDecimals: 1
                            ),
                            counterpartBalance: Nullable<RetrieveFinancialReportsResponseBalancesItemMovementsItemCounterpartBalance>.value(RetrieveFinancialReportsResponseBalancesItemMovementsItemCounterpartBalance.main),
                            lineCategory: "line_category",
                            units: Money(
                                amount: "amount",
                                currency: "currency",
                                decimals: 1,
                                displayDecimals: 1
                            )
                        )
                    ],
                    openingBalance: Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    ),
                    openingUnits: Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    )
                )
            ]),
            beginningBalance: Optional(Nullable<Double>.value(1.1)),
            currencies: Optional([
                "currencies",
                "currencies"
            ]),
            endingBalance: Optional(Nullable<Double>.value(1.1)),
            fxExcludedCurrencies: Optional([
                "fx_excluded_currencies",
                "fx_excluded_currencies"
            ]),
            paymentFeeBreakdown: Optional([
                RetrieveFinancialReportsResponsePaymentFeeBreakdownItem(
                    amount: Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    ),
                    category: RetrieveFinancialReportsResponsePaymentFeeBreakdownItemCategory.appStorePayments,
                    paymentMethod: "payment_method",
                    period: "period"
                ),
                RetrieveFinancialReportsResponsePaymentFeeBreakdownItem(
                    amount: Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    ),
                    category: RetrieveFinancialReportsResponsePaymentFeeBreakdownItemCategory.appStorePayments,
                    paymentMethod: "payment_method",
                    period: "period"
                )
            ]),
            reportType: RetrieveFinancialReportsResponseReportType.balanceSummary,
            rows: [
                RetrieveFinancialReportsResponseRowsItem(
                    accountIkPath: Optional(Nullable<String>.value("account_ik_path")),
                    accountName: Optional(Nullable<String>.value("account_name")),
                    accountType: Optional(Nullable<String>.value("account_type")),
                    amount: 1.1,
                    grouping: RetrieveFinancialReportsResponseRowsItemGrouping.advertising,
                    lineCategory: RetrieveFinancialReportsResponseRowsItemLineCategory.acceleratedSettlementFee,
                    lineCount: Optional(Nullable<Int>.value(1)),
                    period: "period",
                    profitAndLossSection: Optional(Nullable<RetrieveFinancialReportsResponseRowsItemProfitAndLossSection>.value(RetrieveFinancialReportsResponseRowsItemProfitAndLossSection.revenue))
                ),
                RetrieveFinancialReportsResponseRowsItem(
                    accountIkPath: Optional(Nullable<String>.value("account_ik_path")),
                    accountName: Optional(Nullable<String>.value("account_name")),
                    accountType: Optional(Nullable<String>.value("account_type")),
                    amount: 1.1,
                    grouping: RetrieveFinancialReportsResponseRowsItemGrouping.advertising,
                    lineCategory: RetrieveFinancialReportsResponseRowsItemLineCategory.acceleratedSettlementFee,
                    lineCount: Optional(Nullable<Int>.value(1)),
                    period: "period",
                    profitAndLossSection: Optional(Nullable<RetrieveFinancialReportsResponseRowsItemProfitAndLossSection>.value(RetrieveFinancialReportsResponseRowsItemProfitAndLossSection.revenue))
                )
            ],
            savings: Optional(RetrieveFinancialReportsResponseSavings(
                closingSharePrice: Nullable<String>.value("closing_share_price"),
                closingShares: "closing_shares",
                openingSharePrice: Nullable<String>.value("opening_share_price"),
                openingShares: "opening_shares",
                sharesSwappedIn: "shares_swapped_in",
                sharesSwappedOut: "shares_swapped_out",
                valueSwappedIn: Money(
                    amount: "amount",
                    currency: "currency",
                    decimals: 1,
                    displayDecimals: 1
                ),
                valueSwappedOut: Money(
                    amount: "amount",
                    currency: "currency",
                    decimals: 1,
                    displayDecimals: 1
                )
            )),
            total: 1.1
        )
        let response = try await client.financialReports.retrieve(
            accountId: "account_id",
            reportType: .balanceSummary,
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }
}
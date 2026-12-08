import Foundation
import Testing
import WhopSDK

@Suite("StatsClient Wire Tests") struct StatsClientWireTests {
    @Test func list1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "data": [
                    {
                      "aggregations": [
                        "sum"
                      ],
                      "cohort_anchors": [
                        {
                          "anchor": "first_network_volume_usd",
                          "intervals": [
                            "week"
                          ],
                          "is_overlapping": false,
                          "mode": "global",
                          "one_value_properties": [
                            "one_value_properties"
                          ],
                          "properties": [
                            "daily_budget_band"
                          ]
                        }
                      ],
                      "cumulative_windows": [
                        "cumulative_windows"
                      ],
                      "description": "Whop's gross profit in US dollars, from the ledger. It is Whop's income less its costs, without FX gains and losses. A cost counts when its payment settles, so the last few days are too high until their costs count. With mode=global, across Whop. With mode=partners and account_id, of the businesses that the team of that partner organization referred. It counts each referred business from the UTC day the organization first referred it, also after the referral expires.",
                      "intervals": [
                        "week"
                      ],
                      "is_live": true,
                      "key": "gross_profit_usd",
                      "mode_params": [
                        {
                          "mode": "global",
                          "params": [
                            "account_id"
                          ]
                        }
                      ],
                      "modes": [
                        "global"
                      ],
                      "properties": [
                        {
                          "breakdown_modes": [
                            "global"
                          ],
                          "description": "Business that the figures came from, prefixed `biz_`. Figures of users, and figures that came from no business, have no account.",
                          "key": "account",
                          "modes": [
                            "global"
                          ]
                        }
                      ],
                      "unit": "count"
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
        let expectedResponse = ListStatsResponse(
            data: [
                ListStatsResponseDataItem(
                    aggregations: [
                        ListStatsResponseDataItemAggregationsItem.sum
                    ],
                    cohortAnchors: [
                        ListStatsResponseDataItemCohortAnchorsItem(
                            anchor: "first_network_volume_usd",
                            intervals: [
                                "week"
                            ],
                            isOverlapping: false,
                            mode: ListStatsResponseDataItemCohortAnchorsItemMode.global,
                            oneValueProperties: [
                                "one_value_properties"
                            ],
                            properties: [
                                "daily_budget_band"
                            ]
                        )
                    ],
                    cumulativeWindows: [
                        "cumulative_windows"
                    ],
                    description: Nullable<String>.value("Whop's gross profit in US dollars, from the ledger. It is Whop's income less its costs, without FX gains and losses. A cost counts when its payment settles, so the last few days are too high until their costs count. With mode=global, across Whop. With mode=partners and account_id, of the businesses that the team of that partner organization referred. It counts each referred business from the UTC day the organization first referred it, also after the referral expires."),
                    intervals: [
                        "week"
                    ],
                    isLive: true,
                    key: "gross_profit_usd",
                    modeParams: [
                        ListStatsResponseDataItemModeParamsItem(
                            mode: ListStatsResponseDataItemModeParamsItemMode.global,
                            params: [
                                ListStatsResponseDataItemModeParamsItemParamsItem.accountId
                            ]
                        )
                    ],
                    modes: [
                        "global"
                    ],
                    properties: [
                        ListStatsResponseDataItemPropertiesItem(
                            breakdownModes: [
                                "global"
                            ],
                            description: Nullable<String>.value("Business that the figures came from, prefixed `biz_`. Figures of users, and figures that came from no business, have no account."),
                            key: "account",
                            modes: [
                                "global"
                            ]
                        )
                    ],
                    unit: ListStatsResponseDataItemUnit.count
                )
            ]
        )
        let response = try await client.stats.list(requestOptions: RequestOptions(additionalHeaders: stub.headers))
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
                      "aggregations": [
                        "sum",
                        "sum"
                      ],
                      "cohort_anchors": [
                        {
                          "anchor": "anchor",
                          "intervals": [
                            "intervals",
                            "intervals"
                          ],
                          "is_overlapping": true,
                          "mode": "global",
                          "one_value_properties": [
                            "one_value_properties",
                            "one_value_properties"
                          ],
                          "properties": [
                            "properties",
                            "properties"
                          ]
                        },
                        {
                          "anchor": "anchor",
                          "intervals": [
                            "intervals",
                            "intervals"
                          ],
                          "is_overlapping": true,
                          "mode": "global",
                          "one_value_properties": [
                            "one_value_properties",
                            "one_value_properties"
                          ],
                          "properties": [
                            "properties",
                            "properties"
                          ]
                        }
                      ],
                      "cumulative_windows": [
                        "cumulative_windows",
                        "cumulative_windows"
                      ],
                      "description": "description",
                      "intervals": [
                        "intervals",
                        "intervals"
                      ],
                      "is_live": true,
                      "key": "key",
                      "mode_params": [
                        {
                          "mode": "global",
                          "params": [
                            "account_id",
                            "account_id"
                          ]
                        },
                        {
                          "mode": "global",
                          "params": [
                            "account_id",
                            "account_id"
                          ]
                        }
                      ],
                      "modes": [
                        "modes",
                        "modes"
                      ],
                      "properties": [
                        {
                          "breakdown_modes": [
                            "breakdown_modes",
                            "breakdown_modes"
                          ],
                          "description": "description",
                          "key": "key",
                          "modes": [
                            "modes",
                            "modes"
                          ]
                        },
                        {
                          "breakdown_modes": [
                            "breakdown_modes",
                            "breakdown_modes"
                          ],
                          "description": "description",
                          "key": "key",
                          "modes": [
                            "modes",
                            "modes"
                          ]
                        }
                      ],
                      "unit": "count"
                    },
                    {
                      "aggregations": [
                        "sum",
                        "sum"
                      ],
                      "cohort_anchors": [
                        {
                          "anchor": "anchor",
                          "intervals": [
                            "intervals",
                            "intervals"
                          ],
                          "is_overlapping": true,
                          "mode": "global",
                          "one_value_properties": [
                            "one_value_properties",
                            "one_value_properties"
                          ],
                          "properties": [
                            "properties",
                            "properties"
                          ]
                        },
                        {
                          "anchor": "anchor",
                          "intervals": [
                            "intervals",
                            "intervals"
                          ],
                          "is_overlapping": true,
                          "mode": "global",
                          "one_value_properties": [
                            "one_value_properties",
                            "one_value_properties"
                          ],
                          "properties": [
                            "properties",
                            "properties"
                          ]
                        }
                      ],
                      "cumulative_windows": [
                        "cumulative_windows",
                        "cumulative_windows"
                      ],
                      "description": "description",
                      "intervals": [
                        "intervals",
                        "intervals"
                      ],
                      "is_live": true,
                      "key": "key",
                      "mode_params": [
                        {
                          "mode": "global",
                          "params": [
                            "account_id",
                            "account_id"
                          ]
                        },
                        {
                          "mode": "global",
                          "params": [
                            "account_id",
                            "account_id"
                          ]
                        }
                      ],
                      "modes": [
                        "modes",
                        "modes"
                      ],
                      "properties": [
                        {
                          "breakdown_modes": [
                            "breakdown_modes",
                            "breakdown_modes"
                          ],
                          "description": "description",
                          "key": "key",
                          "modes": [
                            "modes",
                            "modes"
                          ]
                        },
                        {
                          "breakdown_modes": [
                            "breakdown_modes",
                            "breakdown_modes"
                          ],
                          "description": "description",
                          "key": "key",
                          "modes": [
                            "modes",
                            "modes"
                          ]
                        }
                      ],
                      "unit": "count"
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
        let expectedResponse = ListStatsResponse(
            data: [
                ListStatsResponseDataItem(
                    aggregations: [
                        ListStatsResponseDataItemAggregationsItem.sum,
                        ListStatsResponseDataItemAggregationsItem.sum
                    ],
                    cohortAnchors: [
                        ListStatsResponseDataItemCohortAnchorsItem(
                            anchor: "anchor",
                            intervals: [
                                "intervals",
                                "intervals"
                            ],
                            isOverlapping: true,
                            mode: ListStatsResponseDataItemCohortAnchorsItemMode.global,
                            oneValueProperties: [
                                "one_value_properties",
                                "one_value_properties"
                            ],
                            properties: [
                                "properties",
                                "properties"
                            ]
                        ),
                        ListStatsResponseDataItemCohortAnchorsItem(
                            anchor: "anchor",
                            intervals: [
                                "intervals",
                                "intervals"
                            ],
                            isOverlapping: true,
                            mode: ListStatsResponseDataItemCohortAnchorsItemMode.global,
                            oneValueProperties: [
                                "one_value_properties",
                                "one_value_properties"
                            ],
                            properties: [
                                "properties",
                                "properties"
                            ]
                        )
                    ],
                    cumulativeWindows: [
                        "cumulative_windows",
                        "cumulative_windows"
                    ],
                    description: Nullable<String>.value("description"),
                    intervals: [
                        "intervals",
                        "intervals"
                    ],
                    isLive: true,
                    key: "key",
                    modeParams: [
                        ListStatsResponseDataItemModeParamsItem(
                            mode: ListStatsResponseDataItemModeParamsItemMode.global,
                            params: [
                                ListStatsResponseDataItemModeParamsItemParamsItem.accountId,
                                ListStatsResponseDataItemModeParamsItemParamsItem.accountId
                            ]
                        ),
                        ListStatsResponseDataItemModeParamsItem(
                            mode: ListStatsResponseDataItemModeParamsItemMode.global,
                            params: [
                                ListStatsResponseDataItemModeParamsItemParamsItem.accountId,
                                ListStatsResponseDataItemModeParamsItemParamsItem.accountId
                            ]
                        )
                    ],
                    modes: [
                        "modes",
                        "modes"
                    ],
                    properties: [
                        ListStatsResponseDataItemPropertiesItem(
                            breakdownModes: [
                                "breakdown_modes",
                                "breakdown_modes"
                            ],
                            description: Nullable<String>.value("description"),
                            key: "key",
                            modes: [
                                "modes",
                                "modes"
                            ]
                        ),
                        ListStatsResponseDataItemPropertiesItem(
                            breakdownModes: [
                                "breakdown_modes",
                                "breakdown_modes"
                            ],
                            description: Nullable<String>.value("description"),
                            key: "key",
                            modes: [
                                "modes",
                                "modes"
                            ]
                        )
                    ],
                    unit: ListStatsResponseDataItemUnit.count
                ),
                ListStatsResponseDataItem(
                    aggregations: [
                        ListStatsResponseDataItemAggregationsItem.sum,
                        ListStatsResponseDataItemAggregationsItem.sum
                    ],
                    cohortAnchors: [
                        ListStatsResponseDataItemCohortAnchorsItem(
                            anchor: "anchor",
                            intervals: [
                                "intervals",
                                "intervals"
                            ],
                            isOverlapping: true,
                            mode: ListStatsResponseDataItemCohortAnchorsItemMode.global,
                            oneValueProperties: [
                                "one_value_properties",
                                "one_value_properties"
                            ],
                            properties: [
                                "properties",
                                "properties"
                            ]
                        ),
                        ListStatsResponseDataItemCohortAnchorsItem(
                            anchor: "anchor",
                            intervals: [
                                "intervals",
                                "intervals"
                            ],
                            isOverlapping: true,
                            mode: ListStatsResponseDataItemCohortAnchorsItemMode.global,
                            oneValueProperties: [
                                "one_value_properties",
                                "one_value_properties"
                            ],
                            properties: [
                                "properties",
                                "properties"
                            ]
                        )
                    ],
                    cumulativeWindows: [
                        "cumulative_windows",
                        "cumulative_windows"
                    ],
                    description: Nullable<String>.value("description"),
                    intervals: [
                        "intervals",
                        "intervals"
                    ],
                    isLive: true,
                    key: "key",
                    modeParams: [
                        ListStatsResponseDataItemModeParamsItem(
                            mode: ListStatsResponseDataItemModeParamsItemMode.global,
                            params: [
                                ListStatsResponseDataItemModeParamsItemParamsItem.accountId,
                                ListStatsResponseDataItemModeParamsItemParamsItem.accountId
                            ]
                        ),
                        ListStatsResponseDataItemModeParamsItem(
                            mode: ListStatsResponseDataItemModeParamsItemMode.global,
                            params: [
                                ListStatsResponseDataItemModeParamsItemParamsItem.accountId,
                                ListStatsResponseDataItemModeParamsItemParamsItem.accountId
                            ]
                        )
                    ],
                    modes: [
                        "modes",
                        "modes"
                    ],
                    properties: [
                        ListStatsResponseDataItemPropertiesItem(
                            breakdownModes: [
                                "breakdown_modes",
                                "breakdown_modes"
                            ],
                            description: Nullable<String>.value("description"),
                            key: "key",
                            modes: [
                                "modes",
                                "modes"
                            ]
                        ),
                        ListStatsResponseDataItemPropertiesItem(
                            breakdownModes: [
                                "breakdown_modes",
                                "breakdown_modes"
                            ],
                            description: Nullable<String>.value("description"),
                            key: "key",
                            modes: [
                                "modes",
                                "modes"
                            ]
                        )
                    ],
                    unit: ListStatsResponseDataItemUnit.count
                )
            ]
        )
        let response = try await client.stats.list(requestOptions: RequestOptions(additionalHeaders: stub.headers))
        try #require(response == expectedResponse)
    }

    @Test func retrieve1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "data": {
                    "complete": true,
                    "currency": "usd",
                    "data_as_of": "data_as_of",
                    "points": [
                      {
                        "breakdown": [
                          {
                            "name": "control",
                            "steps": [
                              {
                                "conversion_rate": 100,
                                "count": 100,
                                "step": 1
                              }
                            ],
                            "value": 10
                          }
                        ],
                        "steps": [
                          {
                            "conversion_rate": 100,
                            "count": 100,
                            "step": 1
                          }
                        ],
                        "timestamp": 1767268800,
                        "value": 12
                      }
                    ],
                    "totals": [
                      {
                        "name": "funnel",
                        "steps": [
                          {
                            "conversion_rate": 100,
                            "count": 100,
                            "step": 1
                          }
                        ],
                        "value": 12
                      }
                    ]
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
        let expectedResponse = RetrieveStatsResponse(
            data: RetrieveStatsResponseData(
                complete: Optional(Nullable<Bool>.value(true)),
                currency: Optional(Nullable<String>.value("usd")),
                dataAsOf: Optional(Nullable<String>.value("data_as_of")),
                points: [
                    RetrieveStatsResponseDataPointsItem(
                        breakdown: Optional([
                            RetrieveStatsResponseDataPointsItemBreakdownItem(
                                name: "control",
                                steps: Optional([
                                    FunnelStepResult(
                                        conversionRate: Nullable<Double>.value(100),
                                        count: 100,
                                        step: 1
                                    )
                                ]),
                                value: Nullable<Double>.value(10)
                            )
                        ]),
                        steps: Optional([
                            FunnelStepResult(
                                conversionRate: Nullable<Double>.value(100),
                                count: 100,
                                step: 1
                            )
                        ]),
                        timestamp: 1767268800,
                        value: Nullable<Double>.value(12)
                    )
                ],
                totals: Optional(Nullable<[RetrieveStatsResponseDataTotalsItem]>.value([
                    RetrieveStatsResponseDataTotalsItem(
                        name: "funnel",
                        steps: Optional([
                            FunnelStepResult(
                                conversionRate: Nullable<Double>.value(100),
                                count: 100,
                                step: 1
                            )
                        ]),
                        value: Nullable<Double>.value(12)
                    )
                ]))
            )
        )
        let response = try await client.stats.retrieve(
            metric: "metric",
            from: "from",
            to: "to",
            adCampaignIds: [
                "adcamp_xxxxxxxxxxxxxx"
            ],
            adGroupIds: [
                "adgrp_xxxxxxxxxxxxxx"
            ],
            adIds: [
                "ad_xxxxxxxxxxxxxx"
            ],
            accountIds: [
                "biz_xxxxxxxxxxxxxx"
            ],
            runnerIds: [
                "user_xxxxxxxxxxxxxx"
            ],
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
                  "data": {
                    "complete": true,
                    "currency": "currency",
                    "data_as_of": "data_as_of",
                    "points": [
                      {
                        "breakdown": [
                          {
                            "label": "label",
                            "name": "name",
                            "steps": [
                              {
                                "conversion_rate": null,
                                "count": 1,
                                "step": 1
                              },
                              {
                                "conversion_rate": null,
                                "count": 1,
                                "step": 1
                              }
                            ],
                            "value": 1.1
                          },
                          {
                            "label": "label",
                            "name": "name",
                            "steps": [
                              {
                                "conversion_rate": null,
                                "count": 1,
                                "step": 1
                              },
                              {
                                "conversion_rate": null,
                                "count": 1,
                                "step": 1
                              }
                            ],
                            "value": 1.1
                          }
                        ],
                        "steps": [
                          {
                            "conversion_rate": 1.1,
                            "count": 1,
                            "step": 1
                          },
                          {
                            "conversion_rate": 1.1,
                            "count": 1,
                            "step": 1
                          }
                        ],
                        "timestamp": 1,
                        "value": 1.1
                      },
                      {
                        "breakdown": [
                          {
                            "label": "label",
                            "name": "name",
                            "steps": [
                              {
                                "conversion_rate": null,
                                "count": 1,
                                "step": 1
                              },
                              {
                                "conversion_rate": null,
                                "count": 1,
                                "step": 1
                              }
                            ],
                            "value": 1.1
                          },
                          {
                            "label": "label",
                            "name": "name",
                            "steps": [
                              {
                                "conversion_rate": null,
                                "count": 1,
                                "step": 1
                              },
                              {
                                "conversion_rate": null,
                                "count": 1,
                                "step": 1
                              }
                            ],
                            "value": 1.1
                          }
                        ],
                        "steps": [
                          {
                            "conversion_rate": 1.1,
                            "count": 1,
                            "step": 1
                          },
                          {
                            "conversion_rate": 1.1,
                            "count": 1,
                            "step": 1
                          }
                        ],
                        "timestamp": 1,
                        "value": 1.1
                      }
                    ],
                    "totals": [
                      {
                        "comparison": {
                          "baseline": "baseline",
                          "difference_confidence_interval": null,
                          "difference_percentage_points": 1.1,
                          "relative_lift_percent": 1.1
                        },
                        "confidence_interval": {
                          "lower": 1.1,
                          "upper": 1.1
                        },
                        "name": "name",
                        "steps": [
                          {
                            "conversion_rate": 1.1,
                            "count": 1,
                            "step": 1
                          },
                          {
                            "conversion_rate": 1.1,
                            "count": 1,
                            "step": 1
                          }
                        ],
                        "value": 1.1
                      },
                      {
                        "comparison": {
                          "baseline": "baseline",
                          "difference_confidence_interval": null,
                          "difference_percentage_points": 1.1,
                          "relative_lift_percent": 1.1
                        },
                        "confidence_interval": {
                          "lower": 1.1,
                          "upper": 1.1
                        },
                        "name": "name",
                        "steps": [
                          {
                            "conversion_rate": 1.1,
                            "count": 1,
                            "step": 1
                          },
                          {
                            "conversion_rate": 1.1,
                            "count": 1,
                            "step": 1
                          }
                        ],
                        "value": 1.1
                      }
                    ]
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
        let expectedResponse = RetrieveStatsResponse(
            data: RetrieveStatsResponseData(
                complete: Optional(Nullable<Bool>.value(true)),
                currency: Optional(Nullable<String>.value("currency")),
                dataAsOf: Optional(Nullable<String>.value("data_as_of")),
                points: [
                    RetrieveStatsResponseDataPointsItem(
                        breakdown: Optional([
                            RetrieveStatsResponseDataPointsItemBreakdownItem(
                                label: Optional("label"),
                                name: "name",
                                steps: Optional([
                                    FunnelStepResult(
                                        conversionRate: .null,
                                        count: 1,
                                        step: 1
                                    ),
                                    FunnelStepResult(
                                        conversionRate: .null,
                                        count: 1,
                                        step: 1
                                    )
                                ]),
                                value: Nullable<Double>.value(1.1)
                            ),
                            RetrieveStatsResponseDataPointsItemBreakdownItem(
                                label: Optional("label"),
                                name: "name",
                                steps: Optional([
                                    FunnelStepResult(
                                        conversionRate: .null,
                                        count: 1,
                                        step: 1
                                    ),
                                    FunnelStepResult(
                                        conversionRate: .null,
                                        count: 1,
                                        step: 1
                                    )
                                ]),
                                value: Nullable<Double>.value(1.1)
                            )
                        ]),
                        steps: Optional([
                            FunnelStepResult(
                                conversionRate: Nullable<Double>.value(1.1),
                                count: 1,
                                step: 1
                            ),
                            FunnelStepResult(
                                conversionRate: Nullable<Double>.value(1.1),
                                count: 1,
                                step: 1
                            )
                        ]),
                        timestamp: 1,
                        value: Nullable<Double>.value(1.1)
                    ),
                    RetrieveStatsResponseDataPointsItem(
                        breakdown: Optional([
                            RetrieveStatsResponseDataPointsItemBreakdownItem(
                                label: Optional("label"),
                                name: "name",
                                steps: Optional([
                                    FunnelStepResult(
                                        conversionRate: .null,
                                        count: 1,
                                        step: 1
                                    ),
                                    FunnelStepResult(
                                        conversionRate: .null,
                                        count: 1,
                                        step: 1
                                    )
                                ]),
                                value: Nullable<Double>.value(1.1)
                            ),
                            RetrieveStatsResponseDataPointsItemBreakdownItem(
                                label: Optional("label"),
                                name: "name",
                                steps: Optional([
                                    FunnelStepResult(
                                        conversionRate: .null,
                                        count: 1,
                                        step: 1
                                    ),
                                    FunnelStepResult(
                                        conversionRate: .null,
                                        count: 1,
                                        step: 1
                                    )
                                ]),
                                value: Nullable<Double>.value(1.1)
                            )
                        ]),
                        steps: Optional([
                            FunnelStepResult(
                                conversionRate: Nullable<Double>.value(1.1),
                                count: 1,
                                step: 1
                            ),
                            FunnelStepResult(
                                conversionRate: Nullable<Double>.value(1.1),
                                count: 1,
                                step: 1
                            )
                        ]),
                        timestamp: 1,
                        value: Nullable<Double>.value(1.1)
                    )
                ],
                totals: Optional(Nullable<[RetrieveStatsResponseDataTotalsItem]>.value([
                    RetrieveStatsResponseDataTotalsItem(
                        comparison: Optional(Nullable<FunnelComparison>.value(FunnelComparison(
                            baseline: "baseline",
                            differenceConfidenceInterval: .null,
                            differencePercentagePoints: 1.1,
                            relativeLiftPercent: Nullable<Double>.value(1.1)
                        ))),
                        confidenceInterval: Optional(Nullable<FunnelConfidenceInterval>.value(FunnelConfidenceInterval(
                            lower: 1.1,
                            upper: 1.1
                        ))),
                        name: "name",
                        steps: Optional([
                            FunnelStepResult(
                                conversionRate: Nullable<Double>.value(1.1),
                                count: 1,
                                step: 1
                            ),
                            FunnelStepResult(
                                conversionRate: Nullable<Double>.value(1.1),
                                count: 1,
                                step: 1
                            )
                        ]),
                        value: Nullable<Double>.value(1.1)
                    ),
                    RetrieveStatsResponseDataTotalsItem(
                        comparison: Optional(Nullable<FunnelComparison>.value(FunnelComparison(
                            baseline: "baseline",
                            differenceConfidenceInterval: .null,
                            differencePercentagePoints: 1.1,
                            relativeLiftPercent: Nullable<Double>.value(1.1)
                        ))),
                        confidenceInterval: Optional(Nullable<FunnelConfidenceInterval>.value(FunnelConfidenceInterval(
                            lower: 1.1,
                            upper: 1.1
                        ))),
                        name: "name",
                        steps: Optional([
                            FunnelStepResult(
                                conversionRate: Nullable<Double>.value(1.1),
                                count: 1,
                                step: 1
                            ),
                            FunnelStepResult(
                                conversionRate: Nullable<Double>.value(1.1),
                                count: 1,
                                step: 1
                            )
                        ]),
                        value: Nullable<Double>.value(1.1)
                    )
                ]))
            )
        )
        let response = try await client.stats.retrieve(
            metric: "metric",
            from: "from",
            to: "to",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }
}
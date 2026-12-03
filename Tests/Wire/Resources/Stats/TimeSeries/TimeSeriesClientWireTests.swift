import Foundation
import Testing
import WhopSDK

@Suite("TimeSeriesClient Wire Tests") struct TimeSeriesClientWireTests {
    @Test func build1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "data": {
                    "breakdown_by": "source",
                    "columns": [
                      {
                        "key": "network_volume_usd",
                        "type": "property"
                      }
                    ],
                    "data_as_of": "2026-01-01T12:00:00.000Z",
                    "interval": "day",
                    "periods": [
                      {
                        "period": {
                          "from": "2026-01-01T12:00:00.000Z",
                          "key": "30d",
                          "time_zone": "Etc/UTC",
                          "to": "2026-01-01T12:00:00.000Z"
                        },
                        "rows": [
                          {
                            "interval_start": "2026-01-01T12:00:00.000Z"
                          }
                        ]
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
        let expectedResponse = BuildTimeSeriesResponse(
            data: StatsTimeSeries(
                breakdownBy: Nullable<String>.value("source"),
                columns: [
                    StatsColumn(
                        key: "network_volume_usd",
                        type: StatsColumnType.property
                    )
                ],
                dataAsOf: "2026-01-01T12:00:00.000Z",
                interval: "day",
                periods: [
                    StatsTimeSeriesPeriodsItem(
                        period: StatsPeriod(
                            from: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
                            key: Nullable<String>.value("30d"),
                            timeZone: "Etc/UTC",
                            to: "2026-01-01T12:00:00.000Z"
                        ),
                        rows: [
                            StatsTimeSeriesPeriodsItemRowsItem(
                                intervalStart: "2026-01-01T12:00:00.000Z"
                            )
                        ]
                    )
                ]
            )
        )
        let response = try await client.stats.timeSeries.build(
            metrics: "metrics",
            interval: .hour,
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func build2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "data": {
                    "breakdown_by": "breakdown_by",
                    "columns": [
                      {
                        "aggregation": "sum",
                        "key": "key",
                        "type": "property",
                        "unit": "count"
                      },
                      {
                        "aggregation": "sum",
                        "key": "key",
                        "type": "property",
                        "unit": "count"
                      }
                    ],
                    "data_as_of": "data_as_of",
                    "interval": "interval",
                    "periods": [
                      {
                        "period": {
                          "from": "from",
                          "key": "key",
                          "time_zone": "time_zone",
                          "to": "to"
                        },
                        "rows": [
                          {
                            "interval_start": "interval_start"
                          },
                          {
                            "interval_start": "interval_start"
                          }
                        ]
                      },
                      {
                        "period": {
                          "from": "from",
                          "key": "key",
                          "time_zone": "time_zone",
                          "to": "to"
                        },
                        "rows": [
                          {
                            "interval_start": "interval_start"
                          },
                          {
                            "interval_start": "interval_start"
                          }
                        ]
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
        let expectedResponse = BuildTimeSeriesResponse(
            data: StatsTimeSeries(
                breakdownBy: Nullable<String>.value("breakdown_by"),
                columns: [
                    StatsColumn(
                        aggregation: Optional(Nullable<StatsColumnAggregation>.value(StatsColumnAggregation.sum)),
                        key: "key",
                        type: StatsColumnType.property,
                        unit: Optional(StatsColumnUnit.count)
                    ),
                    StatsColumn(
                        aggregation: Optional(Nullable<StatsColumnAggregation>.value(StatsColumnAggregation.sum)),
                        key: "key",
                        type: StatsColumnType.property,
                        unit: Optional(StatsColumnUnit.count)
                    )
                ],
                dataAsOf: "data_as_of",
                interval: "interval",
                periods: [
                    StatsTimeSeriesPeriodsItem(
                        period: StatsPeriod(
                            from: Nullable<String>.value("from"),
                            key: Nullable<String>.value("key"),
                            timeZone: "time_zone",
                            to: "to"
                        ),
                        rows: [
                            StatsTimeSeriesPeriodsItemRowsItem(
                                intervalStart: "interval_start"
                            ),
                            StatsTimeSeriesPeriodsItemRowsItem(
                                intervalStart: "interval_start"
                            )
                        ]
                    ),
                    StatsTimeSeriesPeriodsItem(
                        period: StatsPeriod(
                            from: Nullable<String>.value("from"),
                            key: Nullable<String>.value("key"),
                            timeZone: "time_zone",
                            to: "to"
                        ),
                        rows: [
                            StatsTimeSeriesPeriodsItemRowsItem(
                                intervalStart: "interval_start"
                            ),
                            StatsTimeSeriesPeriodsItemRowsItem(
                                intervalStart: "interval_start"
                            )
                        ]
                    )
                ]
            )
        )
        let response = try await client.stats.timeSeries.build(
            metrics: "metrics",
            interval: .hour,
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
                  "data": {
                    "complete": false,
                    "currency": "usd",
                    "data_as_of": "data_as_of",
                    "points": [
                      {
                        "breakdown": [
                          {
                            "name": "visa",
                            "steps": [
                              {
                                "conversion_rate": 100,
                                "count": 100,
                                "step": 1
                              }
                            ],
                            "value": 150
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
                        "value": 3
                      }
                    ],
                    "totals": [
                      {
                        "name": "wins",
                        "steps": [
                          {
                            "conversion_rate": 100,
                            "count": 100,
                            "step": 1
                          }
                        ],
                        "value": 4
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
        let expectedResponse = RetrieveTimeSeriesResponse(
            data: RetrieveTimeSeriesResponseData(
                complete: Optional(Nullable<Bool>.value(false)),
                currency: Optional(Nullable<String>.value("usd")),
                dataAsOf: Optional(Nullable<String>.value("data_as_of")),
                points: [
                    RetrieveTimeSeriesResponseDataPointsItem(
                        breakdown: Optional([
                            RetrieveTimeSeriesResponseDataPointsItemBreakdownItem(
                                name: "visa",
                                steps: Optional([
                                    FunnelStepResult(
                                        conversionRate: Nullable<Double>.value(100),
                                        count: 100,
                                        step: 1
                                    )
                                ]),
                                value: Nullable<Double>.value(150)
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
                        value: Nullable<Double>.value(3)
                    )
                ],
                totals: Optional(Nullable<[RetrieveTimeSeriesResponseDataTotalsItem]>.value([
                    RetrieveTimeSeriesResponseDataTotalsItem(
                        name: "wins",
                        steps: Optional([
                            FunnelStepResult(
                                conversionRate: Nullable<Double>.value(100),
                                count: 100,
                                step: 1
                            )
                        ]),
                        value: Nullable<Double>.value(4)
                    )
                ]))
            )
        )
        let response = try await client.stats.timeSeries.retrieve(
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
        let expectedResponse = RetrieveTimeSeriesResponse(
            data: RetrieveTimeSeriesResponseData(
                complete: Optional(Nullable<Bool>.value(true)),
                currency: Optional(Nullable<String>.value("currency")),
                dataAsOf: Optional(Nullable<String>.value("data_as_of")),
                points: [
                    RetrieveTimeSeriesResponseDataPointsItem(
                        breakdown: Optional([
                            RetrieveTimeSeriesResponseDataPointsItemBreakdownItem(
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
                            RetrieveTimeSeriesResponseDataPointsItemBreakdownItem(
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
                    RetrieveTimeSeriesResponseDataPointsItem(
                        breakdown: Optional([
                            RetrieveTimeSeriesResponseDataPointsItemBreakdownItem(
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
                            RetrieveTimeSeriesResponseDataPointsItemBreakdownItem(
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
                totals: Optional(Nullable<[RetrieveTimeSeriesResponseDataTotalsItem]>.value([
                    RetrieveTimeSeriesResponseDataTotalsItem(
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
                    RetrieveTimeSeriesResponseDataTotalsItem(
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
        let response = try await client.stats.timeSeries.retrieve(
            metric: "metric",
            from: "from",
            to: "to",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }
}
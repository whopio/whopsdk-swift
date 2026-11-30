import Foundation
import Testing
import WhopSDK

@Suite("TimeSeriesClient Wire Tests") struct TimeSeriesClientWireTests {
    @Test func list1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "data": [
                    {
                      "breakdowns": [
                        "result_type"
                      ],
                      "description": "The average wait from a runner claiming and keeping an ad campaign to its first result of the kind it is set to get, by the day it was claimed. Campaigns set to get no result are left out. breakdown_by=result_type splits it by that kind. Campaigns with no result yet are left out, so a recent day's average can still rise. The total is the average over every campaign in the range.",
                      "key": "ad_xxxxxxxxxxxxxx_average_result_seconds",
                      "modes": [
                        "global"
                      ],
                      "name": "Average seconds to an ad campaign getting a first result",
                      "properties": [
                        "runner_ids"
                      ],
                      "unit": "count",
                      "windows": [
                        "7d"
                      ]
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
        let expectedResponse = ListTimeSeriesResponse(
            data: [
                ListTimeSeriesResponseDataItem(
                    breakdowns: Optional([
                        "result_type"
                    ]),
                    description: "The average wait from a runner claiming and keeping an ad campaign to its first result of the kind it is set to get, by the day it was claimed. Campaigns set to get no result are left out. breakdown_by=result_type splits it by that kind. Campaigns with no result yet are left out, so a recent day's average can still rise. The total is the average over every campaign in the range.",
                    key: "ad_xxxxxxxxxxxxxx_average_result_seconds",
                    modes: Optional([
                        "global"
                    ]),
                    name: "Average seconds to an ad campaign getting a first result",
                    properties: [
                        "runner_ids"
                    ],
                    unit: ListTimeSeriesResponseDataItemUnit.count,
                    windows: Optional([
                        "7d"
                    ])
                )
            ]
        )
        let response = try await client.stats.timeSeries.list(requestOptions: RequestOptions(additionalHeaders: stub.headers))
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
                      "breakdowns": [
                        "breakdowns",
                        "breakdowns"
                      ],
                      "description": "description",
                      "key": "key",
                      "modes": [
                        "modes",
                        "modes"
                      ],
                      "name": "name",
                      "properties": [
                        "properties",
                        "properties"
                      ],
                      "unit": "count",
                      "windows": [
                        "windows",
                        "windows"
                      ]
                    },
                    {
                      "breakdowns": [
                        "breakdowns",
                        "breakdowns"
                      ],
                      "description": "description",
                      "key": "key",
                      "modes": [
                        "modes",
                        "modes"
                      ],
                      "name": "name",
                      "properties": [
                        "properties",
                        "properties"
                      ],
                      "unit": "count",
                      "windows": [
                        "windows",
                        "windows"
                      ]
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
        let expectedResponse = ListTimeSeriesResponse(
            data: [
                ListTimeSeriesResponseDataItem(
                    breakdowns: Optional([
                        "breakdowns",
                        "breakdowns"
                    ]),
                    description: "description",
                    key: "key",
                    modes: Optional([
                        "modes",
                        "modes"
                    ]),
                    name: "name",
                    properties: [
                        "properties",
                        "properties"
                    ],
                    unit: ListTimeSeriesResponseDataItemUnit.count,
                    windows: Optional([
                        "windows",
                        "windows"
                    ])
                ),
                ListTimeSeriesResponseDataItem(
                    breakdowns: Optional([
                        "breakdowns",
                        "breakdowns"
                    ]),
                    description: "description",
                    key: "key",
                    modes: Optional([
                        "modes",
                        "modes"
                    ]),
                    name: "name",
                    properties: [
                        "properties",
                        "properties"
                    ],
                    unit: ListTimeSeriesResponseDataItemUnit.count,
                    windows: Optional([
                        "windows",
                        "windows"
                    ])
                )
            ]
        )
        let response = try await client.stats.timeSeries.list(requestOptions: RequestOptions(additionalHeaders: stub.headers))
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
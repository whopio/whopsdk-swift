import Foundation
import Testing
import WhopSDK

@Suite("CohortsClient Wire Tests") struct CohortsClientWireTests {
    @Test func build1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "data": {
                    "anchor": "first_network_volume_usd",
                    "cohorts": [
                      {
                        "cohort": "2026-01-01",
                        "points": [
                          {
                            "age": 0,
                            "complete": true,
                            "from": "2026-01-01T12:00:00.000Z",
                            "to": "2026-01-01T12:00:00.000Z"
                          }
                        ],
                        "size": null
                      }
                    ],
                    "columns": [
                      {
                        "key": "network_volume_usd",
                        "type": "property"
                      }
                    ],
                    "data_as_of": "2026-01-01T12:00:00.000Z",
                    "interval": "month"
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
        let expectedResponse = BuildCohortsResponse(
            data: StatsCohorts(
                anchor: "first_network_volume_usd",
                cohorts: [
                    StatsCohortsCohortsItem(
                        cohort: "2026-01-01",
                        points: [
                            StatsCohortsCohortsItemPointsItem(
                                age: 0,
                                complete: true,
                                from: "2026-01-01T12:00:00.000Z",
                                to: "2026-01-01T12:00:00.000Z"
                            )
                        ],
                        size: .null
                    )
                ],
                columns: [
                    StatsColumn(
                        key: "network_volume_usd",
                        type: StatsColumnType.property
                    )
                ],
                dataAsOf: "2026-01-01T12:00:00.000Z",
                interval: "month"
            )
        )
        let response = try await client.stats.cohorts.build(
            metrics: "metrics",
            anchor: "first_network_volume_usd",
            interval: .day,
            ages: "0,1,2,3,6",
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
                    "anchor": "anchor",
                    "cohorts": [
                      {
                        "cohort": "cohort",
                        "points": [
                          {
                            "age": 1,
                            "complete": true,
                            "from": "from",
                            "to": "to"
                          },
                          {
                            "age": 1,
                            "complete": true,
                            "from": "from",
                            "to": "to"
                          }
                        ],
                        "size": 1
                      },
                      {
                        "cohort": "cohort",
                        "points": [
                          {
                            "age": 1,
                            "complete": true,
                            "from": "from",
                            "to": "to"
                          },
                          {
                            "age": 1,
                            "complete": true,
                            "from": "from",
                            "to": "to"
                          }
                        ],
                        "size": 1
                      }
                    ],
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
                    "interval": "interval"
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
        let expectedResponse = BuildCohortsResponse(
            data: StatsCohorts(
                anchor: "anchor",
                cohorts: [
                    StatsCohortsCohortsItem(
                        cohort: "cohort",
                        points: [
                            StatsCohortsCohortsItemPointsItem(
                                age: 1,
                                complete: true,
                                from: "from",
                                to: "to"
                            ),
                            StatsCohortsCohortsItemPointsItem(
                                age: 1,
                                complete: true,
                                from: "from",
                                to: "to"
                            )
                        ],
                        size: Nullable<Int>.value(1)
                    ),
                    StatsCohortsCohortsItem(
                        cohort: "cohort",
                        points: [
                            StatsCohortsCohortsItemPointsItem(
                                age: 1,
                                complete: true,
                                from: "from",
                                to: "to"
                            ),
                            StatsCohortsCohortsItemPointsItem(
                                age: 1,
                                complete: true,
                                from: "from",
                                to: "to"
                            )
                        ],
                        size: Nullable<Int>.value(1)
                    )
                ],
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
                interval: "interval"
            )
        )
        let response = try await client.stats.cohorts.build(
            metrics: "metrics",
            anchor: "anchor",
            interval: .day,
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }
}
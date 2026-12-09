import Foundation
import Testing
import WhopSDK

@Suite("ExperimentsClient Wire Tests") struct ExperimentsClientWireTests {
    @Test func list1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "data": [
                    {
                      "account_id": "biz_xxxxxxxxxxxxxx",
                      "assignment_seed": "checkout_redesign_v21768435200",
                      "bucket_by": "user",
                      "configuration_revision": 1,
                      "control": {},
                      "created_at": "2026-01-01T12:00:00.000Z",
                      "created_by": "user_xxxxxxxxxxxxxx",
                      "decision_mode": "autopilot",
                      "ended_at": "2026-01-01T12:00:00.000Z",
                      "findings": "Treatment lifted conversion 8%",
                      "flag_key": "checkout_redesign_v2",
                      "hypothesis": "Showing ceramic coating photos will increase detailing bookings",
                      "id": "expt_xxxxxxxxxxxxxx",
                      "kind": "boolean",
                      "metadata": {
                        "key": "value"
                      },
                      "name": "Ceramic Coating Photo Test",
                      "related_resource": {
                        "id": "id",
                        "object": "app"
                      },
                      "started_at": "2026-01-01T12:00:00.000Z",
                      "status": "draft",
                      "target_stats": [
                        {
                          "direction": "up",
                          "estimate": null,
                          "metric": "funnel",
                          "params": {
                            "breakdown_by": "variant",
                            "compare_to": "control",
                            "confidence_level": "0.95",
                            "conversion_window": "24h",
                            "mature_only": "true",
                            "steps[1][event]": "experiment.exposure",
                            "steps[2][event]": "payment.completed"
                          }
                        }
                      ],
                      "targeting_rules": [
                        {
                          "conditions": []
                        }
                      ],
                      "updated_at": "2026-01-01T12:00:00Z",
                      "variants": [
                        {
                          "name": "treatment",
                          "weight": 50
                        }
                      ],
                      "winning_arm": "treatment"
                    }
                  ],
                  "page_info": {
                    "end_cursor": "end_cursor",
                    "has_next_page": false,
                    "has_previous_page": false,
                    "start_cursor": "WyJjdXJzb3IiLDFd"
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
        let expectedResponse = ListExperimentsResponse(
            data: [
                Experiment(
                    accountId: "biz_xxxxxxxxxxxxxx",
                    assignmentSeed: "checkout_redesign_v21768435200",
                    bucketBy: Optional(Nullable<ExperimentBucketBy>.value(ExperimentBucketBy.user)),
                    configurationRevision: 1,
                    control: ExperimentControl(

                    ),
                    createdAt: Optional(Nullable<String>.value("2026-01-01T12:00:00.000Z")),
                    createdBy: Optional(Nullable<String>.value("user_xxxxxxxxxxxxxx")),
                    decisionMode: Optional(Nullable<ExperimentDecisionMode>.value(ExperimentDecisionMode.autopilot)),
                    endedAt: Optional(Nullable<String>.value("2026-01-01T12:00:00.000Z")),
                    findings: Optional(Nullable<String>.value("Treatment lifted conversion 8%")),
                    flagKey: "checkout_redesign_v2",
                    hypothesis: Optional(Nullable<String>.value("Showing ceramic coating photos will increase detailing bookings")),
                    id: "expt_xxxxxxxxxxxxxx",
                    kind: Optional(ExperimentKind.boolean),
                    metadata: Optional([
                        "key": "value"
                    ]),
                    name: "Ceramic Coating Photo Test",
                    relatedResource: ExperimentResourceReference(
                        id: "id",
                        object: ExperimentResourceReferenceObject.app
                    ),
                    startedAt: Optional(Nullable<String>.value("2026-01-01T12:00:00.000Z")),
                    status: ExperimentStatus.draft,
                    targetStats: Optional(Nullable<[ExperimentStat]>.value([
                        ExperimentStat(
                            direction: ExperimentStatDirection.up,
                            estimate: .null,
                            metric: "funnel",
                            params: [
                                "breakdown_by": "variant", 
                                "compare_to": "control", 
                                "confidence_level": "0.95", 
                                "conversion_window": "24h", 
                                "mature_only": "true", 
                                "steps[1][event]": "experiment.exposure", 
                                "steps[2][event]": "payment.completed"
                            ]
                        )
                    ])),
                    targetingRules: [
                        ExperimentTargetingRulesItem(
                            conditions: []
                        )
                    ],
                    updatedAt: Nullable<Date>.value(try! Date("2026-01-01T12:00:00Z", strategy: .iso8601)),
                    variants: [
                        ExperimentVariantsItem(
                            name: "treatment",
                            weight: 50
                        )
                    ],
                    winningArm: Optional(Nullable<String>.value("treatment"))
                )
            ],
            pageInfo: ListExperimentsResponsePageInfo(
                endCursor: Nullable<String>.value("end_cursor"),
                hasNextPage: false,
                hasPreviousPage: false,
                startCursor: Nullable<String>.value("WyJjdXJzb3IiLDFd")
            )
        )
        let response = try await client.experiments.list(requestOptions: RequestOptions(additionalHeaders: stub.headers))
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
                      "account_id": "account_id",
                      "assignment_seed": "assignment_seed",
                      "bucket_by": "user",
                      "configuration_revision": 1,
                      "control": {
                        "related_resource": {
                          "id": "id",
                          "object": "app"
                        }
                      },
                      "created_at": "created_at",
                      "created_by": "created_by",
                      "decision_mode": "autopilot",
                      "ended_at": "ended_at",
                      "findings": "findings",
                      "flag_key": "flag_key",
                      "hypothesis": "hypothesis",
                      "id": "id",
                      "kind": "boolean",
                      "metadata": {
                        "metadata": "metadata"
                      },
                      "name": "name",
                      "related_resource": {
                        "id": "id",
                        "object": "app"
                      },
                      "started_at": "started_at",
                      "status": "draft",
                      "target_stats": [
                        {
                          "direction": "up",
                          "estimate": 1.1,
                          "metric": "metric",
                          "params": {
                            "params": "params"
                          }
                        },
                        {
                          "direction": "up",
                          "estimate": 1.1,
                          "metric": "metric",
                          "params": {
                            "params": "params"
                          }
                        }
                      ],
                      "targeting_rules": [
                        {
                          "conditions": [
                            {
                              "field": "field",
                              "operator": "any",
                              "type": "user_id",
                              "value": {
                                "key": "value"
                              }
                            },
                            {
                              "field": "field",
                              "operator": "any",
                              "type": "user_id",
                              "value": {
                                "key": "value"
                              }
                            }
                          ],
                          "pass_percentage": 100,
                          "type": "include"
                        },
                        {
                          "conditions": [
                            {
                              "field": "field",
                              "operator": "any",
                              "type": "user_id",
                              "value": {
                                "key": "value"
                              }
                            },
                            {
                              "field": "field",
                              "operator": "any",
                              "type": "user_id",
                              "value": {
                                "key": "value"
                              }
                            }
                          ],
                          "pass_percentage": 100,
                          "type": "include"
                        }
                      ],
                      "updated_at": "2024-01-15T09:30:00Z",
                      "variants": [
                        {
                          "name": "name",
                          "ranges": [
                            [
                              1,
                              1
                            ],
                            [
                              1,
                              1
                            ]
                          ],
                          "related_resource": {
                            "id": "id",
                            "object": "app"
                          },
                          "weight": 1
                        },
                        {
                          "name": "name",
                          "ranges": [
                            [
                              1,
                              1
                            ],
                            [
                              1,
                              1
                            ]
                          ],
                          "related_resource": {
                            "id": "id",
                            "object": "app"
                          },
                          "weight": 1
                        }
                      ],
                      "winning_arm": "winning_arm"
                    },
                    {
                      "account_id": "account_id",
                      "assignment_seed": "assignment_seed",
                      "bucket_by": "user",
                      "configuration_revision": 1,
                      "control": {
                        "related_resource": {
                          "id": "id",
                          "object": "app"
                        }
                      },
                      "created_at": "created_at",
                      "created_by": "created_by",
                      "decision_mode": "autopilot",
                      "ended_at": "ended_at",
                      "findings": "findings",
                      "flag_key": "flag_key",
                      "hypothesis": "hypothesis",
                      "id": "id",
                      "kind": "boolean",
                      "metadata": {
                        "metadata": "metadata"
                      },
                      "name": "name",
                      "related_resource": {
                        "id": "id",
                        "object": "app"
                      },
                      "started_at": "started_at",
                      "status": "draft",
                      "target_stats": [
                        {
                          "direction": "up",
                          "estimate": 1.1,
                          "metric": "metric",
                          "params": {
                            "params": "params"
                          }
                        },
                        {
                          "direction": "up",
                          "estimate": 1.1,
                          "metric": "metric",
                          "params": {
                            "params": "params"
                          }
                        }
                      ],
                      "targeting_rules": [
                        {
                          "conditions": [
                            {
                              "field": "field",
                              "operator": "any",
                              "type": "user_id",
                              "value": {
                                "key": "value"
                              }
                            },
                            {
                              "field": "field",
                              "operator": "any",
                              "type": "user_id",
                              "value": {
                                "key": "value"
                              }
                            }
                          ],
                          "pass_percentage": 100,
                          "type": "include"
                        },
                        {
                          "conditions": [
                            {
                              "field": "field",
                              "operator": "any",
                              "type": "user_id",
                              "value": {
                                "key": "value"
                              }
                            },
                            {
                              "field": "field",
                              "operator": "any",
                              "type": "user_id",
                              "value": {
                                "key": "value"
                              }
                            }
                          ],
                          "pass_percentage": 100,
                          "type": "include"
                        }
                      ],
                      "updated_at": "2024-01-15T09:30:00Z",
                      "variants": [
                        {
                          "name": "name",
                          "ranges": [
                            [
                              1,
                              1
                            ],
                            [
                              1,
                              1
                            ]
                          ],
                          "related_resource": {
                            "id": "id",
                            "object": "app"
                          },
                          "weight": 1
                        },
                        {
                          "name": "name",
                          "ranges": [
                            [
                              1,
                              1
                            ],
                            [
                              1,
                              1
                            ]
                          ],
                          "related_resource": {
                            "id": "id",
                            "object": "app"
                          },
                          "weight": 1
                        }
                      ],
                      "winning_arm": "winning_arm"
                    }
                  ],
                  "page_info": {
                    "end_cursor": "end_cursor",
                    "has_next_page": true,
                    "has_previous_page": true,
                    "start_cursor": "start_cursor"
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
        let expectedResponse = ListExperimentsResponse(
            data: [
                Experiment(
                    accountId: "account_id",
                    assignmentSeed: "assignment_seed",
                    bucketBy: Optional(Nullable<ExperimentBucketBy>.value(ExperimentBucketBy.user)),
                    configurationRevision: 1,
                    control: ExperimentControl(
                        relatedResource: Optional(ExperimentResourceReference(
                            id: "id",
                            object: ExperimentResourceReferenceObject.app
                        ))
                    ),
                    createdAt: Optional(Nullable<String>.value("created_at")),
                    createdBy: Optional(Nullable<String>.value("created_by")),
                    decisionMode: Optional(Nullable<ExperimentDecisionMode>.value(ExperimentDecisionMode.autopilot)),
                    endedAt: Optional(Nullable<String>.value("ended_at")),
                    findings: Optional(Nullable<String>.value("findings")),
                    flagKey: "flag_key",
                    hypothesis: Optional(Nullable<String>.value("hypothesis")),
                    id: "id",
                    kind: Optional(ExperimentKind.boolean),
                    metadata: Optional([
                        "metadata": "metadata"
                    ]),
                    name: "name",
                    relatedResource: ExperimentResourceReference(
                        id: "id",
                        object: ExperimentResourceReferenceObject.app
                    ),
                    startedAt: Optional(Nullable<String>.value("started_at")),
                    status: ExperimentStatus.draft,
                    targetStats: Optional(Nullable<[ExperimentStat]>.value([
                        ExperimentStat(
                            direction: ExperimentStatDirection.up,
                            estimate: Nullable<Double>.value(1.1),
                            metric: "metric",
                            params: [
                                "params": "params"
                            ]
                        ),
                        ExperimentStat(
                            direction: ExperimentStatDirection.up,
                            estimate: Nullable<Double>.value(1.1),
                            metric: "metric",
                            params: [
                                "params": "params"
                            ]
                        )
                    ])),
                    targetingRules: [
                        ExperimentTargetingRulesItem(
                            conditions: [
                                ExperimentTargetingRulesItemConditionsItem(
                                    field: Optional(Nullable<String>.value("field")),
                                    operator: ExperimentTargetingRulesItemConditionsItemOperator.any,
                                    type: ExperimentTargetingRulesItemConditionsItemType.userId,
                                    value: JSONValue.object(
                                        [
                                            "key": JSONValue.string("value")
                                        ]
                                    )
                                ),
                                ExperimentTargetingRulesItemConditionsItem(
                                    field: Optional(Nullable<String>.value("field")),
                                    operator: ExperimentTargetingRulesItemConditionsItemOperator.any,
                                    type: ExperimentTargetingRulesItemConditionsItemType.userId,
                                    value: JSONValue.object(
                                        [
                                            "key": JSONValue.string("value")
                                        ]
                                    )
                                )
                            ],
                            passPercentage: Optional(100),
                            type: Optional(ExperimentTargetingRulesItemType.include)
                        ),
                        ExperimentTargetingRulesItem(
                            conditions: [
                                ExperimentTargetingRulesItemConditionsItem(
                                    field: Optional(Nullable<String>.value("field")),
                                    operator: ExperimentTargetingRulesItemConditionsItemOperator.any,
                                    type: ExperimentTargetingRulesItemConditionsItemType.userId,
                                    value: JSONValue.object(
                                        [
                                            "key": JSONValue.string("value")
                                        ]
                                    )
                                ),
                                ExperimentTargetingRulesItemConditionsItem(
                                    field: Optional(Nullable<String>.value("field")),
                                    operator: ExperimentTargetingRulesItemConditionsItemOperator.any,
                                    type: ExperimentTargetingRulesItemConditionsItemType.userId,
                                    value: JSONValue.object(
                                        [
                                            "key": JSONValue.string("value")
                                        ]
                                    )
                                )
                            ],
                            passPercentage: Optional(100),
                            type: Optional(ExperimentTargetingRulesItemType.include)
                        )
                    ],
                    updatedAt: Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    variants: [
                        ExperimentVariantsItem(
                            name: "name",
                            ranges: Optional([
                                [
                                    1,
                                    1
                                ],
                                [
                                    1,
                                    1
                                ]
                            ]),
                            relatedResource: Optional(ExperimentResourceReference(
                                id: "id",
                                object: ExperimentResourceReferenceObject.app
                            )),
                            weight: 1
                        ),
                        ExperimentVariantsItem(
                            name: "name",
                            ranges: Optional([
                                [
                                    1,
                                    1
                                ],
                                [
                                    1,
                                    1
                                ]
                            ]),
                            relatedResource: Optional(ExperimentResourceReference(
                                id: "id",
                                object: ExperimentResourceReferenceObject.app
                            )),
                            weight: 1
                        )
                    ],
                    winningArm: Optional(Nullable<String>.value("winning_arm"))
                ),
                Experiment(
                    accountId: "account_id",
                    assignmentSeed: "assignment_seed",
                    bucketBy: Optional(Nullable<ExperimentBucketBy>.value(ExperimentBucketBy.user)),
                    configurationRevision: 1,
                    control: ExperimentControl(
                        relatedResource: Optional(ExperimentResourceReference(
                            id: "id",
                            object: ExperimentResourceReferenceObject.app
                        ))
                    ),
                    createdAt: Optional(Nullable<String>.value("created_at")),
                    createdBy: Optional(Nullable<String>.value("created_by")),
                    decisionMode: Optional(Nullable<ExperimentDecisionMode>.value(ExperimentDecisionMode.autopilot)),
                    endedAt: Optional(Nullable<String>.value("ended_at")),
                    findings: Optional(Nullable<String>.value("findings")),
                    flagKey: "flag_key",
                    hypothesis: Optional(Nullable<String>.value("hypothesis")),
                    id: "id",
                    kind: Optional(ExperimentKind.boolean),
                    metadata: Optional([
                        "metadata": "metadata"
                    ]),
                    name: "name",
                    relatedResource: ExperimentResourceReference(
                        id: "id",
                        object: ExperimentResourceReferenceObject.app
                    ),
                    startedAt: Optional(Nullable<String>.value("started_at")),
                    status: ExperimentStatus.draft,
                    targetStats: Optional(Nullable<[ExperimentStat]>.value([
                        ExperimentStat(
                            direction: ExperimentStatDirection.up,
                            estimate: Nullable<Double>.value(1.1),
                            metric: "metric",
                            params: [
                                "params": "params"
                            ]
                        ),
                        ExperimentStat(
                            direction: ExperimentStatDirection.up,
                            estimate: Nullable<Double>.value(1.1),
                            metric: "metric",
                            params: [
                                "params": "params"
                            ]
                        )
                    ])),
                    targetingRules: [
                        ExperimentTargetingRulesItem(
                            conditions: [
                                ExperimentTargetingRulesItemConditionsItem(
                                    field: Optional(Nullable<String>.value("field")),
                                    operator: ExperimentTargetingRulesItemConditionsItemOperator.any,
                                    type: ExperimentTargetingRulesItemConditionsItemType.userId,
                                    value: JSONValue.object(
                                        [
                                            "key": JSONValue.string("value")
                                        ]
                                    )
                                ),
                                ExperimentTargetingRulesItemConditionsItem(
                                    field: Optional(Nullable<String>.value("field")),
                                    operator: ExperimentTargetingRulesItemConditionsItemOperator.any,
                                    type: ExperimentTargetingRulesItemConditionsItemType.userId,
                                    value: JSONValue.object(
                                        [
                                            "key": JSONValue.string("value")
                                        ]
                                    )
                                )
                            ],
                            passPercentage: Optional(100),
                            type: Optional(ExperimentTargetingRulesItemType.include)
                        ),
                        ExperimentTargetingRulesItem(
                            conditions: [
                                ExperimentTargetingRulesItemConditionsItem(
                                    field: Optional(Nullable<String>.value("field")),
                                    operator: ExperimentTargetingRulesItemConditionsItemOperator.any,
                                    type: ExperimentTargetingRulesItemConditionsItemType.userId,
                                    value: JSONValue.object(
                                        [
                                            "key": JSONValue.string("value")
                                        ]
                                    )
                                ),
                                ExperimentTargetingRulesItemConditionsItem(
                                    field: Optional(Nullable<String>.value("field")),
                                    operator: ExperimentTargetingRulesItemConditionsItemOperator.any,
                                    type: ExperimentTargetingRulesItemConditionsItemType.userId,
                                    value: JSONValue.object(
                                        [
                                            "key": JSONValue.string("value")
                                        ]
                                    )
                                )
                            ],
                            passPercentage: Optional(100),
                            type: Optional(ExperimentTargetingRulesItemType.include)
                        )
                    ],
                    updatedAt: Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    variants: [
                        ExperimentVariantsItem(
                            name: "name",
                            ranges: Optional([
                                [
                                    1,
                                    1
                                ],
                                [
                                    1,
                                    1
                                ]
                            ]),
                            relatedResource: Optional(ExperimentResourceReference(
                                id: "id",
                                object: ExperimentResourceReferenceObject.app
                            )),
                            weight: 1
                        ),
                        ExperimentVariantsItem(
                            name: "name",
                            ranges: Optional([
                                [
                                    1,
                                    1
                                ],
                                [
                                    1,
                                    1
                                ]
                            ]),
                            relatedResource: Optional(ExperimentResourceReference(
                                id: "id",
                                object: ExperimentResourceReferenceObject.app
                            )),
                            weight: 1
                        )
                    ],
                    winningArm: Optional(Nullable<String>.value("winning_arm"))
                )
            ],
            pageInfo: ListExperimentsResponsePageInfo(
                endCursor: Nullable<String>.value("end_cursor"),
                hasNextPage: true,
                hasPreviousPage: true,
                startCursor: Nullable<String>.value("start_cursor")
            )
        )
        let response = try await client.experiments.list(requestOptions: RequestOptions(additionalHeaders: stub.headers))
        try #require(response == expectedResponse)
    }

    @Test func create1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "account_id": "biz_xxxxxxxxxxxxxx",
                  "assignment_seed": "checkout_redesign_v21768435200",
                  "bucket_by": "user",
                  "configuration_revision": 1,
                  "control": {
                    "related_resource": {
                      "id": "id",
                      "object": "app"
                    }
                  },
                  "created_at": "2026-01-01T12:00:00.000Z",
                  "created_by": "user_xxxxxxxxxxxxxx",
                  "decision_mode": "autopilot",
                  "ended_at": "2026-01-01T12:00:00.000Z",
                  "findings": "Treatment lifted conversion 8%",
                  "flag_key": "checkout_redesign_v2",
                  "hypothesis": "Showing ceramic coating photos will increase detailing bookings",
                  "id": "expt_xxxxxxxxxxxxxx",
                  "kind": "boolean",
                  "metadata": {
                    "key": "value"
                  },
                  "name": "Ceramic Coating Photo Test",
                  "related_resource": {
                    "id": "id",
                    "object": "app"
                  },
                  "started_at": "2026-01-01T12:00:00.000Z",
                  "status": "draft",
                  "target_stats": [
                    {
                      "direction": "up",
                      "estimate": 1.1,
                      "metric": "funnel",
                      "params": {
                        "breakdown_by": "variant",
                        "compare_to": "control",
                        "confidence_level": "0.95",
                        "conversion_window": "24h",
                        "mature_only": "true",
                        "steps[1][event]": "experiment.exposure",
                        "steps[2][event]": "payment.completed"
                      }
                    }
                  ],
                  "targeting_rules": [
                    {
                      "conditions": [],
                      "pass_percentage": 1.1,
                      "type": "include"
                    }
                  ],
                  "updated_at": "2026-01-01T12:00:00Z",
                  "variants": [
                    {
                      "name": "treatment",
                      "ranges": [
                        [
                          0,
                          50
                        ]
                      ],
                      "related_resource": {
                        "id": "id",
                        "object": "app"
                      },
                      "weight": 50
                    }
                  ],
                  "winning_arm": "treatment"
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = Experiment(
            accountId: "biz_xxxxxxxxxxxxxx",
            assignmentSeed: "checkout_redesign_v21768435200",
            bucketBy: Optional(Nullable<ExperimentBucketBy>.value(ExperimentBucketBy.user)),
            configurationRevision: 1,
            control: ExperimentControl(
                relatedResource: Optional(ExperimentResourceReference(
                    id: "id",
                    object: ExperimentResourceReferenceObject.app
                ))
            ),
            createdAt: Optional(Nullable<String>.value("2026-01-01T12:00:00.000Z")),
            createdBy: Optional(Nullable<String>.value("user_xxxxxxxxxxxxxx")),
            decisionMode: Optional(Nullable<ExperimentDecisionMode>.value(ExperimentDecisionMode.autopilot)),
            endedAt: Optional(Nullable<String>.value("2026-01-01T12:00:00.000Z")),
            findings: Optional(Nullable<String>.value("Treatment lifted conversion 8%")),
            flagKey: "checkout_redesign_v2",
            hypothesis: Optional(Nullable<String>.value("Showing ceramic coating photos will increase detailing bookings")),
            id: "expt_xxxxxxxxxxxxxx",
            kind: Optional(ExperimentKind.boolean),
            metadata: Optional([
                "key": "value"
            ]),
            name: "Ceramic Coating Photo Test",
            relatedResource: ExperimentResourceReference(
                id: "id",
                object: ExperimentResourceReferenceObject.app
            ),
            startedAt: Optional(Nullable<String>.value("2026-01-01T12:00:00.000Z")),
            status: ExperimentStatus.draft,
            targetStats: Optional(Nullable<[ExperimentStat]>.value([
                ExperimentStat(
                    direction: ExperimentStatDirection.up,
                    estimate: Nullable<Double>.value(1.1),
                    metric: "funnel",
                    params: [
                        "breakdown_by": "variant", 
                        "compare_to": "control", 
                        "confidence_level": "0.95", 
                        "conversion_window": "24h", 
                        "mature_only": "true", 
                        "steps[1][event]": "experiment.exposure", 
                        "steps[2][event]": "payment.completed"
                    ]
                )
            ])),
            targetingRules: [
                ExperimentTargetingRulesItem(
                    conditions: [],
                    passPercentage: Optional(1.1),
                    type: Optional(ExperimentTargetingRulesItemType.include)
                )
            ],
            updatedAt: Nullable<Date>.value(try! Date("2026-01-01T12:00:00Z", strategy: .iso8601)),
            variants: [
                ExperimentVariantsItem(
                    name: "treatment",
                    ranges: Optional([
                        [
                            0,
                            50
                        ]
                    ]),
                    relatedResource: Optional(ExperimentResourceReference(
                        id: "id",
                        object: ExperimentResourceReferenceObject.app
                    )),
                    weight: 50
                )
            ],
            winningArm: Optional(Nullable<String>.value("treatment"))
        )
        let response = try await client.experiments.create(
            request: .init(
                accountId: "biz_xxxxxxxxxxxxxx",
                flagKey: "checkout_redesign_v2"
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
                  "account_id": "account_id",
                  "assignment_seed": "assignment_seed",
                  "bucket_by": "user",
                  "configuration_revision": 1,
                  "control": {
                    "related_resource": {
                      "id": "id",
                      "object": "app"
                    }
                  },
                  "created_at": "created_at",
                  "created_by": "created_by",
                  "decision_mode": "autopilot",
                  "ended_at": "ended_at",
                  "findings": "findings",
                  "flag_key": "flag_key",
                  "hypothesis": "hypothesis",
                  "id": "id",
                  "kind": "boolean",
                  "metadata": {
                    "metadata": "metadata"
                  },
                  "name": "name",
                  "related_resource": {
                    "id": "id",
                    "object": "app"
                  },
                  "started_at": "started_at",
                  "status": "draft",
                  "target_stats": [
                    {
                      "direction": "up",
                      "estimate": 1.1,
                      "metric": "metric",
                      "params": {
                        "params": "params"
                      }
                    },
                    {
                      "direction": "up",
                      "estimate": 1.1,
                      "metric": "metric",
                      "params": {
                        "params": "params"
                      }
                    }
                  ],
                  "targeting_rules": [
                    {
                      "conditions": [
                        {
                          "field": "field",
                          "operator": "any",
                          "type": "user_id",
                          "value": {
                            "key": "value"
                          }
                        },
                        {
                          "field": "field",
                          "operator": "any",
                          "type": "user_id",
                          "value": {
                            "key": "value"
                          }
                        }
                      ],
                      "pass_percentage": 100,
                      "type": "include"
                    },
                    {
                      "conditions": [
                        {
                          "field": "field",
                          "operator": "any",
                          "type": "user_id",
                          "value": {
                            "key": "value"
                          }
                        },
                        {
                          "field": "field",
                          "operator": "any",
                          "type": "user_id",
                          "value": {
                            "key": "value"
                          }
                        }
                      ],
                      "pass_percentage": 100,
                      "type": "include"
                    }
                  ],
                  "updated_at": "2024-01-15T09:30:00Z",
                  "variants": [
                    {
                      "name": "name",
                      "ranges": [
                        [
                          1,
                          1
                        ],
                        [
                          1,
                          1
                        ]
                      ],
                      "related_resource": {
                        "id": "id",
                        "object": "app"
                      },
                      "weight": 1
                    },
                    {
                      "name": "name",
                      "ranges": [
                        [
                          1,
                          1
                        ],
                        [
                          1,
                          1
                        ]
                      ],
                      "related_resource": {
                        "id": "id",
                        "object": "app"
                      },
                      "weight": 1
                    }
                  ],
                  "winning_arm": "winning_arm"
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = Experiment(
            accountId: "account_id",
            assignmentSeed: "assignment_seed",
            bucketBy: Optional(Nullable<ExperimentBucketBy>.value(ExperimentBucketBy.user)),
            configurationRevision: 1,
            control: ExperimentControl(
                relatedResource: Optional(ExperimentResourceReference(
                    id: "id",
                    object: ExperimentResourceReferenceObject.app
                ))
            ),
            createdAt: Optional(Nullable<String>.value("created_at")),
            createdBy: Optional(Nullable<String>.value("created_by")),
            decisionMode: Optional(Nullable<ExperimentDecisionMode>.value(ExperimentDecisionMode.autopilot)),
            endedAt: Optional(Nullable<String>.value("ended_at")),
            findings: Optional(Nullable<String>.value("findings")),
            flagKey: "flag_key",
            hypothesis: Optional(Nullable<String>.value("hypothesis")),
            id: "id",
            kind: Optional(ExperimentKind.boolean),
            metadata: Optional([
                "metadata": "metadata"
            ]),
            name: "name",
            relatedResource: ExperimentResourceReference(
                id: "id",
                object: ExperimentResourceReferenceObject.app
            ),
            startedAt: Optional(Nullable<String>.value("started_at")),
            status: ExperimentStatus.draft,
            targetStats: Optional(Nullable<[ExperimentStat]>.value([
                ExperimentStat(
                    direction: ExperimentStatDirection.up,
                    estimate: Nullable<Double>.value(1.1),
                    metric: "metric",
                    params: [
                        "params": "params"
                    ]
                ),
                ExperimentStat(
                    direction: ExperimentStatDirection.up,
                    estimate: Nullable<Double>.value(1.1),
                    metric: "metric",
                    params: [
                        "params": "params"
                    ]
                )
            ])),
            targetingRules: [
                ExperimentTargetingRulesItem(
                    conditions: [
                        ExperimentTargetingRulesItemConditionsItem(
                            field: Optional(Nullable<String>.value("field")),
                            operator: ExperimentTargetingRulesItemConditionsItemOperator.any,
                            type: ExperimentTargetingRulesItemConditionsItemType.userId,
                            value: JSONValue.object(
                                [
                                    "key": JSONValue.string("value")
                                ]
                            )
                        ),
                        ExperimentTargetingRulesItemConditionsItem(
                            field: Optional(Nullable<String>.value("field")),
                            operator: ExperimentTargetingRulesItemConditionsItemOperator.any,
                            type: ExperimentTargetingRulesItemConditionsItemType.userId,
                            value: JSONValue.object(
                                [
                                    "key": JSONValue.string("value")
                                ]
                            )
                        )
                    ],
                    passPercentage: Optional(100),
                    type: Optional(ExperimentTargetingRulesItemType.include)
                ),
                ExperimentTargetingRulesItem(
                    conditions: [
                        ExperimentTargetingRulesItemConditionsItem(
                            field: Optional(Nullable<String>.value("field")),
                            operator: ExperimentTargetingRulesItemConditionsItemOperator.any,
                            type: ExperimentTargetingRulesItemConditionsItemType.userId,
                            value: JSONValue.object(
                                [
                                    "key": JSONValue.string("value")
                                ]
                            )
                        ),
                        ExperimentTargetingRulesItemConditionsItem(
                            field: Optional(Nullable<String>.value("field")),
                            operator: ExperimentTargetingRulesItemConditionsItemOperator.any,
                            type: ExperimentTargetingRulesItemConditionsItemType.userId,
                            value: JSONValue.object(
                                [
                                    "key": JSONValue.string("value")
                                ]
                            )
                        )
                    ],
                    passPercentage: Optional(100),
                    type: Optional(ExperimentTargetingRulesItemType.include)
                )
            ],
            updatedAt: Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
            variants: [
                ExperimentVariantsItem(
                    name: "name",
                    ranges: Optional([
                        [
                            1,
                            1
                        ],
                        [
                            1,
                            1
                        ]
                    ]),
                    relatedResource: Optional(ExperimentResourceReference(
                        id: "id",
                        object: ExperimentResourceReferenceObject.app
                    )),
                    weight: 1
                ),
                ExperimentVariantsItem(
                    name: "name",
                    ranges: Optional([
                        [
                            1,
                            1
                        ],
                        [
                            1,
                            1
                        ]
                    ]),
                    relatedResource: Optional(ExperimentResourceReference(
                        id: "id",
                        object: ExperimentResourceReferenceObject.app
                    )),
                    weight: 1
                )
            ],
            winningArm: Optional(Nullable<String>.value("winning_arm"))
        )
        let response = try await client.experiments.create(
            request: .init(
                accountId: "account_id",
                flagKey: "flag_key"
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func exposures1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "configuration_revision": 1,
                  "enabled": true,
                  "experiment_id": "experiment_id",
                  "flag_key": "checkout_redesign",
                  "related_resource": {
                    "id": "id",
                    "object": "app"
                  },
                  "variant": "treatment"
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = ExposuresExperimentsResponse.experimentExposure(
            ExperimentExposure(
                configurationRevision: Optional(1),
                enabled: true,
                experimentId: Optional("experiment_id"),
                flagKey: Optional("checkout_redesign"),
                relatedResource: Optional(ExperimentResourceReference(
                    id: "id",
                    object: ExperimentResourceReferenceObject.app
                )),
                variant: Nullable<String>.value("treatment")
            )
        )
        let response = try await client.experiments.exposures(requestOptions: RequestOptions(additionalHeaders: stub.headers))
        try #require(response == expectedResponse)
    }

    @Test func exposures2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "configuration_revision": 1,
                  "enabled": true,
                  "experiment_id": "experiment_id",
                  "flag_key": "flag_key",
                  "related_resource": {
                    "id": "id",
                    "object": "app"
                  },
                  "variant": "variant"
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = ExposuresExperimentsResponse.experimentExposure(
            ExperimentExposure(
                configurationRevision: Optional(1),
                enabled: true,
                experimentId: Optional("experiment_id"),
                flagKey: Optional("flag_key"),
                relatedResource: Optional(ExperimentResourceReference(
                    id: "id",
                    object: ExperimentResourceReferenceObject.app
                )),
                variant: Nullable<String>.value("variant")
            )
        )
        let response = try await client.experiments.exposures(requestOptions: RequestOptions(additionalHeaders: stub.headers))
        try #require(response == expectedResponse)
    }

    @Test func retrieve1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "account_id": "biz_xxxxxxxxxxxxxx",
                  "assignment_seed": "checkout_redesign_v21768435200",
                  "bucket_by": "user",
                  "configuration_revision": 1,
                  "control": {
                    "related_resource": {
                      "id": "id",
                      "object": "app"
                    }
                  },
                  "created_at": "2026-01-01T12:00:00.000Z",
                  "created_by": "user_xxxxxxxxxxxxxx",
                  "decision_mode": "autopilot",
                  "ended_at": "2026-01-01T12:00:00.000Z",
                  "findings": "Treatment lifted conversion 8%",
                  "flag_key": "checkout_redesign_v2",
                  "hypothesis": "Showing ceramic coating photos will increase detailing bookings",
                  "id": "expt_xxxxxxxxxxxxxx",
                  "kind": "boolean",
                  "metadata": {
                    "key": "value"
                  },
                  "name": "Ceramic Coating Photo Test",
                  "related_resource": {
                    "id": "id",
                    "object": "app"
                  },
                  "started_at": "2026-01-01T12:00:00.000Z",
                  "status": "draft",
                  "target_stats": [
                    {
                      "direction": "up",
                      "estimate": 1.1,
                      "metric": "funnel",
                      "params": {
                        "breakdown_by": "variant",
                        "compare_to": "control",
                        "confidence_level": "0.95",
                        "conversion_window": "24h",
                        "mature_only": "true",
                        "steps[1][event]": "experiment.exposure",
                        "steps[2][event]": "payment.completed"
                      }
                    }
                  ],
                  "targeting_rules": [
                    {
                      "conditions": [],
                      "pass_percentage": 1.1,
                      "type": "include"
                    }
                  ],
                  "updated_at": "2026-01-01T12:00:00Z",
                  "variants": [
                    {
                      "name": "treatment",
                      "ranges": [
                        [
                          0,
                          50
                        ]
                      ],
                      "related_resource": {
                        "id": "id",
                        "object": "app"
                      },
                      "weight": 50
                    }
                  ],
                  "winning_arm": "treatment"
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = Experiment(
            accountId: "biz_xxxxxxxxxxxxxx",
            assignmentSeed: "checkout_redesign_v21768435200",
            bucketBy: Optional(Nullable<ExperimentBucketBy>.value(ExperimentBucketBy.user)),
            configurationRevision: 1,
            control: ExperimentControl(
                relatedResource: Optional(ExperimentResourceReference(
                    id: "id",
                    object: ExperimentResourceReferenceObject.app
                ))
            ),
            createdAt: Optional(Nullable<String>.value("2026-01-01T12:00:00.000Z")),
            createdBy: Optional(Nullable<String>.value("user_xxxxxxxxxxxxxx")),
            decisionMode: Optional(Nullable<ExperimentDecisionMode>.value(ExperimentDecisionMode.autopilot)),
            endedAt: Optional(Nullable<String>.value("2026-01-01T12:00:00.000Z")),
            findings: Optional(Nullable<String>.value("Treatment lifted conversion 8%")),
            flagKey: "checkout_redesign_v2",
            hypothesis: Optional(Nullable<String>.value("Showing ceramic coating photos will increase detailing bookings")),
            id: "expt_xxxxxxxxxxxxxx",
            kind: Optional(ExperimentKind.boolean),
            metadata: Optional([
                "key": "value"
            ]),
            name: "Ceramic Coating Photo Test",
            relatedResource: ExperimentResourceReference(
                id: "id",
                object: ExperimentResourceReferenceObject.app
            ),
            startedAt: Optional(Nullable<String>.value("2026-01-01T12:00:00.000Z")),
            status: ExperimentStatus.draft,
            targetStats: Optional(Nullable<[ExperimentStat]>.value([
                ExperimentStat(
                    direction: ExperimentStatDirection.up,
                    estimate: Nullable<Double>.value(1.1),
                    metric: "funnel",
                    params: [
                        "breakdown_by": "variant", 
                        "compare_to": "control", 
                        "confidence_level": "0.95", 
                        "conversion_window": "24h", 
                        "mature_only": "true", 
                        "steps[1][event]": "experiment.exposure", 
                        "steps[2][event]": "payment.completed"
                    ]
                )
            ])),
            targetingRules: [
                ExperimentTargetingRulesItem(
                    conditions: [],
                    passPercentage: Optional(1.1),
                    type: Optional(ExperimentTargetingRulesItemType.include)
                )
            ],
            updatedAt: Nullable<Date>.value(try! Date("2026-01-01T12:00:00Z", strategy: .iso8601)),
            variants: [
                ExperimentVariantsItem(
                    name: "treatment",
                    ranges: Optional([
                        [
                            0,
                            50
                        ]
                    ]),
                    relatedResource: Optional(ExperimentResourceReference(
                        id: "id",
                        object: ExperimentResourceReferenceObject.app
                    )),
                    weight: 50
                )
            ],
            winningArm: Optional(Nullable<String>.value("treatment"))
        )
        let response = try await client.experiments.retrieve(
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
                  "account_id": "account_id",
                  "assignment_seed": "assignment_seed",
                  "bucket_by": "user",
                  "configuration_revision": 1,
                  "control": {
                    "related_resource": {
                      "id": "id",
                      "object": "app"
                    }
                  },
                  "created_at": "created_at",
                  "created_by": "created_by",
                  "decision_mode": "autopilot",
                  "ended_at": "ended_at",
                  "findings": "findings",
                  "flag_key": "flag_key",
                  "hypothesis": "hypothesis",
                  "id": "id",
                  "kind": "boolean",
                  "metadata": {
                    "metadata": "metadata"
                  },
                  "name": "name",
                  "related_resource": {
                    "id": "id",
                    "object": "app"
                  },
                  "started_at": "started_at",
                  "status": "draft",
                  "target_stats": [
                    {
                      "direction": "up",
                      "estimate": 1.1,
                      "metric": "metric",
                      "params": {
                        "params": "params"
                      }
                    },
                    {
                      "direction": "up",
                      "estimate": 1.1,
                      "metric": "metric",
                      "params": {
                        "params": "params"
                      }
                    }
                  ],
                  "targeting_rules": [
                    {
                      "conditions": [
                        {
                          "field": "field",
                          "operator": "any",
                          "type": "user_id",
                          "value": {
                            "key": "value"
                          }
                        },
                        {
                          "field": "field",
                          "operator": "any",
                          "type": "user_id",
                          "value": {
                            "key": "value"
                          }
                        }
                      ],
                      "pass_percentage": 100,
                      "type": "include"
                    },
                    {
                      "conditions": [
                        {
                          "field": "field",
                          "operator": "any",
                          "type": "user_id",
                          "value": {
                            "key": "value"
                          }
                        },
                        {
                          "field": "field",
                          "operator": "any",
                          "type": "user_id",
                          "value": {
                            "key": "value"
                          }
                        }
                      ],
                      "pass_percentage": 100,
                      "type": "include"
                    }
                  ],
                  "updated_at": "2024-01-15T09:30:00Z",
                  "variants": [
                    {
                      "name": "name",
                      "ranges": [
                        [
                          1,
                          1
                        ],
                        [
                          1,
                          1
                        ]
                      ],
                      "related_resource": {
                        "id": "id",
                        "object": "app"
                      },
                      "weight": 1
                    },
                    {
                      "name": "name",
                      "ranges": [
                        [
                          1,
                          1
                        ],
                        [
                          1,
                          1
                        ]
                      ],
                      "related_resource": {
                        "id": "id",
                        "object": "app"
                      },
                      "weight": 1
                    }
                  ],
                  "winning_arm": "winning_arm"
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = Experiment(
            accountId: "account_id",
            assignmentSeed: "assignment_seed",
            bucketBy: Optional(Nullable<ExperimentBucketBy>.value(ExperimentBucketBy.user)),
            configurationRevision: 1,
            control: ExperimentControl(
                relatedResource: Optional(ExperimentResourceReference(
                    id: "id",
                    object: ExperimentResourceReferenceObject.app
                ))
            ),
            createdAt: Optional(Nullable<String>.value("created_at")),
            createdBy: Optional(Nullable<String>.value("created_by")),
            decisionMode: Optional(Nullable<ExperimentDecisionMode>.value(ExperimentDecisionMode.autopilot)),
            endedAt: Optional(Nullable<String>.value("ended_at")),
            findings: Optional(Nullable<String>.value("findings")),
            flagKey: "flag_key",
            hypothesis: Optional(Nullable<String>.value("hypothesis")),
            id: "id",
            kind: Optional(ExperimentKind.boolean),
            metadata: Optional([
                "metadata": "metadata"
            ]),
            name: "name",
            relatedResource: ExperimentResourceReference(
                id: "id",
                object: ExperimentResourceReferenceObject.app
            ),
            startedAt: Optional(Nullable<String>.value("started_at")),
            status: ExperimentStatus.draft,
            targetStats: Optional(Nullable<[ExperimentStat]>.value([
                ExperimentStat(
                    direction: ExperimentStatDirection.up,
                    estimate: Nullable<Double>.value(1.1),
                    metric: "metric",
                    params: [
                        "params": "params"
                    ]
                ),
                ExperimentStat(
                    direction: ExperimentStatDirection.up,
                    estimate: Nullable<Double>.value(1.1),
                    metric: "metric",
                    params: [
                        "params": "params"
                    ]
                )
            ])),
            targetingRules: [
                ExperimentTargetingRulesItem(
                    conditions: [
                        ExperimentTargetingRulesItemConditionsItem(
                            field: Optional(Nullable<String>.value("field")),
                            operator: ExperimentTargetingRulesItemConditionsItemOperator.any,
                            type: ExperimentTargetingRulesItemConditionsItemType.userId,
                            value: JSONValue.object(
                                [
                                    "key": JSONValue.string("value")
                                ]
                            )
                        ),
                        ExperimentTargetingRulesItemConditionsItem(
                            field: Optional(Nullable<String>.value("field")),
                            operator: ExperimentTargetingRulesItemConditionsItemOperator.any,
                            type: ExperimentTargetingRulesItemConditionsItemType.userId,
                            value: JSONValue.object(
                                [
                                    "key": JSONValue.string("value")
                                ]
                            )
                        )
                    ],
                    passPercentage: Optional(100),
                    type: Optional(ExperimentTargetingRulesItemType.include)
                ),
                ExperimentTargetingRulesItem(
                    conditions: [
                        ExperimentTargetingRulesItemConditionsItem(
                            field: Optional(Nullable<String>.value("field")),
                            operator: ExperimentTargetingRulesItemConditionsItemOperator.any,
                            type: ExperimentTargetingRulesItemConditionsItemType.userId,
                            value: JSONValue.object(
                                [
                                    "key": JSONValue.string("value")
                                ]
                            )
                        ),
                        ExperimentTargetingRulesItemConditionsItem(
                            field: Optional(Nullable<String>.value("field")),
                            operator: ExperimentTargetingRulesItemConditionsItemOperator.any,
                            type: ExperimentTargetingRulesItemConditionsItemType.userId,
                            value: JSONValue.object(
                                [
                                    "key": JSONValue.string("value")
                                ]
                            )
                        )
                    ],
                    passPercentage: Optional(100),
                    type: Optional(ExperimentTargetingRulesItemType.include)
                )
            ],
            updatedAt: Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
            variants: [
                ExperimentVariantsItem(
                    name: "name",
                    ranges: Optional([
                        [
                            1,
                            1
                        ],
                        [
                            1,
                            1
                        ]
                    ]),
                    relatedResource: Optional(ExperimentResourceReference(
                        id: "id",
                        object: ExperimentResourceReferenceObject.app
                    )),
                    weight: 1
                ),
                ExperimentVariantsItem(
                    name: "name",
                    ranges: Optional([
                        [
                            1,
                            1
                        ],
                        [
                            1,
                            1
                        ]
                    ]),
                    relatedResource: Optional(ExperimentResourceReference(
                        id: "id",
                        object: ExperimentResourceReferenceObject.app
                    )),
                    weight: 1
                )
            ],
            winningArm: Optional(Nullable<String>.value("winning_arm"))
        )
        let response = try await client.experiments.retrieve(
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
                  "account_id": "biz_xxxxxxxxxxxxxx",
                  "assignment_seed": "checkout_redesign_v21768435200",
                  "bucket_by": "user",
                  "configuration_revision": 1,
                  "control": {
                    "related_resource": {
                      "id": "id",
                      "object": "app"
                    }
                  },
                  "created_at": "2026-01-01T12:00:00.000Z",
                  "created_by": "user_xxxxxxxxxxxxxx",
                  "decision_mode": "autopilot",
                  "ended_at": "2026-01-01T12:00:00.000Z",
                  "findings": "Treatment lifted conversion 8%",
                  "flag_key": "checkout_redesign_v2",
                  "hypothesis": "Showing ceramic coating photos will increase detailing bookings",
                  "id": "expt_xxxxxxxxxxxxxx",
                  "kind": "boolean",
                  "metadata": {
                    "key": "value"
                  },
                  "name": "Ceramic Coating Photo Test",
                  "related_resource": {
                    "id": "id",
                    "object": "app"
                  },
                  "started_at": "2026-01-01T12:00:00.000Z",
                  "status": "draft",
                  "target_stats": [
                    {
                      "direction": "up",
                      "estimate": 1.1,
                      "metric": "funnel",
                      "params": {
                        "breakdown_by": "variant",
                        "compare_to": "control",
                        "confidence_level": "0.95",
                        "conversion_window": "24h",
                        "mature_only": "true",
                        "steps[1][event]": "experiment.exposure",
                        "steps[2][event]": "payment.completed"
                      }
                    }
                  ],
                  "targeting_rules": [
                    {
                      "conditions": [],
                      "pass_percentage": 1.1,
                      "type": "include"
                    }
                  ],
                  "updated_at": "2026-01-01T12:00:00Z",
                  "variants": [
                    {
                      "name": "treatment",
                      "ranges": [
                        [
                          0,
                          50
                        ]
                      ],
                      "related_resource": {
                        "id": "id",
                        "object": "app"
                      },
                      "weight": 50
                    }
                  ],
                  "winning_arm": "treatment"
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = Experiment(
            accountId: "biz_xxxxxxxxxxxxxx",
            assignmentSeed: "checkout_redesign_v21768435200",
            bucketBy: Optional(Nullable<ExperimentBucketBy>.value(ExperimentBucketBy.user)),
            configurationRevision: 1,
            control: ExperimentControl(
                relatedResource: Optional(ExperimentResourceReference(
                    id: "id",
                    object: ExperimentResourceReferenceObject.app
                ))
            ),
            createdAt: Optional(Nullable<String>.value("2026-01-01T12:00:00.000Z")),
            createdBy: Optional(Nullable<String>.value("user_xxxxxxxxxxxxxx")),
            decisionMode: Optional(Nullable<ExperimentDecisionMode>.value(ExperimentDecisionMode.autopilot)),
            endedAt: Optional(Nullable<String>.value("2026-01-01T12:00:00.000Z")),
            findings: Optional(Nullable<String>.value("Treatment lifted conversion 8%")),
            flagKey: "checkout_redesign_v2",
            hypothesis: Optional(Nullable<String>.value("Showing ceramic coating photos will increase detailing bookings")),
            id: "expt_xxxxxxxxxxxxxx",
            kind: Optional(ExperimentKind.boolean),
            metadata: Optional([
                "key": "value"
            ]),
            name: "Ceramic Coating Photo Test",
            relatedResource: ExperimentResourceReference(
                id: "id",
                object: ExperimentResourceReferenceObject.app
            ),
            startedAt: Optional(Nullable<String>.value("2026-01-01T12:00:00.000Z")),
            status: ExperimentStatus.draft,
            targetStats: Optional(Nullable<[ExperimentStat]>.value([
                ExperimentStat(
                    direction: ExperimentStatDirection.up,
                    estimate: Nullable<Double>.value(1.1),
                    metric: "funnel",
                    params: [
                        "breakdown_by": "variant", 
                        "compare_to": "control", 
                        "confidence_level": "0.95", 
                        "conversion_window": "24h", 
                        "mature_only": "true", 
                        "steps[1][event]": "experiment.exposure", 
                        "steps[2][event]": "payment.completed"
                    ]
                )
            ])),
            targetingRules: [
                ExperimentTargetingRulesItem(
                    conditions: [],
                    passPercentage: Optional(1.1),
                    type: Optional(ExperimentTargetingRulesItemType.include)
                )
            ],
            updatedAt: Nullable<Date>.value(try! Date("2026-01-01T12:00:00Z", strategy: .iso8601)),
            variants: [
                ExperimentVariantsItem(
                    name: "treatment",
                    ranges: Optional([
                        [
                            0,
                            50
                        ]
                    ]),
                    relatedResource: Optional(ExperimentResourceReference(
                        id: "id",
                        object: ExperimentResourceReferenceObject.app
                    )),
                    weight: 50
                )
            ],
            winningArm: Optional(Nullable<String>.value("treatment"))
        )
        let response = try await client.experiments.update(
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
                  "account_id": "account_id",
                  "assignment_seed": "assignment_seed",
                  "bucket_by": "user",
                  "configuration_revision": 1,
                  "control": {
                    "related_resource": {
                      "id": "id",
                      "object": "app"
                    }
                  },
                  "created_at": "created_at",
                  "created_by": "created_by",
                  "decision_mode": "autopilot",
                  "ended_at": "ended_at",
                  "findings": "findings",
                  "flag_key": "flag_key",
                  "hypothesis": "hypothesis",
                  "id": "id",
                  "kind": "boolean",
                  "metadata": {
                    "metadata": "metadata"
                  },
                  "name": "name",
                  "related_resource": {
                    "id": "id",
                    "object": "app"
                  },
                  "started_at": "started_at",
                  "status": "draft",
                  "target_stats": [
                    {
                      "direction": "up",
                      "estimate": 1.1,
                      "metric": "metric",
                      "params": {
                        "params": "params"
                      }
                    },
                    {
                      "direction": "up",
                      "estimate": 1.1,
                      "metric": "metric",
                      "params": {
                        "params": "params"
                      }
                    }
                  ],
                  "targeting_rules": [
                    {
                      "conditions": [
                        {
                          "field": "field",
                          "operator": "any",
                          "type": "user_id",
                          "value": {
                            "key": "value"
                          }
                        },
                        {
                          "field": "field",
                          "operator": "any",
                          "type": "user_id",
                          "value": {
                            "key": "value"
                          }
                        }
                      ],
                      "pass_percentage": 100,
                      "type": "include"
                    },
                    {
                      "conditions": [
                        {
                          "field": "field",
                          "operator": "any",
                          "type": "user_id",
                          "value": {
                            "key": "value"
                          }
                        },
                        {
                          "field": "field",
                          "operator": "any",
                          "type": "user_id",
                          "value": {
                            "key": "value"
                          }
                        }
                      ],
                      "pass_percentage": 100,
                      "type": "include"
                    }
                  ],
                  "updated_at": "2024-01-15T09:30:00Z",
                  "variants": [
                    {
                      "name": "name",
                      "ranges": [
                        [
                          1,
                          1
                        ],
                        [
                          1,
                          1
                        ]
                      ],
                      "related_resource": {
                        "id": "id",
                        "object": "app"
                      },
                      "weight": 1
                    },
                    {
                      "name": "name",
                      "ranges": [
                        [
                          1,
                          1
                        ],
                        [
                          1,
                          1
                        ]
                      ],
                      "related_resource": {
                        "id": "id",
                        "object": "app"
                      },
                      "weight": 1
                    }
                  ],
                  "winning_arm": "winning_arm"
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = Experiment(
            accountId: "account_id",
            assignmentSeed: "assignment_seed",
            bucketBy: Optional(Nullable<ExperimentBucketBy>.value(ExperimentBucketBy.user)),
            configurationRevision: 1,
            control: ExperimentControl(
                relatedResource: Optional(ExperimentResourceReference(
                    id: "id",
                    object: ExperimentResourceReferenceObject.app
                ))
            ),
            createdAt: Optional(Nullable<String>.value("created_at")),
            createdBy: Optional(Nullable<String>.value("created_by")),
            decisionMode: Optional(Nullable<ExperimentDecisionMode>.value(ExperimentDecisionMode.autopilot)),
            endedAt: Optional(Nullable<String>.value("ended_at")),
            findings: Optional(Nullable<String>.value("findings")),
            flagKey: "flag_key",
            hypothesis: Optional(Nullable<String>.value("hypothesis")),
            id: "id",
            kind: Optional(ExperimentKind.boolean),
            metadata: Optional([
                "metadata": "metadata"
            ]),
            name: "name",
            relatedResource: ExperimentResourceReference(
                id: "id",
                object: ExperimentResourceReferenceObject.app
            ),
            startedAt: Optional(Nullable<String>.value("started_at")),
            status: ExperimentStatus.draft,
            targetStats: Optional(Nullable<[ExperimentStat]>.value([
                ExperimentStat(
                    direction: ExperimentStatDirection.up,
                    estimate: Nullable<Double>.value(1.1),
                    metric: "metric",
                    params: [
                        "params": "params"
                    ]
                ),
                ExperimentStat(
                    direction: ExperimentStatDirection.up,
                    estimate: Nullable<Double>.value(1.1),
                    metric: "metric",
                    params: [
                        "params": "params"
                    ]
                )
            ])),
            targetingRules: [
                ExperimentTargetingRulesItem(
                    conditions: [
                        ExperimentTargetingRulesItemConditionsItem(
                            field: Optional(Nullable<String>.value("field")),
                            operator: ExperimentTargetingRulesItemConditionsItemOperator.any,
                            type: ExperimentTargetingRulesItemConditionsItemType.userId,
                            value: JSONValue.object(
                                [
                                    "key": JSONValue.string("value")
                                ]
                            )
                        ),
                        ExperimentTargetingRulesItemConditionsItem(
                            field: Optional(Nullable<String>.value("field")),
                            operator: ExperimentTargetingRulesItemConditionsItemOperator.any,
                            type: ExperimentTargetingRulesItemConditionsItemType.userId,
                            value: JSONValue.object(
                                [
                                    "key": JSONValue.string("value")
                                ]
                            )
                        )
                    ],
                    passPercentage: Optional(100),
                    type: Optional(ExperimentTargetingRulesItemType.include)
                ),
                ExperimentTargetingRulesItem(
                    conditions: [
                        ExperimentTargetingRulesItemConditionsItem(
                            field: Optional(Nullable<String>.value("field")),
                            operator: ExperimentTargetingRulesItemConditionsItemOperator.any,
                            type: ExperimentTargetingRulesItemConditionsItemType.userId,
                            value: JSONValue.object(
                                [
                                    "key": JSONValue.string("value")
                                ]
                            )
                        ),
                        ExperimentTargetingRulesItemConditionsItem(
                            field: Optional(Nullable<String>.value("field")),
                            operator: ExperimentTargetingRulesItemConditionsItemOperator.any,
                            type: ExperimentTargetingRulesItemConditionsItemType.userId,
                            value: JSONValue.object(
                                [
                                    "key": JSONValue.string("value")
                                ]
                            )
                        )
                    ],
                    passPercentage: Optional(100),
                    type: Optional(ExperimentTargetingRulesItemType.include)
                )
            ],
            updatedAt: Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
            variants: [
                ExperimentVariantsItem(
                    name: "name",
                    ranges: Optional([
                        [
                            1,
                            1
                        ],
                        [
                            1,
                            1
                        ]
                    ]),
                    relatedResource: Optional(ExperimentResourceReference(
                        id: "id",
                        object: ExperimentResourceReferenceObject.app
                    )),
                    weight: 1
                ),
                ExperimentVariantsItem(
                    name: "name",
                    ranges: Optional([
                        [
                            1,
                            1
                        ],
                        [
                            1,
                            1
                        ]
                    ]),
                    relatedResource: Optional(ExperimentResourceReference(
                        id: "id",
                        object: ExperimentResourceReferenceObject.app
                    )),
                    weight: 1
                )
            ],
            winningArm: Optional(Nullable<String>.value("winning_arm"))
        )
        let response = try await client.experiments.update(
            id: "id",
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func activate1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "account_id": "biz_xxxxxxxxxxxxxx",
                  "assignment_seed": "checkout_redesign_v21768435200",
                  "bucket_by": "user",
                  "configuration_revision": 1,
                  "control": {
                    "related_resource": {
                      "id": "id",
                      "object": "app"
                    }
                  },
                  "created_at": "2026-01-01T12:00:00.000Z",
                  "created_by": "user_xxxxxxxxxxxxxx",
                  "decision_mode": "autopilot",
                  "ended_at": "2026-01-01T12:00:00.000Z",
                  "findings": "Treatment lifted conversion 8%",
                  "flag_key": "checkout_redesign_v2",
                  "hypothesis": "Showing ceramic coating photos will increase detailing bookings",
                  "id": "expt_xxxxxxxxxxxxxx",
                  "kind": "boolean",
                  "metadata": {
                    "key": "value"
                  },
                  "name": "Ceramic Coating Photo Test",
                  "related_resource": {
                    "id": "id",
                    "object": "app"
                  },
                  "started_at": "2026-01-01T12:00:00.000Z",
                  "status": "draft",
                  "target_stats": [
                    {
                      "direction": "up",
                      "estimate": 1.1,
                      "metric": "funnel",
                      "params": {
                        "breakdown_by": "variant",
                        "compare_to": "control",
                        "confidence_level": "0.95",
                        "conversion_window": "24h",
                        "mature_only": "true",
                        "steps[1][event]": "experiment.exposure",
                        "steps[2][event]": "payment.completed"
                      }
                    }
                  ],
                  "targeting_rules": [
                    {
                      "conditions": [],
                      "pass_percentage": 1.1,
                      "type": "include"
                    }
                  ],
                  "updated_at": "2026-01-01T12:00:00Z",
                  "variants": [
                    {
                      "name": "treatment",
                      "ranges": [
                        [
                          0,
                          50
                        ]
                      ],
                      "related_resource": {
                        "id": "id",
                        "object": "app"
                      },
                      "weight": 50
                    }
                  ],
                  "winning_arm": "treatment"
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = Experiment(
            accountId: "biz_xxxxxxxxxxxxxx",
            assignmentSeed: "checkout_redesign_v21768435200",
            bucketBy: Optional(Nullable<ExperimentBucketBy>.value(ExperimentBucketBy.user)),
            configurationRevision: 1,
            control: ExperimentControl(
                relatedResource: Optional(ExperimentResourceReference(
                    id: "id",
                    object: ExperimentResourceReferenceObject.app
                ))
            ),
            createdAt: Optional(Nullable<String>.value("2026-01-01T12:00:00.000Z")),
            createdBy: Optional(Nullable<String>.value("user_xxxxxxxxxxxxxx")),
            decisionMode: Optional(Nullable<ExperimentDecisionMode>.value(ExperimentDecisionMode.autopilot)),
            endedAt: Optional(Nullable<String>.value("2026-01-01T12:00:00.000Z")),
            findings: Optional(Nullable<String>.value("Treatment lifted conversion 8%")),
            flagKey: "checkout_redesign_v2",
            hypothesis: Optional(Nullable<String>.value("Showing ceramic coating photos will increase detailing bookings")),
            id: "expt_xxxxxxxxxxxxxx",
            kind: Optional(ExperimentKind.boolean),
            metadata: Optional([
                "key": "value"
            ]),
            name: "Ceramic Coating Photo Test",
            relatedResource: ExperimentResourceReference(
                id: "id",
                object: ExperimentResourceReferenceObject.app
            ),
            startedAt: Optional(Nullable<String>.value("2026-01-01T12:00:00.000Z")),
            status: ExperimentStatus.draft,
            targetStats: Optional(Nullable<[ExperimentStat]>.value([
                ExperimentStat(
                    direction: ExperimentStatDirection.up,
                    estimate: Nullable<Double>.value(1.1),
                    metric: "funnel",
                    params: [
                        "breakdown_by": "variant", 
                        "compare_to": "control", 
                        "confidence_level": "0.95", 
                        "conversion_window": "24h", 
                        "mature_only": "true", 
                        "steps[1][event]": "experiment.exposure", 
                        "steps[2][event]": "payment.completed"
                    ]
                )
            ])),
            targetingRules: [
                ExperimentTargetingRulesItem(
                    conditions: [],
                    passPercentage: Optional(1.1),
                    type: Optional(ExperimentTargetingRulesItemType.include)
                )
            ],
            updatedAt: Nullable<Date>.value(try! Date("2026-01-01T12:00:00Z", strategy: .iso8601)),
            variants: [
                ExperimentVariantsItem(
                    name: "treatment",
                    ranges: Optional([
                        [
                            0,
                            50
                        ]
                    ]),
                    relatedResource: Optional(ExperimentResourceReference(
                        id: "id",
                        object: ExperimentResourceReferenceObject.app
                    )),
                    weight: 50
                )
            ],
            winningArm: Optional(Nullable<String>.value("treatment"))
        )
        let response = try await client.experiments.activate(
            id: "id",
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func activate2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "account_id": "account_id",
                  "assignment_seed": "assignment_seed",
                  "bucket_by": "user",
                  "configuration_revision": 1,
                  "control": {
                    "related_resource": {
                      "id": "id",
                      "object": "app"
                    }
                  },
                  "created_at": "created_at",
                  "created_by": "created_by",
                  "decision_mode": "autopilot",
                  "ended_at": "ended_at",
                  "findings": "findings",
                  "flag_key": "flag_key",
                  "hypothesis": "hypothesis",
                  "id": "id",
                  "kind": "boolean",
                  "metadata": {
                    "metadata": "metadata"
                  },
                  "name": "name",
                  "related_resource": {
                    "id": "id",
                    "object": "app"
                  },
                  "started_at": "started_at",
                  "status": "draft",
                  "target_stats": [
                    {
                      "direction": "up",
                      "estimate": 1.1,
                      "metric": "metric",
                      "params": {
                        "params": "params"
                      }
                    },
                    {
                      "direction": "up",
                      "estimate": 1.1,
                      "metric": "metric",
                      "params": {
                        "params": "params"
                      }
                    }
                  ],
                  "targeting_rules": [
                    {
                      "conditions": [
                        {
                          "field": "field",
                          "operator": "any",
                          "type": "user_id",
                          "value": {
                            "key": "value"
                          }
                        },
                        {
                          "field": "field",
                          "operator": "any",
                          "type": "user_id",
                          "value": {
                            "key": "value"
                          }
                        }
                      ],
                      "pass_percentage": 100,
                      "type": "include"
                    },
                    {
                      "conditions": [
                        {
                          "field": "field",
                          "operator": "any",
                          "type": "user_id",
                          "value": {
                            "key": "value"
                          }
                        },
                        {
                          "field": "field",
                          "operator": "any",
                          "type": "user_id",
                          "value": {
                            "key": "value"
                          }
                        }
                      ],
                      "pass_percentage": 100,
                      "type": "include"
                    }
                  ],
                  "updated_at": "2024-01-15T09:30:00Z",
                  "variants": [
                    {
                      "name": "name",
                      "ranges": [
                        [
                          1,
                          1
                        ],
                        [
                          1,
                          1
                        ]
                      ],
                      "related_resource": {
                        "id": "id",
                        "object": "app"
                      },
                      "weight": 1
                    },
                    {
                      "name": "name",
                      "ranges": [
                        [
                          1,
                          1
                        ],
                        [
                          1,
                          1
                        ]
                      ],
                      "related_resource": {
                        "id": "id",
                        "object": "app"
                      },
                      "weight": 1
                    }
                  ],
                  "winning_arm": "winning_arm"
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = Experiment(
            accountId: "account_id",
            assignmentSeed: "assignment_seed",
            bucketBy: Optional(Nullable<ExperimentBucketBy>.value(ExperimentBucketBy.user)),
            configurationRevision: 1,
            control: ExperimentControl(
                relatedResource: Optional(ExperimentResourceReference(
                    id: "id",
                    object: ExperimentResourceReferenceObject.app
                ))
            ),
            createdAt: Optional(Nullable<String>.value("created_at")),
            createdBy: Optional(Nullable<String>.value("created_by")),
            decisionMode: Optional(Nullable<ExperimentDecisionMode>.value(ExperimentDecisionMode.autopilot)),
            endedAt: Optional(Nullable<String>.value("ended_at")),
            findings: Optional(Nullable<String>.value("findings")),
            flagKey: "flag_key",
            hypothesis: Optional(Nullable<String>.value("hypothesis")),
            id: "id",
            kind: Optional(ExperimentKind.boolean),
            metadata: Optional([
                "metadata": "metadata"
            ]),
            name: "name",
            relatedResource: ExperimentResourceReference(
                id: "id",
                object: ExperimentResourceReferenceObject.app
            ),
            startedAt: Optional(Nullable<String>.value("started_at")),
            status: ExperimentStatus.draft,
            targetStats: Optional(Nullable<[ExperimentStat]>.value([
                ExperimentStat(
                    direction: ExperimentStatDirection.up,
                    estimate: Nullable<Double>.value(1.1),
                    metric: "metric",
                    params: [
                        "params": "params"
                    ]
                ),
                ExperimentStat(
                    direction: ExperimentStatDirection.up,
                    estimate: Nullable<Double>.value(1.1),
                    metric: "metric",
                    params: [
                        "params": "params"
                    ]
                )
            ])),
            targetingRules: [
                ExperimentTargetingRulesItem(
                    conditions: [
                        ExperimentTargetingRulesItemConditionsItem(
                            field: Optional(Nullable<String>.value("field")),
                            operator: ExperimentTargetingRulesItemConditionsItemOperator.any,
                            type: ExperimentTargetingRulesItemConditionsItemType.userId,
                            value: JSONValue.object(
                                [
                                    "key": JSONValue.string("value")
                                ]
                            )
                        ),
                        ExperimentTargetingRulesItemConditionsItem(
                            field: Optional(Nullable<String>.value("field")),
                            operator: ExperimentTargetingRulesItemConditionsItemOperator.any,
                            type: ExperimentTargetingRulesItemConditionsItemType.userId,
                            value: JSONValue.object(
                                [
                                    "key": JSONValue.string("value")
                                ]
                            )
                        )
                    ],
                    passPercentage: Optional(100),
                    type: Optional(ExperimentTargetingRulesItemType.include)
                ),
                ExperimentTargetingRulesItem(
                    conditions: [
                        ExperimentTargetingRulesItemConditionsItem(
                            field: Optional(Nullable<String>.value("field")),
                            operator: ExperimentTargetingRulesItemConditionsItemOperator.any,
                            type: ExperimentTargetingRulesItemConditionsItemType.userId,
                            value: JSONValue.object(
                                [
                                    "key": JSONValue.string("value")
                                ]
                            )
                        ),
                        ExperimentTargetingRulesItemConditionsItem(
                            field: Optional(Nullable<String>.value("field")),
                            operator: ExperimentTargetingRulesItemConditionsItemOperator.any,
                            type: ExperimentTargetingRulesItemConditionsItemType.userId,
                            value: JSONValue.object(
                                [
                                    "key": JSONValue.string("value")
                                ]
                            )
                        )
                    ],
                    passPercentage: Optional(100),
                    type: Optional(ExperimentTargetingRulesItemType.include)
                )
            ],
            updatedAt: Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
            variants: [
                ExperimentVariantsItem(
                    name: "name",
                    ranges: Optional([
                        [
                            1,
                            1
                        ],
                        [
                            1,
                            1
                        ]
                    ]),
                    relatedResource: Optional(ExperimentResourceReference(
                        id: "id",
                        object: ExperimentResourceReferenceObject.app
                    )),
                    weight: 1
                ),
                ExperimentVariantsItem(
                    name: "name",
                    ranges: Optional([
                        [
                            1,
                            1
                        ],
                        [
                            1,
                            1
                        ]
                    ]),
                    relatedResource: Optional(ExperimentResourceReference(
                        id: "id",
                        object: ExperimentResourceReferenceObject.app
                    )),
                    weight: 1
                )
            ],
            winningArm: Optional(Nullable<String>.value("winning_arm"))
        )
        let response = try await client.experiments.activate(
            id: "id",
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func end1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "account_id": "biz_xxxxxxxxxxxxxx",
                  "assignment_seed": "checkout_redesign_v21768435200",
                  "bucket_by": "user",
                  "configuration_revision": 1,
                  "control": {
                    "related_resource": {
                      "id": "id",
                      "object": "app"
                    }
                  },
                  "created_at": "2026-01-01T12:00:00.000Z",
                  "created_by": "user_xxxxxxxxxxxxxx",
                  "decision_mode": "autopilot",
                  "ended_at": "2026-01-01T12:00:00.000Z",
                  "findings": "Treatment lifted conversion 8%",
                  "flag_key": "checkout_redesign_v2",
                  "hypothesis": "Showing ceramic coating photos will increase detailing bookings",
                  "id": "expt_xxxxxxxxxxxxxx",
                  "kind": "boolean",
                  "metadata": {
                    "key": "value"
                  },
                  "name": "Ceramic Coating Photo Test",
                  "related_resource": {
                    "id": "id",
                    "object": "app"
                  },
                  "started_at": "2026-01-01T12:00:00.000Z",
                  "status": "draft",
                  "target_stats": [
                    {
                      "direction": "up",
                      "estimate": 1.1,
                      "metric": "funnel",
                      "params": {
                        "breakdown_by": "variant",
                        "compare_to": "control",
                        "confidence_level": "0.95",
                        "conversion_window": "24h",
                        "mature_only": "true",
                        "steps[1][event]": "experiment.exposure",
                        "steps[2][event]": "payment.completed"
                      }
                    }
                  ],
                  "targeting_rules": [
                    {
                      "conditions": [],
                      "pass_percentage": 1.1,
                      "type": "include"
                    }
                  ],
                  "updated_at": "2026-01-01T12:00:00Z",
                  "variants": [
                    {
                      "name": "treatment",
                      "ranges": [
                        [
                          0,
                          50
                        ]
                      ],
                      "related_resource": {
                        "id": "id",
                        "object": "app"
                      },
                      "weight": 50
                    }
                  ],
                  "winning_arm": "treatment"
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = Experiment(
            accountId: "biz_xxxxxxxxxxxxxx",
            assignmentSeed: "checkout_redesign_v21768435200",
            bucketBy: Optional(Nullable<ExperimentBucketBy>.value(ExperimentBucketBy.user)),
            configurationRevision: 1,
            control: ExperimentControl(
                relatedResource: Optional(ExperimentResourceReference(
                    id: "id",
                    object: ExperimentResourceReferenceObject.app
                ))
            ),
            createdAt: Optional(Nullable<String>.value("2026-01-01T12:00:00.000Z")),
            createdBy: Optional(Nullable<String>.value("user_xxxxxxxxxxxxxx")),
            decisionMode: Optional(Nullable<ExperimentDecisionMode>.value(ExperimentDecisionMode.autopilot)),
            endedAt: Optional(Nullable<String>.value("2026-01-01T12:00:00.000Z")),
            findings: Optional(Nullable<String>.value("Treatment lifted conversion 8%")),
            flagKey: "checkout_redesign_v2",
            hypothesis: Optional(Nullable<String>.value("Showing ceramic coating photos will increase detailing bookings")),
            id: "expt_xxxxxxxxxxxxxx",
            kind: Optional(ExperimentKind.boolean),
            metadata: Optional([
                "key": "value"
            ]),
            name: "Ceramic Coating Photo Test",
            relatedResource: ExperimentResourceReference(
                id: "id",
                object: ExperimentResourceReferenceObject.app
            ),
            startedAt: Optional(Nullable<String>.value("2026-01-01T12:00:00.000Z")),
            status: ExperimentStatus.draft,
            targetStats: Optional(Nullable<[ExperimentStat]>.value([
                ExperimentStat(
                    direction: ExperimentStatDirection.up,
                    estimate: Nullable<Double>.value(1.1),
                    metric: "funnel",
                    params: [
                        "breakdown_by": "variant", 
                        "compare_to": "control", 
                        "confidence_level": "0.95", 
                        "conversion_window": "24h", 
                        "mature_only": "true", 
                        "steps[1][event]": "experiment.exposure", 
                        "steps[2][event]": "payment.completed"
                    ]
                )
            ])),
            targetingRules: [
                ExperimentTargetingRulesItem(
                    conditions: [],
                    passPercentage: Optional(1.1),
                    type: Optional(ExperimentTargetingRulesItemType.include)
                )
            ],
            updatedAt: Nullable<Date>.value(try! Date("2026-01-01T12:00:00Z", strategy: .iso8601)),
            variants: [
                ExperimentVariantsItem(
                    name: "treatment",
                    ranges: Optional([
                        [
                            0,
                            50
                        ]
                    ]),
                    relatedResource: Optional(ExperimentResourceReference(
                        id: "id",
                        object: ExperimentResourceReferenceObject.app
                    )),
                    weight: 50
                )
            ],
            winningArm: Optional(Nullable<String>.value("treatment"))
        )
        let response = try await client.experiments.end(
            id: "id",
            request: .init(findings: "Treatment lifted signups 12%, shipping it to everyone."),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func end2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "account_id": "account_id",
                  "assignment_seed": "assignment_seed",
                  "bucket_by": "user",
                  "configuration_revision": 1,
                  "control": {
                    "related_resource": {
                      "id": "id",
                      "object": "app"
                    }
                  },
                  "created_at": "created_at",
                  "created_by": "created_by",
                  "decision_mode": "autopilot",
                  "ended_at": "ended_at",
                  "findings": "findings",
                  "flag_key": "flag_key",
                  "hypothesis": "hypothesis",
                  "id": "id",
                  "kind": "boolean",
                  "metadata": {
                    "metadata": "metadata"
                  },
                  "name": "name",
                  "related_resource": {
                    "id": "id",
                    "object": "app"
                  },
                  "started_at": "started_at",
                  "status": "draft",
                  "target_stats": [
                    {
                      "direction": "up",
                      "estimate": 1.1,
                      "metric": "metric",
                      "params": {
                        "params": "params"
                      }
                    },
                    {
                      "direction": "up",
                      "estimate": 1.1,
                      "metric": "metric",
                      "params": {
                        "params": "params"
                      }
                    }
                  ],
                  "targeting_rules": [
                    {
                      "conditions": [
                        {
                          "field": "field",
                          "operator": "any",
                          "type": "user_id",
                          "value": {
                            "key": "value"
                          }
                        },
                        {
                          "field": "field",
                          "operator": "any",
                          "type": "user_id",
                          "value": {
                            "key": "value"
                          }
                        }
                      ],
                      "pass_percentage": 100,
                      "type": "include"
                    },
                    {
                      "conditions": [
                        {
                          "field": "field",
                          "operator": "any",
                          "type": "user_id",
                          "value": {
                            "key": "value"
                          }
                        },
                        {
                          "field": "field",
                          "operator": "any",
                          "type": "user_id",
                          "value": {
                            "key": "value"
                          }
                        }
                      ],
                      "pass_percentage": 100,
                      "type": "include"
                    }
                  ],
                  "updated_at": "2024-01-15T09:30:00Z",
                  "variants": [
                    {
                      "name": "name",
                      "ranges": [
                        [
                          1,
                          1
                        ],
                        [
                          1,
                          1
                        ]
                      ],
                      "related_resource": {
                        "id": "id",
                        "object": "app"
                      },
                      "weight": 1
                    },
                    {
                      "name": "name",
                      "ranges": [
                        [
                          1,
                          1
                        ],
                        [
                          1,
                          1
                        ]
                      ],
                      "related_resource": {
                        "id": "id",
                        "object": "app"
                      },
                      "weight": 1
                    }
                  ],
                  "winning_arm": "winning_arm"
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = Experiment(
            accountId: "account_id",
            assignmentSeed: "assignment_seed",
            bucketBy: Optional(Nullable<ExperimentBucketBy>.value(ExperimentBucketBy.user)),
            configurationRevision: 1,
            control: ExperimentControl(
                relatedResource: Optional(ExperimentResourceReference(
                    id: "id",
                    object: ExperimentResourceReferenceObject.app
                ))
            ),
            createdAt: Optional(Nullable<String>.value("created_at")),
            createdBy: Optional(Nullable<String>.value("created_by")),
            decisionMode: Optional(Nullable<ExperimentDecisionMode>.value(ExperimentDecisionMode.autopilot)),
            endedAt: Optional(Nullable<String>.value("ended_at")),
            findings: Optional(Nullable<String>.value("findings")),
            flagKey: "flag_key",
            hypothesis: Optional(Nullable<String>.value("hypothesis")),
            id: "id",
            kind: Optional(ExperimentKind.boolean),
            metadata: Optional([
                "metadata": "metadata"
            ]),
            name: "name",
            relatedResource: ExperimentResourceReference(
                id: "id",
                object: ExperimentResourceReferenceObject.app
            ),
            startedAt: Optional(Nullable<String>.value("started_at")),
            status: ExperimentStatus.draft,
            targetStats: Optional(Nullable<[ExperimentStat]>.value([
                ExperimentStat(
                    direction: ExperimentStatDirection.up,
                    estimate: Nullable<Double>.value(1.1),
                    metric: "metric",
                    params: [
                        "params": "params"
                    ]
                ),
                ExperimentStat(
                    direction: ExperimentStatDirection.up,
                    estimate: Nullable<Double>.value(1.1),
                    metric: "metric",
                    params: [
                        "params": "params"
                    ]
                )
            ])),
            targetingRules: [
                ExperimentTargetingRulesItem(
                    conditions: [
                        ExperimentTargetingRulesItemConditionsItem(
                            field: Optional(Nullable<String>.value("field")),
                            operator: ExperimentTargetingRulesItemConditionsItemOperator.any,
                            type: ExperimentTargetingRulesItemConditionsItemType.userId,
                            value: JSONValue.object(
                                [
                                    "key": JSONValue.string("value")
                                ]
                            )
                        ),
                        ExperimentTargetingRulesItemConditionsItem(
                            field: Optional(Nullable<String>.value("field")),
                            operator: ExperimentTargetingRulesItemConditionsItemOperator.any,
                            type: ExperimentTargetingRulesItemConditionsItemType.userId,
                            value: JSONValue.object(
                                [
                                    "key": JSONValue.string("value")
                                ]
                            )
                        )
                    ],
                    passPercentage: Optional(100),
                    type: Optional(ExperimentTargetingRulesItemType.include)
                ),
                ExperimentTargetingRulesItem(
                    conditions: [
                        ExperimentTargetingRulesItemConditionsItem(
                            field: Optional(Nullable<String>.value("field")),
                            operator: ExperimentTargetingRulesItemConditionsItemOperator.any,
                            type: ExperimentTargetingRulesItemConditionsItemType.userId,
                            value: JSONValue.object(
                                [
                                    "key": JSONValue.string("value")
                                ]
                            )
                        ),
                        ExperimentTargetingRulesItemConditionsItem(
                            field: Optional(Nullable<String>.value("field")),
                            operator: ExperimentTargetingRulesItemConditionsItemOperator.any,
                            type: ExperimentTargetingRulesItemConditionsItemType.userId,
                            value: JSONValue.object(
                                [
                                    "key": JSONValue.string("value")
                                ]
                            )
                        )
                    ],
                    passPercentage: Optional(100),
                    type: Optional(ExperimentTargetingRulesItemType.include)
                )
            ],
            updatedAt: Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
            variants: [
                ExperimentVariantsItem(
                    name: "name",
                    ranges: Optional([
                        [
                            1,
                            1
                        ],
                        [
                            1,
                            1
                        ]
                    ]),
                    relatedResource: Optional(ExperimentResourceReference(
                        id: "id",
                        object: ExperimentResourceReferenceObject.app
                    )),
                    weight: 1
                ),
                ExperimentVariantsItem(
                    name: "name",
                    ranges: Optional([
                        [
                            1,
                            1
                        ],
                        [
                            1,
                            1
                        ]
                    ]),
                    relatedResource: Optional(ExperimentResourceReference(
                        id: "id",
                        object: ExperimentResourceReferenceObject.app
                    )),
                    weight: 1
                )
            ],
            winningArm: Optional(Nullable<String>.value("winning_arm"))
        )
        let response = try await client.experiments.end(
            id: "id",
            request: .init(findings: "findings"),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func pause1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "account_id": "biz_xxxxxxxxxxxxxx",
                  "assignment_seed": "checkout_redesign_v21768435200",
                  "bucket_by": "user",
                  "configuration_revision": 1,
                  "control": {
                    "related_resource": {
                      "id": "id",
                      "object": "app"
                    }
                  },
                  "created_at": "2026-01-01T12:00:00.000Z",
                  "created_by": "user_xxxxxxxxxxxxxx",
                  "decision_mode": "autopilot",
                  "ended_at": "2026-01-01T12:00:00.000Z",
                  "findings": "Treatment lifted conversion 8%",
                  "flag_key": "checkout_redesign_v2",
                  "hypothesis": "Showing ceramic coating photos will increase detailing bookings",
                  "id": "expt_xxxxxxxxxxxxxx",
                  "kind": "boolean",
                  "metadata": {
                    "key": "value"
                  },
                  "name": "Ceramic Coating Photo Test",
                  "related_resource": {
                    "id": "id",
                    "object": "app"
                  },
                  "started_at": "2026-01-01T12:00:00.000Z",
                  "status": "draft",
                  "target_stats": [
                    {
                      "direction": "up",
                      "estimate": 1.1,
                      "metric": "funnel",
                      "params": {
                        "breakdown_by": "variant",
                        "compare_to": "control",
                        "confidence_level": "0.95",
                        "conversion_window": "24h",
                        "mature_only": "true",
                        "steps[1][event]": "experiment.exposure",
                        "steps[2][event]": "payment.completed"
                      }
                    }
                  ],
                  "targeting_rules": [
                    {
                      "conditions": [],
                      "pass_percentage": 1.1,
                      "type": "include"
                    }
                  ],
                  "updated_at": "2026-01-01T12:00:00Z",
                  "variants": [
                    {
                      "name": "treatment",
                      "ranges": [
                        [
                          0,
                          50
                        ]
                      ],
                      "related_resource": {
                        "id": "id",
                        "object": "app"
                      },
                      "weight": 50
                    }
                  ],
                  "winning_arm": "treatment"
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = Experiment(
            accountId: "biz_xxxxxxxxxxxxxx",
            assignmentSeed: "checkout_redesign_v21768435200",
            bucketBy: Optional(Nullable<ExperimentBucketBy>.value(ExperimentBucketBy.user)),
            configurationRevision: 1,
            control: ExperimentControl(
                relatedResource: Optional(ExperimentResourceReference(
                    id: "id",
                    object: ExperimentResourceReferenceObject.app
                ))
            ),
            createdAt: Optional(Nullable<String>.value("2026-01-01T12:00:00.000Z")),
            createdBy: Optional(Nullable<String>.value("user_xxxxxxxxxxxxxx")),
            decisionMode: Optional(Nullable<ExperimentDecisionMode>.value(ExperimentDecisionMode.autopilot)),
            endedAt: Optional(Nullable<String>.value("2026-01-01T12:00:00.000Z")),
            findings: Optional(Nullable<String>.value("Treatment lifted conversion 8%")),
            flagKey: "checkout_redesign_v2",
            hypothesis: Optional(Nullable<String>.value("Showing ceramic coating photos will increase detailing bookings")),
            id: "expt_xxxxxxxxxxxxxx",
            kind: Optional(ExperimentKind.boolean),
            metadata: Optional([
                "key": "value"
            ]),
            name: "Ceramic Coating Photo Test",
            relatedResource: ExperimentResourceReference(
                id: "id",
                object: ExperimentResourceReferenceObject.app
            ),
            startedAt: Optional(Nullable<String>.value("2026-01-01T12:00:00.000Z")),
            status: ExperimentStatus.draft,
            targetStats: Optional(Nullable<[ExperimentStat]>.value([
                ExperimentStat(
                    direction: ExperimentStatDirection.up,
                    estimate: Nullable<Double>.value(1.1),
                    metric: "funnel",
                    params: [
                        "breakdown_by": "variant", 
                        "compare_to": "control", 
                        "confidence_level": "0.95", 
                        "conversion_window": "24h", 
                        "mature_only": "true", 
                        "steps[1][event]": "experiment.exposure", 
                        "steps[2][event]": "payment.completed"
                    ]
                )
            ])),
            targetingRules: [
                ExperimentTargetingRulesItem(
                    conditions: [],
                    passPercentage: Optional(1.1),
                    type: Optional(ExperimentTargetingRulesItemType.include)
                )
            ],
            updatedAt: Nullable<Date>.value(try! Date("2026-01-01T12:00:00Z", strategy: .iso8601)),
            variants: [
                ExperimentVariantsItem(
                    name: "treatment",
                    ranges: Optional([
                        [
                            0,
                            50
                        ]
                    ]),
                    relatedResource: Optional(ExperimentResourceReference(
                        id: "id",
                        object: ExperimentResourceReferenceObject.app
                    )),
                    weight: 50
                )
            ],
            winningArm: Optional(Nullable<String>.value("treatment"))
        )
        let response = try await client.experiments.pause(
            id: "id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func pause2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "account_id": "account_id",
                  "assignment_seed": "assignment_seed",
                  "bucket_by": "user",
                  "configuration_revision": 1,
                  "control": {
                    "related_resource": {
                      "id": "id",
                      "object": "app"
                    }
                  },
                  "created_at": "created_at",
                  "created_by": "created_by",
                  "decision_mode": "autopilot",
                  "ended_at": "ended_at",
                  "findings": "findings",
                  "flag_key": "flag_key",
                  "hypothesis": "hypothesis",
                  "id": "id",
                  "kind": "boolean",
                  "metadata": {
                    "metadata": "metadata"
                  },
                  "name": "name",
                  "related_resource": {
                    "id": "id",
                    "object": "app"
                  },
                  "started_at": "started_at",
                  "status": "draft",
                  "target_stats": [
                    {
                      "direction": "up",
                      "estimate": 1.1,
                      "metric": "metric",
                      "params": {
                        "params": "params"
                      }
                    },
                    {
                      "direction": "up",
                      "estimate": 1.1,
                      "metric": "metric",
                      "params": {
                        "params": "params"
                      }
                    }
                  ],
                  "targeting_rules": [
                    {
                      "conditions": [
                        {
                          "field": "field",
                          "operator": "any",
                          "type": "user_id",
                          "value": {
                            "key": "value"
                          }
                        },
                        {
                          "field": "field",
                          "operator": "any",
                          "type": "user_id",
                          "value": {
                            "key": "value"
                          }
                        }
                      ],
                      "pass_percentage": 100,
                      "type": "include"
                    },
                    {
                      "conditions": [
                        {
                          "field": "field",
                          "operator": "any",
                          "type": "user_id",
                          "value": {
                            "key": "value"
                          }
                        },
                        {
                          "field": "field",
                          "operator": "any",
                          "type": "user_id",
                          "value": {
                            "key": "value"
                          }
                        }
                      ],
                      "pass_percentage": 100,
                      "type": "include"
                    }
                  ],
                  "updated_at": "2024-01-15T09:30:00Z",
                  "variants": [
                    {
                      "name": "name",
                      "ranges": [
                        [
                          1,
                          1
                        ],
                        [
                          1,
                          1
                        ]
                      ],
                      "related_resource": {
                        "id": "id",
                        "object": "app"
                      },
                      "weight": 1
                    },
                    {
                      "name": "name",
                      "ranges": [
                        [
                          1,
                          1
                        ],
                        [
                          1,
                          1
                        ]
                      ],
                      "related_resource": {
                        "id": "id",
                        "object": "app"
                      },
                      "weight": 1
                    }
                  ],
                  "winning_arm": "winning_arm"
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = Experiment(
            accountId: "account_id",
            assignmentSeed: "assignment_seed",
            bucketBy: Optional(Nullable<ExperimentBucketBy>.value(ExperimentBucketBy.user)),
            configurationRevision: 1,
            control: ExperimentControl(
                relatedResource: Optional(ExperimentResourceReference(
                    id: "id",
                    object: ExperimentResourceReferenceObject.app
                ))
            ),
            createdAt: Optional(Nullable<String>.value("created_at")),
            createdBy: Optional(Nullable<String>.value("created_by")),
            decisionMode: Optional(Nullable<ExperimentDecisionMode>.value(ExperimentDecisionMode.autopilot)),
            endedAt: Optional(Nullable<String>.value("ended_at")),
            findings: Optional(Nullable<String>.value("findings")),
            flagKey: "flag_key",
            hypothesis: Optional(Nullable<String>.value("hypothesis")),
            id: "id",
            kind: Optional(ExperimentKind.boolean),
            metadata: Optional([
                "metadata": "metadata"
            ]),
            name: "name",
            relatedResource: ExperimentResourceReference(
                id: "id",
                object: ExperimentResourceReferenceObject.app
            ),
            startedAt: Optional(Nullable<String>.value("started_at")),
            status: ExperimentStatus.draft,
            targetStats: Optional(Nullable<[ExperimentStat]>.value([
                ExperimentStat(
                    direction: ExperimentStatDirection.up,
                    estimate: Nullable<Double>.value(1.1),
                    metric: "metric",
                    params: [
                        "params": "params"
                    ]
                ),
                ExperimentStat(
                    direction: ExperimentStatDirection.up,
                    estimate: Nullable<Double>.value(1.1),
                    metric: "metric",
                    params: [
                        "params": "params"
                    ]
                )
            ])),
            targetingRules: [
                ExperimentTargetingRulesItem(
                    conditions: [
                        ExperimentTargetingRulesItemConditionsItem(
                            field: Optional(Nullable<String>.value("field")),
                            operator: ExperimentTargetingRulesItemConditionsItemOperator.any,
                            type: ExperimentTargetingRulesItemConditionsItemType.userId,
                            value: JSONValue.object(
                                [
                                    "key": JSONValue.string("value")
                                ]
                            )
                        ),
                        ExperimentTargetingRulesItemConditionsItem(
                            field: Optional(Nullable<String>.value("field")),
                            operator: ExperimentTargetingRulesItemConditionsItemOperator.any,
                            type: ExperimentTargetingRulesItemConditionsItemType.userId,
                            value: JSONValue.object(
                                [
                                    "key": JSONValue.string("value")
                                ]
                            )
                        )
                    ],
                    passPercentage: Optional(100),
                    type: Optional(ExperimentTargetingRulesItemType.include)
                ),
                ExperimentTargetingRulesItem(
                    conditions: [
                        ExperimentTargetingRulesItemConditionsItem(
                            field: Optional(Nullable<String>.value("field")),
                            operator: ExperimentTargetingRulesItemConditionsItemOperator.any,
                            type: ExperimentTargetingRulesItemConditionsItemType.userId,
                            value: JSONValue.object(
                                [
                                    "key": JSONValue.string("value")
                                ]
                            )
                        ),
                        ExperimentTargetingRulesItemConditionsItem(
                            field: Optional(Nullable<String>.value("field")),
                            operator: ExperimentTargetingRulesItemConditionsItemOperator.any,
                            type: ExperimentTargetingRulesItemConditionsItemType.userId,
                            value: JSONValue.object(
                                [
                                    "key": JSONValue.string("value")
                                ]
                            )
                        )
                    ],
                    passPercentage: Optional(100),
                    type: Optional(ExperimentTargetingRulesItemType.include)
                )
            ],
            updatedAt: Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
            variants: [
                ExperimentVariantsItem(
                    name: "name",
                    ranges: Optional([
                        [
                            1,
                            1
                        ],
                        [
                            1,
                            1
                        ]
                    ]),
                    relatedResource: Optional(ExperimentResourceReference(
                        id: "id",
                        object: ExperimentResourceReferenceObject.app
                    )),
                    weight: 1
                ),
                ExperimentVariantsItem(
                    name: "name",
                    ranges: Optional([
                        [
                            1,
                            1
                        ],
                        [
                            1,
                            1
                        ]
                    ]),
                    relatedResource: Optional(ExperimentResourceReference(
                        id: "id",
                        object: ExperimentResourceReferenceObject.app
                    )),
                    weight: 1
                )
            ],
            winningArm: Optional(Nullable<String>.value("winning_arm"))
        )
        let response = try await client.experiments.pause(
            id: "id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func results1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "conclusion": "Gross revenue rose 55.98% against the period before, outside the margin of error.",
                  "ended_at": "2026-01-01T12:00:00.000Z",
                  "flag_key": "pricing_page_change",
                  "from": "from",
                  "name": "Pricing page change",
                  "primary_stat": "gross_revenue",
                  "started_at": "2026-01-01T12:00:00.000Z",
                  "stats": [
                    {
                      "control": {
                        "confidence_interval": [
                          790.5
                        ],
                        "params": {
                          "from": "2026-01-01T12:00:00.000Z",
                          "to": "2026-01-01T12:00:00.000Z"
                        },
                        "value": 840
                      },
                      "direction": "up",
                      "estimate": 900,
                      "metric": "gross_revenue",
                      "params": {
                        "from": "2026-01-01",
                        "to": "2026-01-01"
                      },
                      "unit": "currency"
                    }
                  ],
                  "status": "draft",
                  "to": "to"
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = ResultsExperimentsResponse(
            conclusion: Optional(Nullable<String>.value("Gross revenue rose 55.98% against the period before, outside the margin of error.")),
            endedAt: Optional(Nullable<String>.value("2026-01-01T12:00:00.000Z")),
            flagKey: "pricing_page_change",
            from: Optional(Nullable<String>.value("from")),
            name: "Pricing page change",
            primaryStat: Optional(Nullable<String>.value("gross_revenue")),
            startedAt: Optional(Nullable<String>.value("2026-01-01T12:00:00.000Z")),
            stats: Optional(Nullable<[ExperimentReading]>.value([
                ExperimentReading(
                    control: ExperimentArmResults(
                        confidenceInterval: Nullable<[Double]>.value([
                            790.5
                        ]),
                        params: Optional(Nullable<[String: Nullable<String>]>.value([
                            "from": Nullable<String>.value("2026-01-01T12:00:00.000Z"), 
                            "to": Nullable<String>.value("2026-01-01T12:00:00.000Z")
                        ])),
                        value: Nullable<Double>.value(840)
                    ),
                    direction: Optional(ExperimentReadingDirection.up),
                    estimate: Optional(Nullable<Double>.value(900)),
                    metric: "gross_revenue",
                    params: [
                        "from": "2026-01-01", 
                        "to": "2026-01-01"
                    ],
                    unit: "currency"
                )
            ])),
            status: ResultsExperimentsResponseStatus.draft,
            to: Optional(Nullable<String>.value("to"))
        )
        let response = try await client.experiments.results(
            id: "id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func results2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "conclusion": "conclusion",
                  "ended_at": "ended_at",
                  "flag_key": "flag_key",
                  "from": "from",
                  "name": "name",
                  "primary_stat": "primary_stat",
                  "started_at": "started_at",
                  "stats": [
                    {
                      "control": {
                        "confidence_interval": [
                          1.1,
                          1.1
                        ],
                        "lift_confidence_interval": [
                          1.1,
                          1.1
                        ],
                        "lift_percentage": 1.1,
                        "lift_unit": 1.1,
                        "params": {
                          "params": "params"
                        },
                        "sample_size": 1,
                        "statistically_significant": true,
                        "value": 1.1
                      },
                      "direction": "up",
                      "estimate": 1.1,
                      "metric": "metric",
                      "params": {
                        "params": "params"
                      },
                      "unit": "unit"
                    },
                    {
                      "control": {
                        "confidence_interval": [
                          1.1,
                          1.1
                        ],
                        "lift_confidence_interval": [
                          1.1,
                          1.1
                        ],
                        "lift_percentage": 1.1,
                        "lift_unit": 1.1,
                        "params": {
                          "params": "params"
                        },
                        "sample_size": 1,
                        "statistically_significant": true,
                        "value": 1.1
                      },
                      "direction": "up",
                      "estimate": 1.1,
                      "metric": "metric",
                      "params": {
                        "params": "params"
                      },
                      "unit": "unit"
                    }
                  ],
                  "status": "draft",
                  "to": "to"
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = ResultsExperimentsResponse(
            conclusion: Optional(Nullable<String>.value("conclusion")),
            endedAt: Optional(Nullable<String>.value("ended_at")),
            flagKey: "flag_key",
            from: Optional(Nullable<String>.value("from")),
            name: "name",
            primaryStat: Optional(Nullable<String>.value("primary_stat")),
            startedAt: Optional(Nullable<String>.value("started_at")),
            stats: Optional(Nullable<[ExperimentReading]>.value([
                ExperimentReading(
                    control: ExperimentArmResults(
                        confidenceInterval: Nullable<[Double]>.value([
                            1.1,
                            1.1
                        ]),
                        liftConfidenceInterval: Optional(Nullable<[Double]>.value([
                            1.1,
                            1.1
                        ])),
                        liftPercentage: Optional(Nullable<Double>.value(1.1)),
                        liftUnit: Optional(Nullable<Double>.value(1.1)),
                        params: Optional(Nullable<[String: Nullable<String>]>.value([
                            "params": Nullable<String>.value("params")
                        ])),
                        sampleSize: Optional(Nullable<Int>.value(1)),
                        statisticallySignificant: Optional(Nullable<Bool>.value(true)),
                        value: Nullable<Double>.value(1.1)
                    ),
                    direction: Optional(ExperimentReadingDirection.up),
                    estimate: Optional(Nullable<Double>.value(1.1)),
                    metric: "metric",
                    params: [
                        "params": "params"
                    ],
                    unit: "unit"
                ),
                ExperimentReading(
                    control: ExperimentArmResults(
                        confidenceInterval: Nullable<[Double]>.value([
                            1.1,
                            1.1
                        ]),
                        liftConfidenceInterval: Optional(Nullable<[Double]>.value([
                            1.1,
                            1.1
                        ])),
                        liftPercentage: Optional(Nullable<Double>.value(1.1)),
                        liftUnit: Optional(Nullable<Double>.value(1.1)),
                        params: Optional(Nullable<[String: Nullable<String>]>.value([
                            "params": Nullable<String>.value("params")
                        ])),
                        sampleSize: Optional(Nullable<Int>.value(1)),
                        statisticallySignificant: Optional(Nullable<Bool>.value(true)),
                        value: Nullable<Double>.value(1.1)
                    ),
                    direction: Optional(ExperimentReadingDirection.up),
                    estimate: Optional(Nullable<Double>.value(1.1)),
                    metric: "metric",
                    params: [
                        "params": "params"
                    ],
                    unit: "unit"
                )
            ])),
            status: ResultsExperimentsResponseStatus.draft,
            to: Optional(Nullable<String>.value("to"))
        )
        let response = try await client.experiments.results(
            id: "id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }
}
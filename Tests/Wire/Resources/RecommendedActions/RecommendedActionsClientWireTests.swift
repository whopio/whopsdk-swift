import Foundation
import Testing
import WhopSDK

@Suite("RecommendedActionsClient Wire Tests") struct RecommendedActionsClientWireTests {
    @Test func list1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "data": [
                    {
                      "account_id": "biz_3xV9cT7rQwLm",
                      "created_at": "2026-11-17T05:12:44.318Z",
                      "experiment_id": null,
                      "id": "reca_8kQ2mZtV4nLp",
                      "preview": {
                        "app_id": "app_Wq81LmZr0aXk",
                        "arm": "ei_change",
                        "base_build_id": "apbu_Base7Kp2Vn",
                        "changed_resources": [
                          {
                            "id": "plan_Xr2mQ8nVt4Ld",
                            "resource_type": "variant"
                          }
                        ],
                        "draft_build_id": "apbu_Draft9Qe4Ls",
                        "flag_key": "ei_reca_8kq2mztv4nlp",
                        "page_paths": [
                          "/"
                        ],
                        "seo_changes": [
                          {
                            "after": {
                              "description": null,
                              "heading": null,
                              "images_missing_alt": 1,
                              "title": null
                            },
                            "before": {
                              "description": null,
                              "heading": null,
                              "images_missing_alt": 1,
                              "title": null
                            },
                            "path": "path"
                          }
                        ],
                        "traffic_percent": 50
                      },
                      "reasoning": "Visitors who reach your pricing section buy at 4.1%, but 62% leave the home page before they scroll to it. Showing before and after detailing photos first helps drivers see the finish.",
                      "run_by_user_id": null,
                      "run_ended_at": null,
                      "run_started_at": null,
                      "status": "ready",
                      "target_stats": [
                        {
                          "direction": "up",
                          "estimate": 1240,
                          "metric": "gross_revenue",
                          "params": {
                            "from": "2026-11-10",
                            "product": "prod_Xr2mQ8nVt4Ld",
                            "to": "2026-11-16"
                          }
                        }
                      ],
                      "title": "Lead your home page with before and after detailing photos",
                      "type": "revise_landing_page",
                      "updated_at": "2026-11-17T05:14:02.907Z",
                      "workflow": {
                        "api_version": "2026-11-14",
                        "steps": [
                          {
                            "arguments": {
                              "id": "plan_hMQ3vTn8YkZd2",
                              "visibility": "hidden"
                            },
                            "error": null,
                            "operation": "updatePlan",
                            "status": "pending",
                            "title": "Offer the Interior Deep Clean package on the website"
                          },
                          {
                            "arguments": {
                              "id": "plan_Pro9kL2mNq4Xs",
                              "visibility": "hidden"
                            },
                            "error": null,
                            "operation": "updatePlan",
                            "status": "pending",
                            "title": "Offer the Ceramic Coating Package on the website"
                          },
                          {
                            "arguments": {
                              "id": "apbu_Draft9Qe4Ls"
                            },
                            "error": null,
                            "operation": "promoteAppBuild",
                            "status": "pending",
                            "title": "Lead your home page with before and after detailing photos"
                          },
                          {
                            "arguments": {
                              "account_id": "biz_3xV9cT7rQwLm",
                              "bucket_by": "anonymous",
                              "flag_key": "ei_reca_8kq2mztv4nlp",
                              "hypothesis": "If we make this change to the website for visitors, then more of them will buy, because 62% leave the home page before they scroll to the pricing section. Created by Economic Intelligence.",
                              "kind": "experiment",
                              "metadata": {
                                "page_paths": "/"
                              },
                              "name": "Lead your home page with before and after detailing photos",
                              "related_resource": {
                                "id": "app_Wq81LmZr0aXk",
                                "object": "app"
                              },
                              "target_stats": [
                                {
                                  "direction": "up",
                                  "estimate": 1240,
                                  "metric": "gross_revenue",
                                  "params": {
                                    "from": "2026-11-10",
                                    "product": "prod_Xr2mQ8nVt4Ld",
                                    "to": "2026-11-16"
                                  }
                                }
                              ],
                              "variants": [
                                {
                                  "name": "ei_change",
                                  "weight": 50
                                }
                              ]
                            },
                            "error": null,
                            "operation": "createExperiment",
                            "status": "pending",
                            "title": "Experiment · 50% · 7 days"
                          },
                          {
                            "arguments": {
                              "duration_days": 7,
                              "id": "{{steps[3].id}}"
                            },
                            "error": null,
                            "operation": "activateExperiment",
                            "status": "pending",
                            "title": "Start the test"
                          }
                        ]
                      }
                    }
                  ],
                  "page_info": {
                    "end_cursor": "MjAyNi0xMS0xN1QwNToxMjo0NA",
                    "has_next_page": false,
                    "has_previous_page": false,
                    "start_cursor": "MjAyNi0xMS0xN1QwNToxMjo0NA"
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
        let expectedResponse = ListRecommendedActionsResponse(
            data: [
                RecommendedAction(
                    accountId: "biz_3xV9cT7rQwLm",
                    createdAt: "2026-11-17T05:12:44.318Z",
                    experimentId: .null,
                    id: "reca_8kQ2mZtV4nLp",
                    preview: Nullable<RecommendedActionPreview>.value(RecommendedActionPreview.recommendedActionWebsitePreview(
                        RecommendedActionWebsitePreview(
                            appId: "app_Wq81LmZr0aXk",
                            arm: Nullable<String>.value("ei_change"),
                            baseBuildId: Nullable<String>.value("apbu_Base7Kp2Vn"),
                            changedResources: [
                                RecommendedActionChangedResource(
                                    id: "plan_Xr2mQ8nVt4Ld",
                                    resourceType: RecommendedActionChangedResourceResourceType.variant
                                )
                            ],
                            draftBuildId: "apbu_Draft9Qe4Ls",
                            flagKey: Nullable<String>.value("ei_reca_8kq2mztv4nlp"),
                            pagePaths: [
                                "/"
                            ],
                            seoChanges: [
                                RecommendedActionSeoChange(
                                    after: RecommendedActionSeoPage(
                                        description: .null,
                                        heading: .null,
                                        imagesMissingAlt: 1,
                                        title: .null
                                    ),
                                    before: RecommendedActionSeoPage(
                                        description: .null,
                                        heading: .null,
                                        imagesMissingAlt: 1,
                                        title: .null
                                    ),
                                    path: "path"
                                )
                            ],
                            trafficPercent: Nullable<Int>.value(50)
                        )
                    )),
                    reasoning: "Visitors who reach your pricing section buy at 4.1%, but 62% leave the home page before they scroll to it. Showing before and after detailing photos first helps drivers see the finish.",
                    runByUserId: .null,
                    runEndedAt: .null,
                    runStartedAt: .null,
                    status: RecommendedActionStatus.ready,
                    targetStats: [
                        RecommendedActionStat(
                            direction: RecommendedActionStatDirection.up,
                            estimate: Nullable<Double>.value(1240),
                            metric: "gross_revenue",
                            params: [
                                "from": JSONValue.string("2026-11-10"), 
                                "product": JSONValue.string("prod_Xr2mQ8nVt4Ld"), 
                                "to": JSONValue.string("2026-11-16")
                            ]
                        )
                    ],
                    title: "Lead your home page with before and after detailing photos",
                    type: RecommendedActionType.reviseLandingPage,
                    updatedAt: "2026-11-17T05:14:02.907Z",
                    workflow: Nullable<RecommendedActionWorkflow>.value(RecommendedActionWorkflow(
                        apiVersion: "2026-11-14",
                        steps: [
                            RecommendedActionWorkflowStep(
                                arguments: [
                                    "id": JSONValue.string("plan_hMQ3vTn8YkZd2"), 
                                    "visibility": JSONValue.string("hidden")
                                ],
                                error: .null,
                                operation: "updatePlan",
                                status: RecommendedActionWorkflowStepStatus.pending,
                                title: "Offer the Interior Deep Clean package on the website"
                            ),
                            RecommendedActionWorkflowStep(
                                arguments: [
                                    "id": JSONValue.string("plan_Pro9kL2mNq4Xs"), 
                                    "visibility": JSONValue.string("hidden")
                                ],
                                error: .null,
                                operation: "updatePlan",
                                status: RecommendedActionWorkflowStepStatus.pending,
                                title: "Offer the Ceramic Coating Package on the website"
                            ),
                            RecommendedActionWorkflowStep(
                                arguments: [
                                    "id": JSONValue.string("apbu_Draft9Qe4Ls")
                                ],
                                error: .null,
                                operation: "promoteAppBuild",
                                status: RecommendedActionWorkflowStepStatus.pending,
                                title: "Lead your home page with before and after detailing photos"
                            ),
                            RecommendedActionWorkflowStep(
                                arguments: [
                                    "account_id": JSONValue.string("biz_3xV9cT7rQwLm"), 
                                    "bucket_by": JSONValue.string("anonymous"), 
                                    "flag_key": JSONValue.string("ei_reca_8kq2mztv4nlp"), 
                                    "hypothesis": JSONValue.string("If we make this change to the website for visitors, then more of them will buy, because 62% leave the home page before they scroll to the pricing section. Created by Economic Intelligence."), 
                                    "kind": JSONValue.string("experiment"), 
                                    "metadata": JSONValue.object(
                                        [
                                            "page_paths": JSONValue.string("/")
                                        ]
                                    ), 
                                    "name": JSONValue.string("Lead your home page with before and after detailing photos"), 
                                    "related_resource": JSONValue.object(
                                        [
                                            "id": JSONValue.string("app_Wq81LmZr0aXk"), 
                                            "object": JSONValue.string("app")
                                        ]
                                    ), 
                                    "target_stats": JSONValue.array([
                                        JSONValue.object(
                                            [
                                                "direction": JSONValue.string("up"), 
                                                "estimate": JSONValue.number(1240), 
                                                "metric": JSONValue.string("gross_revenue"), 
                                                "params": JSONValue.object(
                                                    [
                                                        "from": JSONValue.string("2026-11-10"), 
                                                        "product": JSONValue.string("prod_Xr2mQ8nVt4Ld"), 
                                                        "to": JSONValue.string("2026-11-16")
                                                    ]
                                                )
                                            ]
                                        )
                                    ]), 
                                    "variants": JSONValue.array([
                                        JSONValue.object(
                                            [
                                                "name": JSONValue.string("ei_change"), 
                                                "weight": JSONValue.number(50)
                                            ]
                                        )
                                    ])
                                ],
                                error: .null,
                                operation: "createExperiment",
                                status: RecommendedActionWorkflowStepStatus.pending,
                                title: "Experiment · 50% · 7 days"
                            ),
                            RecommendedActionWorkflowStep(
                                arguments: [
                                    "duration_days": JSONValue.number(7), 
                                    "id": JSONValue.string("{{steps[3].id}}")
                                ],
                                error: .null,
                                operation: "activateExperiment",
                                status: RecommendedActionWorkflowStepStatus.pending,
                                title: "Start the test"
                            )
                        ]
                    ))
                )
            ],
            pageInfo: ListRecommendedActionsResponsePageInfo(
                endCursor: Nullable<String>.value("MjAyNi0xMS0xN1QwNToxMjo0NA"),
                hasNextPage: false,
                hasPreviousPage: false,
                startCursor: Nullable<String>.value("MjAyNi0xMS0xN1QwNToxMjo0NA")
            )
        )
        let response = try await client.recommendedActions.list(requestOptions: RequestOptions(additionalHeaders: stub.headers))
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
                      "created_at": "created_at",
                      "experiment_id": "experiment_id",
                      "id": "id",
                      "preview": {
                        "app_id": "app_id",
                        "arm": "arm",
                        "base_build_id": "base_build_id",
                        "changed_resources": [
                          {
                            "id": "id",
                            "resource_type": "variant"
                          },
                          {
                            "id": "id",
                            "resource_type": "variant"
                          }
                        ],
                        "draft_build_id": "draft_build_id",
                        "flag_key": "flag_key",
                        "page_paths": [
                          "page_paths",
                          "page_paths"
                        ],
                        "seo_changes": [
                          {
                            "after": {
                              "description": "description",
                              "heading": "heading",
                              "images_missing_alt": 1,
                              "title": "title"
                            },
                            "before": {
                              "description": "description",
                              "heading": "heading",
                              "images_missing_alt": 1,
                              "title": "title"
                            },
                            "path": "path"
                          },
                          {
                            "after": {
                              "description": "description",
                              "heading": "heading",
                              "images_missing_alt": 1,
                              "title": "title"
                            },
                            "before": {
                              "description": "description",
                              "heading": "heading",
                              "images_missing_alt": 1,
                              "title": "title"
                            },
                            "path": "path"
                          }
                        ],
                        "traffic_percent": 1
                      },
                      "reasoning": "reasoning",
                      "run_by_user_id": "run_by_user_id",
                      "run_ended_at": "run_ended_at",
                      "run_started_at": "run_started_at",
                      "status": "preparing",
                      "target_stats": [
                        {
                          "direction": "up",
                          "estimate": 1.1,
                          "metric": "metric",
                          "params": {
                            "params": {
                              "key": "value"
                            }
                          }
                        },
                        {
                          "direction": "up",
                          "estimate": 1.1,
                          "metric": "metric",
                          "params": {
                            "params": {
                              "key": "value"
                            }
                          }
                        }
                      ],
                      "title": "title",
                      "type": "create_message_automation",
                      "updated_at": "updated_at",
                      "workflow": {
                        "api_version": "api_version",
                        "steps": [
                          {
                            "arguments": {
                              "arguments": {
                                "key": "value"
                              }
                            },
                            "error": "error",
                            "operation": "operation",
                            "status": "pending",
                            "title": "title"
                          },
                          {
                            "arguments": {
                              "arguments": {
                                "key": "value"
                              }
                            },
                            "error": "error",
                            "operation": "operation",
                            "status": "pending",
                            "title": "title"
                          }
                        ]
                      }
                    },
                    {
                      "account_id": "account_id",
                      "created_at": "created_at",
                      "experiment_id": "experiment_id",
                      "id": "id",
                      "preview": {
                        "app_id": "app_id",
                        "arm": "arm",
                        "base_build_id": "base_build_id",
                        "changed_resources": [
                          {
                            "id": "id",
                            "resource_type": "variant"
                          },
                          {
                            "id": "id",
                            "resource_type": "variant"
                          }
                        ],
                        "draft_build_id": "draft_build_id",
                        "flag_key": "flag_key",
                        "page_paths": [
                          "page_paths",
                          "page_paths"
                        ],
                        "seo_changes": [
                          {
                            "after": {
                              "description": "description",
                              "heading": "heading",
                              "images_missing_alt": 1,
                              "title": "title"
                            },
                            "before": {
                              "description": "description",
                              "heading": "heading",
                              "images_missing_alt": 1,
                              "title": "title"
                            },
                            "path": "path"
                          },
                          {
                            "after": {
                              "description": "description",
                              "heading": "heading",
                              "images_missing_alt": 1,
                              "title": "title"
                            },
                            "before": {
                              "description": "description",
                              "heading": "heading",
                              "images_missing_alt": 1,
                              "title": "title"
                            },
                            "path": "path"
                          }
                        ],
                        "traffic_percent": 1
                      },
                      "reasoning": "reasoning",
                      "run_by_user_id": "run_by_user_id",
                      "run_ended_at": "run_ended_at",
                      "run_started_at": "run_started_at",
                      "status": "preparing",
                      "target_stats": [
                        {
                          "direction": "up",
                          "estimate": 1.1,
                          "metric": "metric",
                          "params": {
                            "params": {
                              "key": "value"
                            }
                          }
                        },
                        {
                          "direction": "up",
                          "estimate": 1.1,
                          "metric": "metric",
                          "params": {
                            "params": {
                              "key": "value"
                            }
                          }
                        }
                      ],
                      "title": "title",
                      "type": "create_message_automation",
                      "updated_at": "updated_at",
                      "workflow": {
                        "api_version": "api_version",
                        "steps": [
                          {
                            "arguments": {
                              "arguments": {
                                "key": "value"
                              }
                            },
                            "error": "error",
                            "operation": "operation",
                            "status": "pending",
                            "title": "title"
                          },
                          {
                            "arguments": {
                              "arguments": {
                                "key": "value"
                              }
                            },
                            "error": "error",
                            "operation": "operation",
                            "status": "pending",
                            "title": "title"
                          }
                        ]
                      }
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
        let expectedResponse = ListRecommendedActionsResponse(
            data: [
                RecommendedAction(
                    accountId: "account_id",
                    createdAt: "created_at",
                    experimentId: Nullable<String>.value("experiment_id"),
                    id: "id",
                    preview: Nullable<RecommendedActionPreview>.value(RecommendedActionPreview.recommendedActionWebsitePreview(
                        RecommendedActionWebsitePreview(
                            appId: "app_id",
                            arm: Nullable<String>.value("arm"),
                            baseBuildId: Nullable<String>.value("base_build_id"),
                            changedResources: [
                                RecommendedActionChangedResource(
                                    id: "id",
                                    resourceType: RecommendedActionChangedResourceResourceType.variant
                                ),
                                RecommendedActionChangedResource(
                                    id: "id",
                                    resourceType: RecommendedActionChangedResourceResourceType.variant
                                )
                            ],
                            draftBuildId: "draft_build_id",
                            flagKey: Nullable<String>.value("flag_key"),
                            pagePaths: [
                                "page_paths",
                                "page_paths"
                            ],
                            seoChanges: [
                                RecommendedActionSeoChange(
                                    after: RecommendedActionSeoPage(
                                        description: Nullable<String>.value("description"),
                                        heading: Nullable<String>.value("heading"),
                                        imagesMissingAlt: 1,
                                        title: Nullable<String>.value("title")
                                    ),
                                    before: RecommendedActionSeoPage(
                                        description: Nullable<String>.value("description"),
                                        heading: Nullable<String>.value("heading"),
                                        imagesMissingAlt: 1,
                                        title: Nullable<String>.value("title")
                                    ),
                                    path: "path"
                                ),
                                RecommendedActionSeoChange(
                                    after: RecommendedActionSeoPage(
                                        description: Nullable<String>.value("description"),
                                        heading: Nullable<String>.value("heading"),
                                        imagesMissingAlt: 1,
                                        title: Nullable<String>.value("title")
                                    ),
                                    before: RecommendedActionSeoPage(
                                        description: Nullable<String>.value("description"),
                                        heading: Nullable<String>.value("heading"),
                                        imagesMissingAlt: 1,
                                        title: Nullable<String>.value("title")
                                    ),
                                    path: "path"
                                )
                            ],
                            trafficPercent: Nullable<Int>.value(1)
                        )
                    )),
                    reasoning: "reasoning",
                    runByUserId: Nullable<String>.value("run_by_user_id"),
                    runEndedAt: Nullable<String>.value("run_ended_at"),
                    runStartedAt: Nullable<String>.value("run_started_at"),
                    status: RecommendedActionStatus.preparing,
                    targetStats: [
                        RecommendedActionStat(
                            direction: RecommendedActionStatDirection.up,
                            estimate: Nullable<Double>.value(1.1),
                            metric: "metric",
                            params: [
                                "params": JSONValue.object(
                                    [
                                        "key": JSONValue.string("value")
                                    ]
                                )
                            ]
                        ),
                        RecommendedActionStat(
                            direction: RecommendedActionStatDirection.up,
                            estimate: Nullable<Double>.value(1.1),
                            metric: "metric",
                            params: [
                                "params": JSONValue.object(
                                    [
                                        "key": JSONValue.string("value")
                                    ]
                                )
                            ]
                        )
                    ],
                    title: "title",
                    type: RecommendedActionType.createMessageAutomation,
                    updatedAt: "updated_at",
                    workflow: Nullable<RecommendedActionWorkflow>.value(RecommendedActionWorkflow(
                        apiVersion: "api_version",
                        steps: [
                            RecommendedActionWorkflowStep(
                                arguments: [
                                    "arguments": JSONValue.object(
                                        [
                                            "key": JSONValue.string("value")
                                        ]
                                    )
                                ],
                                error: Nullable<String>.value("error"),
                                operation: "operation",
                                status: RecommendedActionWorkflowStepStatus.pending,
                                title: "title"
                            ),
                            RecommendedActionWorkflowStep(
                                arguments: [
                                    "arguments": JSONValue.object(
                                        [
                                            "key": JSONValue.string("value")
                                        ]
                                    )
                                ],
                                error: Nullable<String>.value("error"),
                                operation: "operation",
                                status: RecommendedActionWorkflowStepStatus.pending,
                                title: "title"
                            )
                        ]
                    ))
                ),
                RecommendedAction(
                    accountId: "account_id",
                    createdAt: "created_at",
                    experimentId: Nullable<String>.value("experiment_id"),
                    id: "id",
                    preview: Nullable<RecommendedActionPreview>.value(RecommendedActionPreview.recommendedActionWebsitePreview(
                        RecommendedActionWebsitePreview(
                            appId: "app_id",
                            arm: Nullable<String>.value("arm"),
                            baseBuildId: Nullable<String>.value("base_build_id"),
                            changedResources: [
                                RecommendedActionChangedResource(
                                    id: "id",
                                    resourceType: RecommendedActionChangedResourceResourceType.variant
                                ),
                                RecommendedActionChangedResource(
                                    id: "id",
                                    resourceType: RecommendedActionChangedResourceResourceType.variant
                                )
                            ],
                            draftBuildId: "draft_build_id",
                            flagKey: Nullable<String>.value("flag_key"),
                            pagePaths: [
                                "page_paths",
                                "page_paths"
                            ],
                            seoChanges: [
                                RecommendedActionSeoChange(
                                    after: RecommendedActionSeoPage(
                                        description: Nullable<String>.value("description"),
                                        heading: Nullable<String>.value("heading"),
                                        imagesMissingAlt: 1,
                                        title: Nullable<String>.value("title")
                                    ),
                                    before: RecommendedActionSeoPage(
                                        description: Nullable<String>.value("description"),
                                        heading: Nullable<String>.value("heading"),
                                        imagesMissingAlt: 1,
                                        title: Nullable<String>.value("title")
                                    ),
                                    path: "path"
                                ),
                                RecommendedActionSeoChange(
                                    after: RecommendedActionSeoPage(
                                        description: Nullable<String>.value("description"),
                                        heading: Nullable<String>.value("heading"),
                                        imagesMissingAlt: 1,
                                        title: Nullable<String>.value("title")
                                    ),
                                    before: RecommendedActionSeoPage(
                                        description: Nullable<String>.value("description"),
                                        heading: Nullable<String>.value("heading"),
                                        imagesMissingAlt: 1,
                                        title: Nullable<String>.value("title")
                                    ),
                                    path: "path"
                                )
                            ],
                            trafficPercent: Nullable<Int>.value(1)
                        )
                    )),
                    reasoning: "reasoning",
                    runByUserId: Nullable<String>.value("run_by_user_id"),
                    runEndedAt: Nullable<String>.value("run_ended_at"),
                    runStartedAt: Nullable<String>.value("run_started_at"),
                    status: RecommendedActionStatus.preparing,
                    targetStats: [
                        RecommendedActionStat(
                            direction: RecommendedActionStatDirection.up,
                            estimate: Nullable<Double>.value(1.1),
                            metric: "metric",
                            params: [
                                "params": JSONValue.object(
                                    [
                                        "key": JSONValue.string("value")
                                    ]
                                )
                            ]
                        ),
                        RecommendedActionStat(
                            direction: RecommendedActionStatDirection.up,
                            estimate: Nullable<Double>.value(1.1),
                            metric: "metric",
                            params: [
                                "params": JSONValue.object(
                                    [
                                        "key": JSONValue.string("value")
                                    ]
                                )
                            ]
                        )
                    ],
                    title: "title",
                    type: RecommendedActionType.createMessageAutomation,
                    updatedAt: "updated_at",
                    workflow: Nullable<RecommendedActionWorkflow>.value(RecommendedActionWorkflow(
                        apiVersion: "api_version",
                        steps: [
                            RecommendedActionWorkflowStep(
                                arguments: [
                                    "arguments": JSONValue.object(
                                        [
                                            "key": JSONValue.string("value")
                                        ]
                                    )
                                ],
                                error: Nullable<String>.value("error"),
                                operation: "operation",
                                status: RecommendedActionWorkflowStepStatus.pending,
                                title: "title"
                            ),
                            RecommendedActionWorkflowStep(
                                arguments: [
                                    "arguments": JSONValue.object(
                                        [
                                            "key": JSONValue.string("value")
                                        ]
                                    )
                                ],
                                error: Nullable<String>.value("error"),
                                operation: "operation",
                                status: RecommendedActionWorkflowStepStatus.pending,
                                title: "title"
                            )
                        ]
                    ))
                )
            ],
            pageInfo: ListRecommendedActionsResponsePageInfo(
                endCursor: Nullable<String>.value("end_cursor"),
                hasNextPage: true,
                hasPreviousPage: true,
                startCursor: Nullable<String>.value("start_cursor")
            )
        )
        let response = try await client.recommendedActions.list(requestOptions: RequestOptions(additionalHeaders: stub.headers))
        try #require(response == expectedResponse)
    }

    @Test func retrieve1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "account_id": "biz_3xV9cT7rQwLm",
                  "created_at": "2026-11-17T05:12:44.318Z",
                  "experiment_id": null,
                  "id": "reca_8kQ2mZtV4nLp",
                  "preview": {
                    "app_id": "app_Wq81LmZr0aXk",
                    "arm": "ei_change",
                    "base_build_id": "apbu_Base7Kp2Vn",
                    "changed_resources": [
                      {
                        "id": "plan_Xr2mQ8nVt4Ld",
                        "resource_type": "variant"
                      }
                    ],
                    "draft_build_id": "apbu_Draft9Qe4Ls",
                    "flag_key": "ei_reca_8kq2mztv4nlp",
                    "page_paths": [
                      "/"
                    ],
                    "seo_changes": [
                      {
                        "after": {
                          "description": null,
                          "heading": null,
                          "images_missing_alt": 1,
                          "title": null
                        },
                        "before": {
                          "description": null,
                          "heading": null,
                          "images_missing_alt": 1,
                          "title": null
                        },
                        "path": "path"
                      }
                    ],
                    "traffic_percent": 50
                  },
                  "reasoning": "Visitors who reach your pricing section buy at 4.1%, but 62% leave the home page before they scroll to it. Showing before and after detailing photos first helps drivers see the finish.",
                  "run_by_user_id": null,
                  "run_ended_at": null,
                  "run_started_at": null,
                  "status": "ready",
                  "target_stats": [
                    {
                      "direction": "up",
                      "estimate": 1240,
                      "metric": "gross_revenue",
                      "params": {
                        "from": "2026-11-10",
                        "product": "prod_Xr2mQ8nVt4Ld",
                        "to": "2026-11-16"
                      }
                    }
                  ],
                  "title": "Lead your home page with before and after detailing photos",
                  "type": "revise_landing_page",
                  "updated_at": "2026-11-17T05:14:02.907Z",
                  "workflow": {
                    "api_version": "2026-11-14",
                    "steps": [
                      {
                        "arguments": {
                          "id": "plan_hMQ3vTn8YkZd2",
                          "visibility": "hidden"
                        },
                        "error": null,
                        "operation": "updatePlan",
                        "status": "pending",
                        "title": "Offer the Interior Deep Clean package on the website"
                      },
                      {
                        "arguments": {
                          "id": "plan_Pro9kL2mNq4Xs",
                          "visibility": "hidden"
                        },
                        "error": null,
                        "operation": "updatePlan",
                        "status": "pending",
                        "title": "Offer the Ceramic Coating Package on the website"
                      },
                      {
                        "arguments": {
                          "id": "apbu_Draft9Qe4Ls"
                        },
                        "error": null,
                        "operation": "promoteAppBuild",
                        "status": "pending",
                        "title": "Lead your home page with before and after detailing photos"
                      },
                      {
                        "arguments": {
                          "account_id": "biz_3xV9cT7rQwLm",
                          "bucket_by": "anonymous",
                          "flag_key": "ei_reca_8kq2mztv4nlp",
                          "hypothesis": "If we make this change to the website for visitors, then more of them will buy, because 62% leave the home page before they scroll to the pricing section. Created by Economic Intelligence.",
                          "kind": "experiment",
                          "metadata": {
                            "page_paths": "/"
                          },
                          "name": "Lead your home page with before and after detailing photos",
                          "related_resource": {
                            "id": "app_Wq81LmZr0aXk",
                            "object": "app"
                          },
                          "target_stats": [
                            {
                              "direction": "up",
                              "estimate": 1240,
                              "metric": "gross_revenue",
                              "params": {
                                "from": "2026-11-10",
                                "product": "prod_Xr2mQ8nVt4Ld",
                                "to": "2026-11-16"
                              }
                            }
                          ],
                          "variants": [
                            {
                              "name": "ei_change",
                              "weight": 50
                            }
                          ]
                        },
                        "error": null,
                        "operation": "createExperiment",
                        "status": "pending",
                        "title": "Experiment · 50% · 7 days"
                      },
                      {
                        "arguments": {
                          "duration_days": 7,
                          "id": "{{steps[3].id}}"
                        },
                        "error": null,
                        "operation": "activateExperiment",
                        "status": "pending",
                        "title": "Start the test"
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
        let expectedResponse = RecommendedAction(
            accountId: "biz_3xV9cT7rQwLm",
            createdAt: "2026-11-17T05:12:44.318Z",
            experimentId: .null,
            id: "reca_8kQ2mZtV4nLp",
            preview: Nullable<RecommendedActionPreview>.value(RecommendedActionPreview.recommendedActionWebsitePreview(
                RecommendedActionWebsitePreview(
                    appId: "app_Wq81LmZr0aXk",
                    arm: Nullable<String>.value("ei_change"),
                    baseBuildId: Nullable<String>.value("apbu_Base7Kp2Vn"),
                    changedResources: [
                        RecommendedActionChangedResource(
                            id: "plan_Xr2mQ8nVt4Ld",
                            resourceType: RecommendedActionChangedResourceResourceType.variant
                        )
                    ],
                    draftBuildId: "apbu_Draft9Qe4Ls",
                    flagKey: Nullable<String>.value("ei_reca_8kq2mztv4nlp"),
                    pagePaths: [
                        "/"
                    ],
                    seoChanges: [
                        RecommendedActionSeoChange(
                            after: RecommendedActionSeoPage(
                                description: .null,
                                heading: .null,
                                imagesMissingAlt: 1,
                                title: .null
                            ),
                            before: RecommendedActionSeoPage(
                                description: .null,
                                heading: .null,
                                imagesMissingAlt: 1,
                                title: .null
                            ),
                            path: "path"
                        )
                    ],
                    trafficPercent: Nullable<Int>.value(50)
                )
            )),
            reasoning: "Visitors who reach your pricing section buy at 4.1%, but 62% leave the home page before they scroll to it. Showing before and after detailing photos first helps drivers see the finish.",
            runByUserId: .null,
            runEndedAt: .null,
            runStartedAt: .null,
            status: RecommendedActionStatus.ready,
            targetStats: [
                RecommendedActionStat(
                    direction: RecommendedActionStatDirection.up,
                    estimate: Nullable<Double>.value(1240),
                    metric: "gross_revenue",
                    params: [
                        "from": JSONValue.string("2026-11-10"), 
                        "product": JSONValue.string("prod_Xr2mQ8nVt4Ld"), 
                        "to": JSONValue.string("2026-11-16")
                    ]
                )
            ],
            title: "Lead your home page with before and after detailing photos",
            type: RecommendedActionType.reviseLandingPage,
            updatedAt: "2026-11-17T05:14:02.907Z",
            workflow: Nullable<RecommendedActionWorkflow>.value(RecommendedActionWorkflow(
                apiVersion: "2026-11-14",
                steps: [
                    RecommendedActionWorkflowStep(
                        arguments: [
                            "id": JSONValue.string("plan_hMQ3vTn8YkZd2"), 
                            "visibility": JSONValue.string("hidden")
                        ],
                        error: .null,
                        operation: "updatePlan",
                        status: RecommendedActionWorkflowStepStatus.pending,
                        title: "Offer the Interior Deep Clean package on the website"
                    ),
                    RecommendedActionWorkflowStep(
                        arguments: [
                            "id": JSONValue.string("plan_Pro9kL2mNq4Xs"), 
                            "visibility": JSONValue.string("hidden")
                        ],
                        error: .null,
                        operation: "updatePlan",
                        status: RecommendedActionWorkflowStepStatus.pending,
                        title: "Offer the Ceramic Coating Package on the website"
                    ),
                    RecommendedActionWorkflowStep(
                        arguments: [
                            "id": JSONValue.string("apbu_Draft9Qe4Ls")
                        ],
                        error: .null,
                        operation: "promoteAppBuild",
                        status: RecommendedActionWorkflowStepStatus.pending,
                        title: "Lead your home page with before and after detailing photos"
                    ),
                    RecommendedActionWorkflowStep(
                        arguments: [
                            "account_id": JSONValue.string("biz_3xV9cT7rQwLm"), 
                            "bucket_by": JSONValue.string("anonymous"), 
                            "flag_key": JSONValue.string("ei_reca_8kq2mztv4nlp"), 
                            "hypothesis": JSONValue.string("If we make this change to the website for visitors, then more of them will buy, because 62% leave the home page before they scroll to the pricing section. Created by Economic Intelligence."), 
                            "kind": JSONValue.string("experiment"), 
                            "metadata": JSONValue.object(
                                [
                                    "page_paths": JSONValue.string("/")
                                ]
                            ), 
                            "name": JSONValue.string("Lead your home page with before and after detailing photos"), 
                            "related_resource": JSONValue.object(
                                [
                                    "id": JSONValue.string("app_Wq81LmZr0aXk"), 
                                    "object": JSONValue.string("app")
                                ]
                            ), 
                            "target_stats": JSONValue.array([
                                JSONValue.object(
                                    [
                                        "direction": JSONValue.string("up"), 
                                        "estimate": JSONValue.number(1240), 
                                        "metric": JSONValue.string("gross_revenue"), 
                                        "params": JSONValue.object(
                                            [
                                                "from": JSONValue.string("2026-11-10"), 
                                                "product": JSONValue.string("prod_Xr2mQ8nVt4Ld"), 
                                                "to": JSONValue.string("2026-11-16")
                                            ]
                                        )
                                    ]
                                )
                            ]), 
                            "variants": JSONValue.array([
                                JSONValue.object(
                                    [
                                        "name": JSONValue.string("ei_change"), 
                                        "weight": JSONValue.number(50)
                                    ]
                                )
                            ])
                        ],
                        error: .null,
                        operation: "createExperiment",
                        status: RecommendedActionWorkflowStepStatus.pending,
                        title: "Experiment · 50% · 7 days"
                    ),
                    RecommendedActionWorkflowStep(
                        arguments: [
                            "duration_days": JSONValue.number(7), 
                            "id": JSONValue.string("{{steps[3].id}}")
                        ],
                        error: .null,
                        operation: "activateExperiment",
                        status: RecommendedActionWorkflowStepStatus.pending,
                        title: "Start the test"
                    )
                ]
            ))
        )
        let response = try await client.recommendedActions.retrieve(
            id: "reca_xxxxxxxxxxxxx",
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
                  "created_at": "created_at",
                  "experiment_id": "experiment_id",
                  "id": "id",
                  "preview": {
                    "app_id": "app_id",
                    "arm": "arm",
                    "base_build_id": "base_build_id",
                    "changed_resources": [
                      {
                        "id": "id",
                        "resource_type": "variant"
                      },
                      {
                        "id": "id",
                        "resource_type": "variant"
                      }
                    ],
                    "draft_build_id": "draft_build_id",
                    "flag_key": "flag_key",
                    "page_paths": [
                      "page_paths",
                      "page_paths"
                    ],
                    "seo_changes": [
                      {
                        "after": {
                          "description": "description",
                          "heading": "heading",
                          "images_missing_alt": 1,
                          "title": "title"
                        },
                        "before": {
                          "description": "description",
                          "heading": "heading",
                          "images_missing_alt": 1,
                          "title": "title"
                        },
                        "path": "path"
                      },
                      {
                        "after": {
                          "description": "description",
                          "heading": "heading",
                          "images_missing_alt": 1,
                          "title": "title"
                        },
                        "before": {
                          "description": "description",
                          "heading": "heading",
                          "images_missing_alt": 1,
                          "title": "title"
                        },
                        "path": "path"
                      }
                    ],
                    "traffic_percent": 1
                  },
                  "reasoning": "reasoning",
                  "run_by_user_id": "run_by_user_id",
                  "run_ended_at": "run_ended_at",
                  "run_started_at": "run_started_at",
                  "status": "preparing",
                  "target_stats": [
                    {
                      "direction": "up",
                      "estimate": 1.1,
                      "metric": "metric",
                      "params": {
                        "params": {
                          "key": "value"
                        }
                      }
                    },
                    {
                      "direction": "up",
                      "estimate": 1.1,
                      "metric": "metric",
                      "params": {
                        "params": {
                          "key": "value"
                        }
                      }
                    }
                  ],
                  "title": "title",
                  "type": "create_message_automation",
                  "updated_at": "updated_at",
                  "workflow": {
                    "api_version": "api_version",
                    "steps": [
                      {
                        "arguments": {
                          "arguments": {
                            "key": "value"
                          }
                        },
                        "error": "error",
                        "operation": "operation",
                        "status": "pending",
                        "title": "title"
                      },
                      {
                        "arguments": {
                          "arguments": {
                            "key": "value"
                          }
                        },
                        "error": "error",
                        "operation": "operation",
                        "status": "pending",
                        "title": "title"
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
        let expectedResponse = RecommendedAction(
            accountId: "account_id",
            createdAt: "created_at",
            experimentId: Nullable<String>.value("experiment_id"),
            id: "id",
            preview: Nullable<RecommendedActionPreview>.value(RecommendedActionPreview.recommendedActionWebsitePreview(
                RecommendedActionWebsitePreview(
                    appId: "app_id",
                    arm: Nullable<String>.value("arm"),
                    baseBuildId: Nullable<String>.value("base_build_id"),
                    changedResources: [
                        RecommendedActionChangedResource(
                            id: "id",
                            resourceType: RecommendedActionChangedResourceResourceType.variant
                        ),
                        RecommendedActionChangedResource(
                            id: "id",
                            resourceType: RecommendedActionChangedResourceResourceType.variant
                        )
                    ],
                    draftBuildId: "draft_build_id",
                    flagKey: Nullable<String>.value("flag_key"),
                    pagePaths: [
                        "page_paths",
                        "page_paths"
                    ],
                    seoChanges: [
                        RecommendedActionSeoChange(
                            after: RecommendedActionSeoPage(
                                description: Nullable<String>.value("description"),
                                heading: Nullable<String>.value("heading"),
                                imagesMissingAlt: 1,
                                title: Nullable<String>.value("title")
                            ),
                            before: RecommendedActionSeoPage(
                                description: Nullable<String>.value("description"),
                                heading: Nullable<String>.value("heading"),
                                imagesMissingAlt: 1,
                                title: Nullable<String>.value("title")
                            ),
                            path: "path"
                        ),
                        RecommendedActionSeoChange(
                            after: RecommendedActionSeoPage(
                                description: Nullable<String>.value("description"),
                                heading: Nullable<String>.value("heading"),
                                imagesMissingAlt: 1,
                                title: Nullable<String>.value("title")
                            ),
                            before: RecommendedActionSeoPage(
                                description: Nullable<String>.value("description"),
                                heading: Nullable<String>.value("heading"),
                                imagesMissingAlt: 1,
                                title: Nullable<String>.value("title")
                            ),
                            path: "path"
                        )
                    ],
                    trafficPercent: Nullable<Int>.value(1)
                )
            )),
            reasoning: "reasoning",
            runByUserId: Nullable<String>.value("run_by_user_id"),
            runEndedAt: Nullable<String>.value("run_ended_at"),
            runStartedAt: Nullable<String>.value("run_started_at"),
            status: RecommendedActionStatus.preparing,
            targetStats: [
                RecommendedActionStat(
                    direction: RecommendedActionStatDirection.up,
                    estimate: Nullable<Double>.value(1.1),
                    metric: "metric",
                    params: [
                        "params": JSONValue.object(
                            [
                                "key": JSONValue.string("value")
                            ]
                        )
                    ]
                ),
                RecommendedActionStat(
                    direction: RecommendedActionStatDirection.up,
                    estimate: Nullable<Double>.value(1.1),
                    metric: "metric",
                    params: [
                        "params": JSONValue.object(
                            [
                                "key": JSONValue.string("value")
                            ]
                        )
                    ]
                )
            ],
            title: "title",
            type: RecommendedActionType.createMessageAutomation,
            updatedAt: "updated_at",
            workflow: Nullable<RecommendedActionWorkflow>.value(RecommendedActionWorkflow(
                apiVersion: "api_version",
                steps: [
                    RecommendedActionWorkflowStep(
                        arguments: [
                            "arguments": JSONValue.object(
                                [
                                    "key": JSONValue.string("value")
                                ]
                            )
                        ],
                        error: Nullable<String>.value("error"),
                        operation: "operation",
                        status: RecommendedActionWorkflowStepStatus.pending,
                        title: "title"
                    ),
                    RecommendedActionWorkflowStep(
                        arguments: [
                            "arguments": JSONValue.object(
                                [
                                    "key": JSONValue.string("value")
                                ]
                            )
                        ],
                        error: Nullable<String>.value("error"),
                        operation: "operation",
                        status: RecommendedActionWorkflowStepStatus.pending,
                        title: "title"
                    )
                ]
            ))
        )
        let response = try await client.recommendedActions.retrieve(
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
                  "created_at": "2026-01-01T12:00:00.000Z",
                  "experiment_id": "experiment_id",
                  "id": "reca_xxxxxxxxxxxxxx",
                  "preview": {
                    "app_id": "app_xxxxxxxxxxxxxx",
                    "arm": "ei_change",
                    "base_build_id": "apbu_xxxxxxxxxxxxxx",
                    "changed_resources": [
                      {
                        "id": "plan_xxxxxxxxxxxxxx",
                        "resource_type": "variant"
                      }
                    ],
                    "draft_build_id": "apbu_xxxxxxxxxxxxxx",
                    "flag_key": "ei_reca_xxxxxxxxxxxxxx",
                    "page_paths": [
                      "/"
                    ],
                    "seo_changes": [
                      {
                        "after": {
                          "description": null,
                          "heading": null,
                          "images_missing_alt": 1,
                          "title": null
                        },
                        "before": {
                          "description": null,
                          "heading": null,
                          "images_missing_alt": 1,
                          "title": null
                        },
                        "path": "path"
                      }
                    ],
                    "traffic_percent": 50
                  },
                  "reasoning": "Visitors who reach your pricing section buy, but most leave the home page before they scroll to it.",
                  "run_by_user_id": "user_xxxxxxxxxxxxxx",
                  "run_ended_at": "run_ended_at",
                  "run_started_at": "2026-01-01T12:00:00.000Z",
                  "status": "preparing",
                  "target_stats": [
                    {
                      "direction": "up",
                      "estimate": 1240,
                      "metric": "gross_revenue",
                      "params": {
                        "from": "2026-01-01",
                        "product": "prod_xxxxxxxxxxxxxx",
                        "to": "2026-01-01"
                      }
                    }
                  ],
                  "title": "Lead your home page with before and after detailing photos",
                  "type": "create_message_automation",
                  "updated_at": "2026-01-01T12:00:00.000Z",
                  "workflow": {
                    "api_version": "2026-01-01",
                    "steps": [
                      {
                        "arguments": {
                          "action_type": "email",
                          "automation_id": "{{steps[0].id}}",
                          "source_code": "import { message } from \"whop:message\";\nexport const example = {};\nexport const load = () => example;\nexport default () => message.send({\"subject\":\"Your renewal is coming up\",\"text\":\"Check your payment method.\",\"html\":\"\\u003cdiv style=\\\"max-width:520px;margin:24px 0 0;padding:0 16px;font-family:-apple-system,BlinkMacSystemFont,'Segoe UI',Helvetica,Arial,sans-serif;font-size:16px;line-height:25px;word-wrap:break-word;overflow-wrap:anywhere;\\\"\\u003e\\u003cp\\u003eCheck your payment method.\\u003c/p\\u003e\\u003c/div\\u003e\",\"preheader\":\"Check your payment method.\"});"
                        },
                        "error": null,
                        "operation": "createAutomationStep",
                        "status": "pending",
                        "title": "Email · Renewal reminder"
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
        let expectedResponse = RecommendedAction(
            accountId: "biz_xxxxxxxxxxxxxx",
            createdAt: "2026-01-01T12:00:00.000Z",
            experimentId: Nullable<String>.value("experiment_id"),
            id: "reca_xxxxxxxxxxxxxx",
            preview: Nullable<RecommendedActionPreview>.value(RecommendedActionPreview.recommendedActionWebsitePreview(
                RecommendedActionWebsitePreview(
                    appId: "app_xxxxxxxxxxxxxx",
                    arm: Nullable<String>.value("ei_change"),
                    baseBuildId: Nullable<String>.value("apbu_xxxxxxxxxxxxxx"),
                    changedResources: [
                        RecommendedActionChangedResource(
                            id: "plan_xxxxxxxxxxxxxx",
                            resourceType: RecommendedActionChangedResourceResourceType.variant
                        )
                    ],
                    draftBuildId: "apbu_xxxxxxxxxxxxxx",
                    flagKey: Nullable<String>.value("ei_reca_xxxxxxxxxxxxxx"),
                    pagePaths: [
                        "/"
                    ],
                    seoChanges: [
                        RecommendedActionSeoChange(
                            after: RecommendedActionSeoPage(
                                description: .null,
                                heading: .null,
                                imagesMissingAlt: 1,
                                title: .null
                            ),
                            before: RecommendedActionSeoPage(
                                description: .null,
                                heading: .null,
                                imagesMissingAlt: 1,
                                title: .null
                            ),
                            path: "path"
                        )
                    ],
                    trafficPercent: Nullable<Int>.value(50)
                )
            )),
            reasoning: "Visitors who reach your pricing section buy, but most leave the home page before they scroll to it.",
            runByUserId: Nullable<String>.value("user_xxxxxxxxxxxxxx"),
            runEndedAt: Nullable<String>.value("run_ended_at"),
            runStartedAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            status: RecommendedActionStatus.preparing,
            targetStats: [
                RecommendedActionStat(
                    direction: RecommendedActionStatDirection.up,
                    estimate: Nullable<Double>.value(1240),
                    metric: "gross_revenue",
                    params: [
                        "from": JSONValue.string("2026-01-01"), 
                        "product": JSONValue.string("prod_xxxxxxxxxxxxxx"), 
                        "to": JSONValue.string("2026-01-01")
                    ]
                )
            ],
            title: "Lead your home page with before and after detailing photos",
            type: RecommendedActionType.createMessageAutomation,
            updatedAt: "2026-01-01T12:00:00.000Z",
            workflow: Nullable<RecommendedActionWorkflow>.value(RecommendedActionWorkflow(
                apiVersion: "2026-01-01",
                steps: [
                    RecommendedActionWorkflowStep(
                        arguments: [
                            "action_type": JSONValue.string("email"), 
                            "automation_id": JSONValue.string("{{steps[0].id}}"), 
                            "source_code": JSONValue.string("import { message } from \"whop:message\";\nexport const example = {};\nexport const load = () => example;\nexport default () => message.send({\"subject\":\"Your renewal is coming up\",\"text\":\"Check your payment method.\",\"html\":\"\\u003cdiv style=\\\"max-width:520px;margin:24px 0 0;padding:0 16px;font-family:-apple-system,BlinkMacSystemFont,'Segoe UI',Helvetica,Arial,sans-serif;font-size:16px;line-height:25px;word-wrap:break-word;overflow-wrap:anywhere;\\\"\\u003e\\u003cp\\u003eCheck your payment method.\\u003c/p\\u003e\\u003c/div\\u003e\",\"preheader\":\"Check your payment method.\"});")
                        ],
                        error: .null,
                        operation: "createAutomationStep",
                        status: RecommendedActionWorkflowStepStatus.pending,
                        title: "Email · Renewal reminder"
                    )
                ]
            ))
        )
        let response = try await client.recommendedActions.update(
            id: "reca_xxxxxxxxxxxxx",
            request: .init(workflow: UpdateRecommendedActionsRequestWorkflow(
                steps: [
                    UpdateRecommendedActionsRequestWorkflowStepsItem(

                    )
                ]
            )),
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
                  "created_at": "created_at",
                  "experiment_id": "experiment_id",
                  "id": "id",
                  "preview": {
                    "app_id": "app_id",
                    "arm": "arm",
                    "base_build_id": "base_build_id",
                    "changed_resources": [
                      {
                        "id": "id",
                        "resource_type": "variant"
                      },
                      {
                        "id": "id",
                        "resource_type": "variant"
                      }
                    ],
                    "draft_build_id": "draft_build_id",
                    "flag_key": "flag_key",
                    "page_paths": [
                      "page_paths",
                      "page_paths"
                    ],
                    "seo_changes": [
                      {
                        "after": {
                          "description": "description",
                          "heading": "heading",
                          "images_missing_alt": 1,
                          "title": "title"
                        },
                        "before": {
                          "description": "description",
                          "heading": "heading",
                          "images_missing_alt": 1,
                          "title": "title"
                        },
                        "path": "path"
                      },
                      {
                        "after": {
                          "description": "description",
                          "heading": "heading",
                          "images_missing_alt": 1,
                          "title": "title"
                        },
                        "before": {
                          "description": "description",
                          "heading": "heading",
                          "images_missing_alt": 1,
                          "title": "title"
                        },
                        "path": "path"
                      }
                    ],
                    "traffic_percent": 1
                  },
                  "reasoning": "reasoning",
                  "run_by_user_id": "run_by_user_id",
                  "run_ended_at": "run_ended_at",
                  "run_started_at": "run_started_at",
                  "status": "preparing",
                  "target_stats": [
                    {
                      "direction": "up",
                      "estimate": 1.1,
                      "metric": "metric",
                      "params": {
                        "params": {
                          "key": "value"
                        }
                      }
                    },
                    {
                      "direction": "up",
                      "estimate": 1.1,
                      "metric": "metric",
                      "params": {
                        "params": {
                          "key": "value"
                        }
                      }
                    }
                  ],
                  "title": "title",
                  "type": "create_message_automation",
                  "updated_at": "updated_at",
                  "workflow": {
                    "api_version": "api_version",
                    "steps": [
                      {
                        "arguments": {
                          "arguments": {
                            "key": "value"
                          }
                        },
                        "error": "error",
                        "operation": "operation",
                        "status": "pending",
                        "title": "title"
                      },
                      {
                        "arguments": {
                          "arguments": {
                            "key": "value"
                          }
                        },
                        "error": "error",
                        "operation": "operation",
                        "status": "pending",
                        "title": "title"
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
        let expectedResponse = RecommendedAction(
            accountId: "account_id",
            createdAt: "created_at",
            experimentId: Nullable<String>.value("experiment_id"),
            id: "id",
            preview: Nullable<RecommendedActionPreview>.value(RecommendedActionPreview.recommendedActionWebsitePreview(
                RecommendedActionWebsitePreview(
                    appId: "app_id",
                    arm: Nullable<String>.value("arm"),
                    baseBuildId: Nullable<String>.value("base_build_id"),
                    changedResources: [
                        RecommendedActionChangedResource(
                            id: "id",
                            resourceType: RecommendedActionChangedResourceResourceType.variant
                        ),
                        RecommendedActionChangedResource(
                            id: "id",
                            resourceType: RecommendedActionChangedResourceResourceType.variant
                        )
                    ],
                    draftBuildId: "draft_build_id",
                    flagKey: Nullable<String>.value("flag_key"),
                    pagePaths: [
                        "page_paths",
                        "page_paths"
                    ],
                    seoChanges: [
                        RecommendedActionSeoChange(
                            after: RecommendedActionSeoPage(
                                description: Nullable<String>.value("description"),
                                heading: Nullable<String>.value("heading"),
                                imagesMissingAlt: 1,
                                title: Nullable<String>.value("title")
                            ),
                            before: RecommendedActionSeoPage(
                                description: Nullable<String>.value("description"),
                                heading: Nullable<String>.value("heading"),
                                imagesMissingAlt: 1,
                                title: Nullable<String>.value("title")
                            ),
                            path: "path"
                        ),
                        RecommendedActionSeoChange(
                            after: RecommendedActionSeoPage(
                                description: Nullable<String>.value("description"),
                                heading: Nullable<String>.value("heading"),
                                imagesMissingAlt: 1,
                                title: Nullable<String>.value("title")
                            ),
                            before: RecommendedActionSeoPage(
                                description: Nullable<String>.value("description"),
                                heading: Nullable<String>.value("heading"),
                                imagesMissingAlt: 1,
                                title: Nullable<String>.value("title")
                            ),
                            path: "path"
                        )
                    ],
                    trafficPercent: Nullable<Int>.value(1)
                )
            )),
            reasoning: "reasoning",
            runByUserId: Nullable<String>.value("run_by_user_id"),
            runEndedAt: Nullable<String>.value("run_ended_at"),
            runStartedAt: Nullable<String>.value("run_started_at"),
            status: RecommendedActionStatus.preparing,
            targetStats: [
                RecommendedActionStat(
                    direction: RecommendedActionStatDirection.up,
                    estimate: Nullable<Double>.value(1.1),
                    metric: "metric",
                    params: [
                        "params": JSONValue.object(
                            [
                                "key": JSONValue.string("value")
                            ]
                        )
                    ]
                ),
                RecommendedActionStat(
                    direction: RecommendedActionStatDirection.up,
                    estimate: Nullable<Double>.value(1.1),
                    metric: "metric",
                    params: [
                        "params": JSONValue.object(
                            [
                                "key": JSONValue.string("value")
                            ]
                        )
                    ]
                )
            ],
            title: "title",
            type: RecommendedActionType.createMessageAutomation,
            updatedAt: "updated_at",
            workflow: Nullable<RecommendedActionWorkflow>.value(RecommendedActionWorkflow(
                apiVersion: "api_version",
                steps: [
                    RecommendedActionWorkflowStep(
                        arguments: [
                            "arguments": JSONValue.object(
                                [
                                    "key": JSONValue.string("value")
                                ]
                            )
                        ],
                        error: Nullable<String>.value("error"),
                        operation: "operation",
                        status: RecommendedActionWorkflowStepStatus.pending,
                        title: "title"
                    ),
                    RecommendedActionWorkflowStep(
                        arguments: [
                            "arguments": JSONValue.object(
                                [
                                    "key": JSONValue.string("value")
                                ]
                            )
                        ],
                        error: Nullable<String>.value("error"),
                        operation: "operation",
                        status: RecommendedActionWorkflowStepStatus.pending,
                        title: "title"
                    )
                ]
            ))
        )
        let response = try await client.recommendedActions.update(
            id: "id",
            request: .init(workflow: UpdateRecommendedActionsRequestWorkflow(
                steps: [
                    UpdateRecommendedActionsRequestWorkflowStepsItem(

                    ),
                    UpdateRecommendedActionsRequestWorkflowStepsItem(

                    )
                ]
            )),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func dismiss1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "account_id": "biz_3xV9cT7rQwLm",
                  "created_at": "2026-11-17T05:12:44.318Z",
                  "experiment_id": null,
                  "id": "reca_8kQ2mZtV4nLp",
                  "preview": {
                    "app_id": "app_Wq81LmZr0aXk",
                    "arm": "ei_change",
                    "base_build_id": "apbu_Base7Kp2Vn",
                    "changed_resources": [
                      {
                        "id": "plan_Xr2mQ8nVt4Ld",
                        "resource_type": "variant"
                      }
                    ],
                    "draft_build_id": "apbu_Draft9Qe4Ls",
                    "flag_key": "ei_reca_8kq2mztv4nlp",
                    "page_paths": [
                      "/"
                    ],
                    "seo_changes": [
                      {
                        "after": {
                          "description": null,
                          "heading": null,
                          "images_missing_alt": 1,
                          "title": null
                        },
                        "before": {
                          "description": null,
                          "heading": null,
                          "images_missing_alt": 1,
                          "title": null
                        },
                        "path": "path"
                      }
                    ],
                    "traffic_percent": 50
                  },
                  "reasoning": "Visitors who reach your pricing section buy at 4.1%, but 62% leave the home page before they scroll to it. Showing before and after detailing photos first helps drivers see the finish.",
                  "run_by_user_id": null,
                  "run_ended_at": null,
                  "run_started_at": null,
                  "status": "dismissed",
                  "target_stats": [
                    {
                      "direction": "up",
                      "estimate": 1240,
                      "metric": "gross_revenue",
                      "params": {
                        "from": "2026-11-10",
                        "product": "prod_Xr2mQ8nVt4Ld",
                        "to": "2026-11-16"
                      }
                    }
                  ],
                  "title": "Lead your home page with before and after detailing photos",
                  "type": "revise_landing_page",
                  "updated_at": "2026-11-17T15:40:27.006Z",
                  "workflow": {
                    "api_version": "2026-11-14",
                    "steps": [
                      {
                        "arguments": {
                          "id": "plan_hMQ3vTn8YkZd2",
                          "visibility": "hidden"
                        },
                        "error": null,
                        "operation": "updatePlan",
                        "status": "pending",
                        "title": "Offer the Interior Deep Clean package on the website"
                      },
                      {
                        "arguments": {
                          "id": "plan_Pro9kL2mNq4Xs",
                          "visibility": "hidden"
                        },
                        "error": null,
                        "operation": "updatePlan",
                        "status": "pending",
                        "title": "Offer the Ceramic Coating Package on the website"
                      },
                      {
                        "arguments": {
                          "id": "apbu_Draft9Qe4Ls"
                        },
                        "error": null,
                        "operation": "promoteAppBuild",
                        "status": "pending",
                        "title": "Lead your home page with before and after detailing photos"
                      },
                      {
                        "arguments": {
                          "account_id": "biz_3xV9cT7rQwLm",
                          "bucket_by": "anonymous",
                          "flag_key": "ei_reca_8kq2mztv4nlp",
                          "hypothesis": "If we make this change to the website for visitors, then more of them will buy, because 62% leave the home page before they scroll to the pricing section. Created by Economic Intelligence.",
                          "kind": "experiment",
                          "metadata": {
                            "page_paths": "/"
                          },
                          "name": "Lead your home page with before and after detailing photos",
                          "related_resource": {
                            "id": "app_Wq81LmZr0aXk",
                            "object": "app"
                          },
                          "target_stats": [
                            {
                              "direction": "up",
                              "estimate": 1240,
                              "metric": "gross_revenue",
                              "params": {
                                "from": "2026-11-10",
                                "product": "prod_Xr2mQ8nVt4Ld",
                                "to": "2026-11-16"
                              }
                            }
                          ],
                          "variants": [
                            {
                              "name": "ei_change",
                              "weight": 50
                            }
                          ]
                        },
                        "error": null,
                        "operation": "createExperiment",
                        "status": "pending",
                        "title": "Experiment · 50% · 7 days"
                      },
                      {
                        "arguments": {
                          "duration_days": 7,
                          "id": "{{steps[3].id}}"
                        },
                        "error": null,
                        "operation": "activateExperiment",
                        "status": "pending",
                        "title": "Start the test"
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
        let expectedResponse = RecommendedAction(
            accountId: "biz_3xV9cT7rQwLm",
            createdAt: "2026-11-17T05:12:44.318Z",
            experimentId: .null,
            id: "reca_8kQ2mZtV4nLp",
            preview: Nullable<RecommendedActionPreview>.value(RecommendedActionPreview.recommendedActionWebsitePreview(
                RecommendedActionWebsitePreview(
                    appId: "app_Wq81LmZr0aXk",
                    arm: Nullable<String>.value("ei_change"),
                    baseBuildId: Nullable<String>.value("apbu_Base7Kp2Vn"),
                    changedResources: [
                        RecommendedActionChangedResource(
                            id: "plan_Xr2mQ8nVt4Ld",
                            resourceType: RecommendedActionChangedResourceResourceType.variant
                        )
                    ],
                    draftBuildId: "apbu_Draft9Qe4Ls",
                    flagKey: Nullable<String>.value("ei_reca_8kq2mztv4nlp"),
                    pagePaths: [
                        "/"
                    ],
                    seoChanges: [
                        RecommendedActionSeoChange(
                            after: RecommendedActionSeoPage(
                                description: .null,
                                heading: .null,
                                imagesMissingAlt: 1,
                                title: .null
                            ),
                            before: RecommendedActionSeoPage(
                                description: .null,
                                heading: .null,
                                imagesMissingAlt: 1,
                                title: .null
                            ),
                            path: "path"
                        )
                    ],
                    trafficPercent: Nullable<Int>.value(50)
                )
            )),
            reasoning: "Visitors who reach your pricing section buy at 4.1%, but 62% leave the home page before they scroll to it. Showing before and after detailing photos first helps drivers see the finish.",
            runByUserId: .null,
            runEndedAt: .null,
            runStartedAt: .null,
            status: RecommendedActionStatus.dismissed,
            targetStats: [
                RecommendedActionStat(
                    direction: RecommendedActionStatDirection.up,
                    estimate: Nullable<Double>.value(1240),
                    metric: "gross_revenue",
                    params: [
                        "from": JSONValue.string("2026-11-10"), 
                        "product": JSONValue.string("prod_Xr2mQ8nVt4Ld"), 
                        "to": JSONValue.string("2026-11-16")
                    ]
                )
            ],
            title: "Lead your home page with before and after detailing photos",
            type: RecommendedActionType.reviseLandingPage,
            updatedAt: "2026-11-17T15:40:27.006Z",
            workflow: Nullable<RecommendedActionWorkflow>.value(RecommendedActionWorkflow(
                apiVersion: "2026-11-14",
                steps: [
                    RecommendedActionWorkflowStep(
                        arguments: [
                            "id": JSONValue.string("plan_hMQ3vTn8YkZd2"), 
                            "visibility": JSONValue.string("hidden")
                        ],
                        error: .null,
                        operation: "updatePlan",
                        status: RecommendedActionWorkflowStepStatus.pending,
                        title: "Offer the Interior Deep Clean package on the website"
                    ),
                    RecommendedActionWorkflowStep(
                        arguments: [
                            "id": JSONValue.string("plan_Pro9kL2mNq4Xs"), 
                            "visibility": JSONValue.string("hidden")
                        ],
                        error: .null,
                        operation: "updatePlan",
                        status: RecommendedActionWorkflowStepStatus.pending,
                        title: "Offer the Ceramic Coating Package on the website"
                    ),
                    RecommendedActionWorkflowStep(
                        arguments: [
                            "id": JSONValue.string("apbu_Draft9Qe4Ls")
                        ],
                        error: .null,
                        operation: "promoteAppBuild",
                        status: RecommendedActionWorkflowStepStatus.pending,
                        title: "Lead your home page with before and after detailing photos"
                    ),
                    RecommendedActionWorkflowStep(
                        arguments: [
                            "account_id": JSONValue.string("biz_3xV9cT7rQwLm"), 
                            "bucket_by": JSONValue.string("anonymous"), 
                            "flag_key": JSONValue.string("ei_reca_8kq2mztv4nlp"), 
                            "hypothesis": JSONValue.string("If we make this change to the website for visitors, then more of them will buy, because 62% leave the home page before they scroll to the pricing section. Created by Economic Intelligence."), 
                            "kind": JSONValue.string("experiment"), 
                            "metadata": JSONValue.object(
                                [
                                    "page_paths": JSONValue.string("/")
                                ]
                            ), 
                            "name": JSONValue.string("Lead your home page with before and after detailing photos"), 
                            "related_resource": JSONValue.object(
                                [
                                    "id": JSONValue.string("app_Wq81LmZr0aXk"), 
                                    "object": JSONValue.string("app")
                                ]
                            ), 
                            "target_stats": JSONValue.array([
                                JSONValue.object(
                                    [
                                        "direction": JSONValue.string("up"), 
                                        "estimate": JSONValue.number(1240), 
                                        "metric": JSONValue.string("gross_revenue"), 
                                        "params": JSONValue.object(
                                            [
                                                "from": JSONValue.string("2026-11-10"), 
                                                "product": JSONValue.string("prod_Xr2mQ8nVt4Ld"), 
                                                "to": JSONValue.string("2026-11-16")
                                            ]
                                        )
                                    ]
                                )
                            ]), 
                            "variants": JSONValue.array([
                                JSONValue.object(
                                    [
                                        "name": JSONValue.string("ei_change"), 
                                        "weight": JSONValue.number(50)
                                    ]
                                )
                            ])
                        ],
                        error: .null,
                        operation: "createExperiment",
                        status: RecommendedActionWorkflowStepStatus.pending,
                        title: "Experiment · 50% · 7 days"
                    ),
                    RecommendedActionWorkflowStep(
                        arguments: [
                            "duration_days": JSONValue.number(7), 
                            "id": JSONValue.string("{{steps[3].id}}")
                        ],
                        error: .null,
                        operation: "activateExperiment",
                        status: RecommendedActionWorkflowStepStatus.pending,
                        title: "Start the test"
                    )
                ]
            ))
        )
        let response = try await client.recommendedActions.dismiss(
            id: "reca_xxxxxxxxxxxxx",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func dismiss2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "account_id": "account_id",
                  "created_at": "created_at",
                  "experiment_id": "experiment_id",
                  "id": "id",
                  "preview": {
                    "app_id": "app_id",
                    "arm": "arm",
                    "base_build_id": "base_build_id",
                    "changed_resources": [
                      {
                        "id": "id",
                        "resource_type": "variant"
                      },
                      {
                        "id": "id",
                        "resource_type": "variant"
                      }
                    ],
                    "draft_build_id": "draft_build_id",
                    "flag_key": "flag_key",
                    "page_paths": [
                      "page_paths",
                      "page_paths"
                    ],
                    "seo_changes": [
                      {
                        "after": {
                          "description": "description",
                          "heading": "heading",
                          "images_missing_alt": 1,
                          "title": "title"
                        },
                        "before": {
                          "description": "description",
                          "heading": "heading",
                          "images_missing_alt": 1,
                          "title": "title"
                        },
                        "path": "path"
                      },
                      {
                        "after": {
                          "description": "description",
                          "heading": "heading",
                          "images_missing_alt": 1,
                          "title": "title"
                        },
                        "before": {
                          "description": "description",
                          "heading": "heading",
                          "images_missing_alt": 1,
                          "title": "title"
                        },
                        "path": "path"
                      }
                    ],
                    "traffic_percent": 1
                  },
                  "reasoning": "reasoning",
                  "run_by_user_id": "run_by_user_id",
                  "run_ended_at": "run_ended_at",
                  "run_started_at": "run_started_at",
                  "status": "preparing",
                  "target_stats": [
                    {
                      "direction": "up",
                      "estimate": 1.1,
                      "metric": "metric",
                      "params": {
                        "params": {
                          "key": "value"
                        }
                      }
                    },
                    {
                      "direction": "up",
                      "estimate": 1.1,
                      "metric": "metric",
                      "params": {
                        "params": {
                          "key": "value"
                        }
                      }
                    }
                  ],
                  "title": "title",
                  "type": "create_message_automation",
                  "updated_at": "updated_at",
                  "workflow": {
                    "api_version": "api_version",
                    "steps": [
                      {
                        "arguments": {
                          "arguments": {
                            "key": "value"
                          }
                        },
                        "error": "error",
                        "operation": "operation",
                        "status": "pending",
                        "title": "title"
                      },
                      {
                        "arguments": {
                          "arguments": {
                            "key": "value"
                          }
                        },
                        "error": "error",
                        "operation": "operation",
                        "status": "pending",
                        "title": "title"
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
        let expectedResponse = RecommendedAction(
            accountId: "account_id",
            createdAt: "created_at",
            experimentId: Nullable<String>.value("experiment_id"),
            id: "id",
            preview: Nullable<RecommendedActionPreview>.value(RecommendedActionPreview.recommendedActionWebsitePreview(
                RecommendedActionWebsitePreview(
                    appId: "app_id",
                    arm: Nullable<String>.value("arm"),
                    baseBuildId: Nullable<String>.value("base_build_id"),
                    changedResources: [
                        RecommendedActionChangedResource(
                            id: "id",
                            resourceType: RecommendedActionChangedResourceResourceType.variant
                        ),
                        RecommendedActionChangedResource(
                            id: "id",
                            resourceType: RecommendedActionChangedResourceResourceType.variant
                        )
                    ],
                    draftBuildId: "draft_build_id",
                    flagKey: Nullable<String>.value("flag_key"),
                    pagePaths: [
                        "page_paths",
                        "page_paths"
                    ],
                    seoChanges: [
                        RecommendedActionSeoChange(
                            after: RecommendedActionSeoPage(
                                description: Nullable<String>.value("description"),
                                heading: Nullable<String>.value("heading"),
                                imagesMissingAlt: 1,
                                title: Nullable<String>.value("title")
                            ),
                            before: RecommendedActionSeoPage(
                                description: Nullable<String>.value("description"),
                                heading: Nullable<String>.value("heading"),
                                imagesMissingAlt: 1,
                                title: Nullable<String>.value("title")
                            ),
                            path: "path"
                        ),
                        RecommendedActionSeoChange(
                            after: RecommendedActionSeoPage(
                                description: Nullable<String>.value("description"),
                                heading: Nullable<String>.value("heading"),
                                imagesMissingAlt: 1,
                                title: Nullable<String>.value("title")
                            ),
                            before: RecommendedActionSeoPage(
                                description: Nullable<String>.value("description"),
                                heading: Nullable<String>.value("heading"),
                                imagesMissingAlt: 1,
                                title: Nullable<String>.value("title")
                            ),
                            path: "path"
                        )
                    ],
                    trafficPercent: Nullable<Int>.value(1)
                )
            )),
            reasoning: "reasoning",
            runByUserId: Nullable<String>.value("run_by_user_id"),
            runEndedAt: Nullable<String>.value("run_ended_at"),
            runStartedAt: Nullable<String>.value("run_started_at"),
            status: RecommendedActionStatus.preparing,
            targetStats: [
                RecommendedActionStat(
                    direction: RecommendedActionStatDirection.up,
                    estimate: Nullable<Double>.value(1.1),
                    metric: "metric",
                    params: [
                        "params": JSONValue.object(
                            [
                                "key": JSONValue.string("value")
                            ]
                        )
                    ]
                ),
                RecommendedActionStat(
                    direction: RecommendedActionStatDirection.up,
                    estimate: Nullable<Double>.value(1.1),
                    metric: "metric",
                    params: [
                        "params": JSONValue.object(
                            [
                                "key": JSONValue.string("value")
                            ]
                        )
                    ]
                )
            ],
            title: "title",
            type: RecommendedActionType.createMessageAutomation,
            updatedAt: "updated_at",
            workflow: Nullable<RecommendedActionWorkflow>.value(RecommendedActionWorkflow(
                apiVersion: "api_version",
                steps: [
                    RecommendedActionWorkflowStep(
                        arguments: [
                            "arguments": JSONValue.object(
                                [
                                    "key": JSONValue.string("value")
                                ]
                            )
                        ],
                        error: Nullable<String>.value("error"),
                        operation: "operation",
                        status: RecommendedActionWorkflowStepStatus.pending,
                        title: "title"
                    ),
                    RecommendedActionWorkflowStep(
                        arguments: [
                            "arguments": JSONValue.object(
                                [
                                    "key": JSONValue.string("value")
                                ]
                            )
                        ],
                        error: Nullable<String>.value("error"),
                        operation: "operation",
                        status: RecommendedActionWorkflowStepStatus.pending,
                        title: "title"
                    )
                ]
            ))
        )
        let response = try await client.recommendedActions.dismiss(
            id: "id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func execute1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "account_id": "biz_3xV9cT7rQwLm",
                  "created_at": "2026-11-17T05:12:44.318Z",
                  "experiment_id": null,
                  "id": "reca_8kQ2mZtV4nLp",
                  "preview": {
                    "app_id": "app_Wq81LmZr0aXk",
                    "arm": "ei_change",
                    "base_build_id": "apbu_Base7Kp2Vn",
                    "changed_resources": [
                      {
                        "id": "plan_Xr2mQ8nVt4Ld",
                        "resource_type": "variant"
                      }
                    ],
                    "draft_build_id": "apbu_Draft9Qe4Ls",
                    "flag_key": "ei_reca_8kq2mztv4nlp",
                    "page_paths": [
                      "/"
                    ],
                    "seo_changes": [
                      {
                        "after": {
                          "description": null,
                          "heading": null,
                          "images_missing_alt": 1,
                          "title": null
                        },
                        "before": {
                          "description": null,
                          "heading": null,
                          "images_missing_alt": 1,
                          "title": null
                        },
                        "path": "path"
                      }
                    ],
                    "traffic_percent": 50
                  },
                  "reasoning": "Visitors who reach your pricing section buy at 4.1%, but 62% leave the home page before they scroll to it. Showing before and after detailing photos first helps drivers see the finish.",
                  "run_by_user_id": "user_Hn4kP0sQ2wEr",
                  "run_ended_at": null,
                  "run_started_at": "2026-11-17T15:02:11.540Z",
                  "status": "running",
                  "target_stats": [
                    {
                      "direction": "up",
                      "estimate": 1240,
                      "metric": "gross_revenue",
                      "params": {
                        "from": "2026-11-10",
                        "product": "prod_Xr2mQ8nVt4Ld",
                        "to": "2026-11-16"
                      }
                    }
                  ],
                  "title": "Lead your home page with before and after detailing photos",
                  "type": "revise_landing_page",
                  "updated_at": "2026-11-17T15:02:11.540Z",
                  "workflow": {
                    "api_version": "2026-11-14",
                    "steps": [
                      {
                        "arguments": {
                          "id": "plan_hMQ3vTn8YkZd2",
                          "visibility": "hidden"
                        },
                        "error": null,
                        "operation": "updatePlan",
                        "status": "succeeded",
                        "title": "Offer the Interior Deep Clean package on the website"
                      },
                      {
                        "arguments": {
                          "id": "plan_Pro9kL2mNq4Xs",
                          "visibility": "hidden"
                        },
                        "error": null,
                        "operation": "updatePlan",
                        "status": "running",
                        "title": "Offer the Ceramic Coating Package on the website"
                      },
                      {
                        "arguments": {
                          "id": "apbu_Draft9Qe4Ls"
                        },
                        "error": null,
                        "operation": "promoteAppBuild",
                        "status": "pending",
                        "title": "Lead your home page with before and after detailing photos"
                      },
                      {
                        "arguments": {
                          "account_id": "biz_3xV9cT7rQwLm",
                          "bucket_by": "anonymous",
                          "flag_key": "ei_reca_8kq2mztv4nlp",
                          "hypothesis": "If we make this change to the website for visitors, then more of them will buy, because 62% leave the home page before they scroll to the pricing section. Created by Economic Intelligence.",
                          "kind": "experiment",
                          "metadata": {
                            "page_paths": "/"
                          },
                          "name": "Lead your home page with before and after detailing photos",
                          "related_resource": {
                            "id": "app_Wq81LmZr0aXk",
                            "object": "app"
                          },
                          "target_stats": [
                            {
                              "direction": "up",
                              "estimate": 1240,
                              "metric": "gross_revenue",
                              "params": {
                                "from": "2026-11-10",
                                "product": "prod_Xr2mQ8nVt4Ld",
                                "to": "2026-11-16"
                              }
                            }
                          ],
                          "variants": [
                            {
                              "name": "ei_change",
                              "weight": 50
                            }
                          ]
                        },
                        "error": null,
                        "operation": "createExperiment",
                        "status": "pending",
                        "title": "Experiment · 50% · 7 days"
                      },
                      {
                        "arguments": {
                          "duration_days": 7,
                          "id": "{{steps[3].id}}"
                        },
                        "error": null,
                        "operation": "activateExperiment",
                        "status": "pending",
                        "title": "Start the test"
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
        let expectedResponse = RecommendedAction(
            accountId: "biz_3xV9cT7rQwLm",
            createdAt: "2026-11-17T05:12:44.318Z",
            experimentId: .null,
            id: "reca_8kQ2mZtV4nLp",
            preview: Nullable<RecommendedActionPreview>.value(RecommendedActionPreview.recommendedActionWebsitePreview(
                RecommendedActionWebsitePreview(
                    appId: "app_Wq81LmZr0aXk",
                    arm: Nullable<String>.value("ei_change"),
                    baseBuildId: Nullable<String>.value("apbu_Base7Kp2Vn"),
                    changedResources: [
                        RecommendedActionChangedResource(
                            id: "plan_Xr2mQ8nVt4Ld",
                            resourceType: RecommendedActionChangedResourceResourceType.variant
                        )
                    ],
                    draftBuildId: "apbu_Draft9Qe4Ls",
                    flagKey: Nullable<String>.value("ei_reca_8kq2mztv4nlp"),
                    pagePaths: [
                        "/"
                    ],
                    seoChanges: [
                        RecommendedActionSeoChange(
                            after: RecommendedActionSeoPage(
                                description: .null,
                                heading: .null,
                                imagesMissingAlt: 1,
                                title: .null
                            ),
                            before: RecommendedActionSeoPage(
                                description: .null,
                                heading: .null,
                                imagesMissingAlt: 1,
                                title: .null
                            ),
                            path: "path"
                        )
                    ],
                    trafficPercent: Nullable<Int>.value(50)
                )
            )),
            reasoning: "Visitors who reach your pricing section buy at 4.1%, but 62% leave the home page before they scroll to it. Showing before and after detailing photos first helps drivers see the finish.",
            runByUserId: Nullable<String>.value("user_Hn4kP0sQ2wEr"),
            runEndedAt: .null,
            runStartedAt: Nullable<String>.value("2026-11-17T15:02:11.540Z"),
            status: RecommendedActionStatus.running,
            targetStats: [
                RecommendedActionStat(
                    direction: RecommendedActionStatDirection.up,
                    estimate: Nullable<Double>.value(1240),
                    metric: "gross_revenue",
                    params: [
                        "from": JSONValue.string("2026-11-10"), 
                        "product": JSONValue.string("prod_Xr2mQ8nVt4Ld"), 
                        "to": JSONValue.string("2026-11-16")
                    ]
                )
            ],
            title: "Lead your home page with before and after detailing photos",
            type: RecommendedActionType.reviseLandingPage,
            updatedAt: "2026-11-17T15:02:11.540Z",
            workflow: Nullable<RecommendedActionWorkflow>.value(RecommendedActionWorkflow(
                apiVersion: "2026-11-14",
                steps: [
                    RecommendedActionWorkflowStep(
                        arguments: [
                            "id": JSONValue.string("plan_hMQ3vTn8YkZd2"), 
                            "visibility": JSONValue.string("hidden")
                        ],
                        error: .null,
                        operation: "updatePlan",
                        status: RecommendedActionWorkflowStepStatus.succeeded,
                        title: "Offer the Interior Deep Clean package on the website"
                    ),
                    RecommendedActionWorkflowStep(
                        arguments: [
                            "id": JSONValue.string("plan_Pro9kL2mNq4Xs"), 
                            "visibility": JSONValue.string("hidden")
                        ],
                        error: .null,
                        operation: "updatePlan",
                        status: RecommendedActionWorkflowStepStatus.running,
                        title: "Offer the Ceramic Coating Package on the website"
                    ),
                    RecommendedActionWorkflowStep(
                        arguments: [
                            "id": JSONValue.string("apbu_Draft9Qe4Ls")
                        ],
                        error: .null,
                        operation: "promoteAppBuild",
                        status: RecommendedActionWorkflowStepStatus.pending,
                        title: "Lead your home page with before and after detailing photos"
                    ),
                    RecommendedActionWorkflowStep(
                        arguments: [
                            "account_id": JSONValue.string("biz_3xV9cT7rQwLm"), 
                            "bucket_by": JSONValue.string("anonymous"), 
                            "flag_key": JSONValue.string("ei_reca_8kq2mztv4nlp"), 
                            "hypothesis": JSONValue.string("If we make this change to the website for visitors, then more of them will buy, because 62% leave the home page before they scroll to the pricing section. Created by Economic Intelligence."), 
                            "kind": JSONValue.string("experiment"), 
                            "metadata": JSONValue.object(
                                [
                                    "page_paths": JSONValue.string("/")
                                ]
                            ), 
                            "name": JSONValue.string("Lead your home page with before and after detailing photos"), 
                            "related_resource": JSONValue.object(
                                [
                                    "id": JSONValue.string("app_Wq81LmZr0aXk"), 
                                    "object": JSONValue.string("app")
                                ]
                            ), 
                            "target_stats": JSONValue.array([
                                JSONValue.object(
                                    [
                                        "direction": JSONValue.string("up"), 
                                        "estimate": JSONValue.number(1240), 
                                        "metric": JSONValue.string("gross_revenue"), 
                                        "params": JSONValue.object(
                                            [
                                                "from": JSONValue.string("2026-11-10"), 
                                                "product": JSONValue.string("prod_Xr2mQ8nVt4Ld"), 
                                                "to": JSONValue.string("2026-11-16")
                                            ]
                                        )
                                    ]
                                )
                            ]), 
                            "variants": JSONValue.array([
                                JSONValue.object(
                                    [
                                        "name": JSONValue.string("ei_change"), 
                                        "weight": JSONValue.number(50)
                                    ]
                                )
                            ])
                        ],
                        error: .null,
                        operation: "createExperiment",
                        status: RecommendedActionWorkflowStepStatus.pending,
                        title: "Experiment · 50% · 7 days"
                    ),
                    RecommendedActionWorkflowStep(
                        arguments: [
                            "duration_days": JSONValue.number(7), 
                            "id": JSONValue.string("{{steps[3].id}}")
                        ],
                        error: .null,
                        operation: "activateExperiment",
                        status: RecommendedActionWorkflowStepStatus.pending,
                        title: "Start the test"
                    )
                ]
            ))
        )
        let response = try await client.recommendedActions.execute(
            id: "reca_xxxxxxxxxxxxx",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func execute2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "account_id": "account_id",
                  "created_at": "created_at",
                  "experiment_id": "experiment_id",
                  "id": "id",
                  "preview": {
                    "app_id": "app_id",
                    "arm": "arm",
                    "base_build_id": "base_build_id",
                    "changed_resources": [
                      {
                        "id": "id",
                        "resource_type": "variant"
                      },
                      {
                        "id": "id",
                        "resource_type": "variant"
                      }
                    ],
                    "draft_build_id": "draft_build_id",
                    "flag_key": "flag_key",
                    "page_paths": [
                      "page_paths",
                      "page_paths"
                    ],
                    "seo_changes": [
                      {
                        "after": {
                          "description": "description",
                          "heading": "heading",
                          "images_missing_alt": 1,
                          "title": "title"
                        },
                        "before": {
                          "description": "description",
                          "heading": "heading",
                          "images_missing_alt": 1,
                          "title": "title"
                        },
                        "path": "path"
                      },
                      {
                        "after": {
                          "description": "description",
                          "heading": "heading",
                          "images_missing_alt": 1,
                          "title": "title"
                        },
                        "before": {
                          "description": "description",
                          "heading": "heading",
                          "images_missing_alt": 1,
                          "title": "title"
                        },
                        "path": "path"
                      }
                    ],
                    "traffic_percent": 1
                  },
                  "reasoning": "reasoning",
                  "run_by_user_id": "run_by_user_id",
                  "run_ended_at": "run_ended_at",
                  "run_started_at": "run_started_at",
                  "status": "preparing",
                  "target_stats": [
                    {
                      "direction": "up",
                      "estimate": 1.1,
                      "metric": "metric",
                      "params": {
                        "params": {
                          "key": "value"
                        }
                      }
                    },
                    {
                      "direction": "up",
                      "estimate": 1.1,
                      "metric": "metric",
                      "params": {
                        "params": {
                          "key": "value"
                        }
                      }
                    }
                  ],
                  "title": "title",
                  "type": "create_message_automation",
                  "updated_at": "updated_at",
                  "workflow": {
                    "api_version": "api_version",
                    "steps": [
                      {
                        "arguments": {
                          "arguments": {
                            "key": "value"
                          }
                        },
                        "error": "error",
                        "operation": "operation",
                        "status": "pending",
                        "title": "title"
                      },
                      {
                        "arguments": {
                          "arguments": {
                            "key": "value"
                          }
                        },
                        "error": "error",
                        "operation": "operation",
                        "status": "pending",
                        "title": "title"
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
        let expectedResponse = RecommendedAction(
            accountId: "account_id",
            createdAt: "created_at",
            experimentId: Nullable<String>.value("experiment_id"),
            id: "id",
            preview: Nullable<RecommendedActionPreview>.value(RecommendedActionPreview.recommendedActionWebsitePreview(
                RecommendedActionWebsitePreview(
                    appId: "app_id",
                    arm: Nullable<String>.value("arm"),
                    baseBuildId: Nullable<String>.value("base_build_id"),
                    changedResources: [
                        RecommendedActionChangedResource(
                            id: "id",
                            resourceType: RecommendedActionChangedResourceResourceType.variant
                        ),
                        RecommendedActionChangedResource(
                            id: "id",
                            resourceType: RecommendedActionChangedResourceResourceType.variant
                        )
                    ],
                    draftBuildId: "draft_build_id",
                    flagKey: Nullable<String>.value("flag_key"),
                    pagePaths: [
                        "page_paths",
                        "page_paths"
                    ],
                    seoChanges: [
                        RecommendedActionSeoChange(
                            after: RecommendedActionSeoPage(
                                description: Nullable<String>.value("description"),
                                heading: Nullable<String>.value("heading"),
                                imagesMissingAlt: 1,
                                title: Nullable<String>.value("title")
                            ),
                            before: RecommendedActionSeoPage(
                                description: Nullable<String>.value("description"),
                                heading: Nullable<String>.value("heading"),
                                imagesMissingAlt: 1,
                                title: Nullable<String>.value("title")
                            ),
                            path: "path"
                        ),
                        RecommendedActionSeoChange(
                            after: RecommendedActionSeoPage(
                                description: Nullable<String>.value("description"),
                                heading: Nullable<String>.value("heading"),
                                imagesMissingAlt: 1,
                                title: Nullable<String>.value("title")
                            ),
                            before: RecommendedActionSeoPage(
                                description: Nullable<String>.value("description"),
                                heading: Nullable<String>.value("heading"),
                                imagesMissingAlt: 1,
                                title: Nullable<String>.value("title")
                            ),
                            path: "path"
                        )
                    ],
                    trafficPercent: Nullable<Int>.value(1)
                )
            )),
            reasoning: "reasoning",
            runByUserId: Nullable<String>.value("run_by_user_id"),
            runEndedAt: Nullable<String>.value("run_ended_at"),
            runStartedAt: Nullable<String>.value("run_started_at"),
            status: RecommendedActionStatus.preparing,
            targetStats: [
                RecommendedActionStat(
                    direction: RecommendedActionStatDirection.up,
                    estimate: Nullable<Double>.value(1.1),
                    metric: "metric",
                    params: [
                        "params": JSONValue.object(
                            [
                                "key": JSONValue.string("value")
                            ]
                        )
                    ]
                ),
                RecommendedActionStat(
                    direction: RecommendedActionStatDirection.up,
                    estimate: Nullable<Double>.value(1.1),
                    metric: "metric",
                    params: [
                        "params": JSONValue.object(
                            [
                                "key": JSONValue.string("value")
                            ]
                        )
                    ]
                )
            ],
            title: "title",
            type: RecommendedActionType.createMessageAutomation,
            updatedAt: "updated_at",
            workflow: Nullable<RecommendedActionWorkflow>.value(RecommendedActionWorkflow(
                apiVersion: "api_version",
                steps: [
                    RecommendedActionWorkflowStep(
                        arguments: [
                            "arguments": JSONValue.object(
                                [
                                    "key": JSONValue.string("value")
                                ]
                            )
                        ],
                        error: Nullable<String>.value("error"),
                        operation: "operation",
                        status: RecommendedActionWorkflowStepStatus.pending,
                        title: "title"
                    ),
                    RecommendedActionWorkflowStep(
                        arguments: [
                            "arguments": JSONValue.object(
                                [
                                    "key": JSONValue.string("value")
                                ]
                            )
                        ],
                        error: Nullable<String>.value("error"),
                        operation: "operation",
                        status: RecommendedActionWorkflowStepStatus.pending,
                        title: "title"
                    )
                ]
            ))
        )
        let response = try await client.recommendedActions.execute(
            id: "id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }
}
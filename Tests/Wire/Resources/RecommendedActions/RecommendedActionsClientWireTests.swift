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
                        "app_id": "app_xxxxxxxxxxxxxx",
                        "base_build_id": "apbu_xxxxxxxxxxxxxx",
                        "changed_resources": [
                          {
                            "id": "plan_xxxxxxxxxxxxxx",
                            "resource_type": "variant"
                          }
                        ],
                        "draft_build_id": "apbu_xxxxxxxxxxxxxx",
                        "page_paths": [
                          "/"
                        ],
                        "traffic_percent": 50,
                        "type": "website_ab_test"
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
                      "type": "improve_landing_page",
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
                              "account_id": "biz_3xV9cT7rQwLm",
                              "bucket_by": "anonymous",
                              "control": {
                                "related_resource": {
                                  "id": "apbu_Base7Kp2Vn",
                                  "object": "app_build"
                                }
                              },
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
                                  "related_resource": {
                                    "id": "apbu_Draft9Qe4Ls",
                                    "object": "app_build"
                                  },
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
                              "id": "{{steps[2].id}}"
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
                    preview: Nullable<RecommendedActionPreview>.value(RecommendedActionPreview.websiteAbTest(
                        .init(
                            appId: "app_xxxxxxxxxxxxxx",
                            baseBuildId: "apbu_xxxxxxxxxxxxxx",
                            changedResources: [
                                RecommendedActionChangedResource(
                                    id: "plan_xxxxxxxxxxxxxx",
                                    resourceType: RecommendedActionChangedResourceResourceType.variant
                                )
                            ],
                            draftBuildId: "apbu_xxxxxxxxxxxxxx",
                            pagePaths: [
                                "/"
                            ],
                            trafficPercent: 50,
                            additionalProperties: [
                                "type": JSONValue.string("website_ab_test")
                            ]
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
                    type: RecommendedActionType.improveLandingPage,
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
                                    "account_id": JSONValue.string("biz_3xV9cT7rQwLm"), 
                                    "bucket_by": JSONValue.string("anonymous"), 
                                    "control": JSONValue.object(
                                        [
                                            "related_resource": JSONValue.object(
                                                [
                                                    "id": JSONValue.string("apbu_Base7Kp2Vn"), 
                                                    "object": JSONValue.string("app_build")
                                                ]
                                            )
                                        ]
                                    ), 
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
                                                "related_resource": JSONValue.object(
                                                    [
                                                        "id": JSONValue.string("apbu_Draft9Qe4Ls"), 
                                                        "object": JSONValue.string("app_build")
                                                    ]
                                                ), 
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
                                    "id": JSONValue.string("{{steps[2].id}}")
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
                        "type": "checkout_change",
                        "control": {
                          "branding": {
                            "background_color": "background_color",
                            "background_text_color": "background_text_color",
                            "border_style": "rounded",
                            "button_color": "button_color",
                            "button_radius": "button_radius",
                            "button_text_color": "button_text_color",
                            "container_radius": "container_radius",
                            "font_family": "system",
                            "font_url": "font_url",
                            "input_radius": "input_radius",
                            "resolved_font_family": "resolved_font_family"
                          },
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
                          }
                        },
                        "plan_id": "plan_id",
                        "treatment": {
                          "branding": {
                            "background_color": "background_color",
                            "background_text_color": "background_text_color",
                            "border_style": "rounded",
                            "button_color": "button_color",
                            "button_radius": "button_radius",
                            "button_text_color": "button_text_color",
                            "container_radius": "container_radius",
                            "font_family": "system",
                            "font_url": "font_url",
                            "input_radius": "input_radius",
                            "resolved_font_family": "resolved_font_family"
                          },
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
                          }
                        }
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
                      "type": "add_cancel_offer",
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
                        "type": "checkout_change",
                        "control": {
                          "branding": {
                            "background_color": "background_color",
                            "background_text_color": "background_text_color",
                            "border_style": "rounded",
                            "button_color": "button_color",
                            "button_radius": "button_radius",
                            "button_text_color": "button_text_color",
                            "container_radius": "container_radius",
                            "font_family": "system",
                            "font_url": "font_url",
                            "input_radius": "input_radius",
                            "resolved_font_family": "resolved_font_family"
                          },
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
                          }
                        },
                        "plan_id": "plan_id",
                        "treatment": {
                          "branding": {
                            "background_color": "background_color",
                            "background_text_color": "background_text_color",
                            "border_style": "rounded",
                            "button_color": "button_color",
                            "button_radius": "button_radius",
                            "button_text_color": "button_text_color",
                            "container_radius": "container_radius",
                            "font_family": "system",
                            "font_url": "font_url",
                            "input_radius": "input_radius",
                            "resolved_font_family": "resolved_font_family"
                          },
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
                          }
                        }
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
                      "type": "add_cancel_offer",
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
                    preview: Nullable<RecommendedActionPreview>.value(RecommendedActionPreview.checkoutChange(
                        .init(
                            control: RecommendedActionCheckoutPreviewSide(
                                branding: Nullable<CheckoutSessionBranding>.value(CheckoutSessionBranding(
                                    backgroundColor: Nullable<String>.value("background_color"),
                                    backgroundTextColor: Nullable<String>.value("background_text_color"),
                                    borderStyle: Nullable<CheckoutSessionBrandingBorderStyle>.value(CheckoutSessionBrandingBorderStyle.rounded),
                                    buttonColor: Nullable<String>.value("button_color"),
                                    buttonRadius: Nullable<String>.value("button_radius"),
                                    buttonTextColor: Nullable<String>.value("button_text_color"),
                                    containerRadius: Nullable<String>.value("container_radius"),
                                    fontFamily: Nullable<CheckoutSessionBrandingFontFamily>.value(CheckoutSessionBrandingFontFamily.system),
                                    fontUrl: Nullable<String>.value("font_url"),
                                    inputRadius: Nullable<String>.value("input_radius"),
                                    resolvedFontFamily: Nullable<String>.value("resolved_font_family")
                                )),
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
                                ))
                            ),
                            planId: "plan_id",
                            treatment: RecommendedActionCheckoutPreviewSide(
                                branding: Nullable<CheckoutSessionBranding>.value(CheckoutSessionBranding(
                                    backgroundColor: Nullable<String>.value("background_color"),
                                    backgroundTextColor: Nullable<String>.value("background_text_color"),
                                    borderStyle: Nullable<CheckoutSessionBrandingBorderStyle>.value(CheckoutSessionBrandingBorderStyle.rounded),
                                    buttonColor: Nullable<String>.value("button_color"),
                                    buttonRadius: Nullable<String>.value("button_radius"),
                                    buttonTextColor: Nullable<String>.value("button_text_color"),
                                    containerRadius: Nullable<String>.value("container_radius"),
                                    fontFamily: Nullable<CheckoutSessionBrandingFontFamily>.value(CheckoutSessionBrandingFontFamily.system),
                                    fontUrl: Nullable<String>.value("font_url"),
                                    inputRadius: Nullable<String>.value("input_radius"),
                                    resolvedFontFamily: Nullable<String>.value("resolved_font_family")
                                )),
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
                                ))
                            ),
                            additionalProperties: [
                                "type": JSONValue.string("checkout_change")
                            ]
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
                    type: RecommendedActionType.addCancelOffer,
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
                    preview: Nullable<RecommendedActionPreview>.value(RecommendedActionPreview.checkoutChange(
                        .init(
                            control: RecommendedActionCheckoutPreviewSide(
                                branding: Nullable<CheckoutSessionBranding>.value(CheckoutSessionBranding(
                                    backgroundColor: Nullable<String>.value("background_color"),
                                    backgroundTextColor: Nullable<String>.value("background_text_color"),
                                    borderStyle: Nullable<CheckoutSessionBrandingBorderStyle>.value(CheckoutSessionBrandingBorderStyle.rounded),
                                    buttonColor: Nullable<String>.value("button_color"),
                                    buttonRadius: Nullable<String>.value("button_radius"),
                                    buttonTextColor: Nullable<String>.value("button_text_color"),
                                    containerRadius: Nullable<String>.value("container_radius"),
                                    fontFamily: Nullable<CheckoutSessionBrandingFontFamily>.value(CheckoutSessionBrandingFontFamily.system),
                                    fontUrl: Nullable<String>.value("font_url"),
                                    inputRadius: Nullable<String>.value("input_radius"),
                                    resolvedFontFamily: Nullable<String>.value("resolved_font_family")
                                )),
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
                                ))
                            ),
                            planId: "plan_id",
                            treatment: RecommendedActionCheckoutPreviewSide(
                                branding: Nullable<CheckoutSessionBranding>.value(CheckoutSessionBranding(
                                    backgroundColor: Nullable<String>.value("background_color"),
                                    backgroundTextColor: Nullable<String>.value("background_text_color"),
                                    borderStyle: Nullable<CheckoutSessionBrandingBorderStyle>.value(CheckoutSessionBrandingBorderStyle.rounded),
                                    buttonColor: Nullable<String>.value("button_color"),
                                    buttonRadius: Nullable<String>.value("button_radius"),
                                    buttonTextColor: Nullable<String>.value("button_text_color"),
                                    containerRadius: Nullable<String>.value("container_radius"),
                                    fontFamily: Nullable<CheckoutSessionBrandingFontFamily>.value(CheckoutSessionBrandingFontFamily.system),
                                    fontUrl: Nullable<String>.value("font_url"),
                                    inputRadius: Nullable<String>.value("input_radius"),
                                    resolvedFontFamily: Nullable<String>.value("resolved_font_family")
                                )),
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
                                ))
                            ),
                            additionalProperties: [
                                "type": JSONValue.string("checkout_change")
                            ]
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
                    type: RecommendedActionType.addCancelOffer,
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
                    "app_id": "app_xxxxxxxxxxxxxx",
                    "base_build_id": "apbu_xxxxxxxxxxxxxx",
                    "changed_resources": [
                      {
                        "id": "plan_xxxxxxxxxxxxxx",
                        "resource_type": "variant"
                      }
                    ],
                    "draft_build_id": "apbu_xxxxxxxxxxxxxx",
                    "page_paths": [
                      "/"
                    ],
                    "traffic_percent": 50,
                    "type": "website_ab_test"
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
                  "type": "improve_landing_page",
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
                          "account_id": "biz_3xV9cT7rQwLm",
                          "bucket_by": "anonymous",
                          "control": {
                            "related_resource": {
                              "id": "apbu_Base7Kp2Vn",
                              "object": "app_build"
                            }
                          },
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
                              "related_resource": {
                                "id": "apbu_Draft9Qe4Ls",
                                "object": "app_build"
                              },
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
                          "id": "{{steps[2].id}}"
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
            preview: Nullable<RecommendedActionPreview>.value(RecommendedActionPreview.websiteAbTest(
                .init(
                    appId: "app_xxxxxxxxxxxxxx",
                    baseBuildId: "apbu_xxxxxxxxxxxxxx",
                    changedResources: [
                        RecommendedActionChangedResource(
                            id: "plan_xxxxxxxxxxxxxx",
                            resourceType: RecommendedActionChangedResourceResourceType.variant
                        )
                    ],
                    draftBuildId: "apbu_xxxxxxxxxxxxxx",
                    pagePaths: [
                        "/"
                    ],
                    trafficPercent: 50,
                    additionalProperties: [
                        "type": JSONValue.string("website_ab_test")
                    ]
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
            type: RecommendedActionType.improveLandingPage,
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
                            "account_id": JSONValue.string("biz_3xV9cT7rQwLm"), 
                            "bucket_by": JSONValue.string("anonymous"), 
                            "control": JSONValue.object(
                                [
                                    "related_resource": JSONValue.object(
                                        [
                                            "id": JSONValue.string("apbu_Base7Kp2Vn"), 
                                            "object": JSONValue.string("app_build")
                                        ]
                                    )
                                ]
                            ), 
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
                                        "related_resource": JSONValue.object(
                                            [
                                                "id": JSONValue.string("apbu_Draft9Qe4Ls"), 
                                                "object": JSONValue.string("app_build")
                                            ]
                                        ), 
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
                            "id": JSONValue.string("{{steps[2].id}}")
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
                    "type": "checkout_change",
                    "control": {
                      "branding": {
                        "background_color": "background_color",
                        "background_text_color": "background_text_color",
                        "border_style": "rounded",
                        "button_color": "button_color",
                        "button_radius": "button_radius",
                        "button_text_color": "button_text_color",
                        "container_radius": "container_radius",
                        "font_family": "system",
                        "font_url": "font_url",
                        "input_radius": "input_radius",
                        "resolved_font_family": "resolved_font_family"
                      },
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
                      }
                    },
                    "plan_id": "plan_id",
                    "treatment": {
                      "branding": {
                        "background_color": "background_color",
                        "background_text_color": "background_text_color",
                        "border_style": "rounded",
                        "button_color": "button_color",
                        "button_radius": "button_radius",
                        "button_text_color": "button_text_color",
                        "container_radius": "container_radius",
                        "font_family": "system",
                        "font_url": "font_url",
                        "input_radius": "input_radius",
                        "resolved_font_family": "resolved_font_family"
                      },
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
                      }
                    }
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
                  "type": "add_cancel_offer",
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
            preview: Nullable<RecommendedActionPreview>.value(RecommendedActionPreview.checkoutChange(
                .init(
                    control: RecommendedActionCheckoutPreviewSide(
                        branding: Nullable<CheckoutSessionBranding>.value(CheckoutSessionBranding(
                            backgroundColor: Nullable<String>.value("background_color"),
                            backgroundTextColor: Nullable<String>.value("background_text_color"),
                            borderStyle: Nullable<CheckoutSessionBrandingBorderStyle>.value(CheckoutSessionBrandingBorderStyle.rounded),
                            buttonColor: Nullable<String>.value("button_color"),
                            buttonRadius: Nullable<String>.value("button_radius"),
                            buttonTextColor: Nullable<String>.value("button_text_color"),
                            containerRadius: Nullable<String>.value("container_radius"),
                            fontFamily: Nullable<CheckoutSessionBrandingFontFamily>.value(CheckoutSessionBrandingFontFamily.system),
                            fontUrl: Nullable<String>.value("font_url"),
                            inputRadius: Nullable<String>.value("input_radius"),
                            resolvedFontFamily: Nullable<String>.value("resolved_font_family")
                        )),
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
                        ))
                    ),
                    planId: "plan_id",
                    treatment: RecommendedActionCheckoutPreviewSide(
                        branding: Nullable<CheckoutSessionBranding>.value(CheckoutSessionBranding(
                            backgroundColor: Nullable<String>.value("background_color"),
                            backgroundTextColor: Nullable<String>.value("background_text_color"),
                            borderStyle: Nullable<CheckoutSessionBrandingBorderStyle>.value(CheckoutSessionBrandingBorderStyle.rounded),
                            buttonColor: Nullable<String>.value("button_color"),
                            buttonRadius: Nullable<String>.value("button_radius"),
                            buttonTextColor: Nullable<String>.value("button_text_color"),
                            containerRadius: Nullable<String>.value("container_radius"),
                            fontFamily: Nullable<CheckoutSessionBrandingFontFamily>.value(CheckoutSessionBrandingFontFamily.system),
                            fontUrl: Nullable<String>.value("font_url"),
                            inputRadius: Nullable<String>.value("input_radius"),
                            resolvedFontFamily: Nullable<String>.value("resolved_font_family")
                        )),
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
                        ))
                    ),
                    additionalProperties: [
                        "type": JSONValue.string("checkout_change")
                    ]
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
            type: RecommendedActionType.addCancelOffer,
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
                    "control": {
                      "branding": {
                        "background_color": null,
                        "background_text_color": null,
                        "border_style": null,
                        "button_color": null,
                        "button_radius": null,
                        "button_text_color": null,
                        "container_radius": null,
                        "font_family": null,
                        "font_url": null,
                        "input_radius": null,
                        "resolved_font_family": null
                      },
                      "payment_method_configuration": {
                        "disabled": [
                          "card"
                        ],
                        "enabled": [
                          "card"
                        ],
                        "include_platform_defaults": true
                      }
                    },
                    "plan_id": "plan_id",
                    "treatment": {
                      "branding": {
                        "background_color": null,
                        "background_text_color": null,
                        "border_style": null,
                        "button_color": null,
                        "button_radius": null,
                        "button_text_color": null,
                        "container_radius": null,
                        "font_family": null,
                        "font_url": null,
                        "input_radius": null,
                        "resolved_font_family": null
                      },
                      "payment_method_configuration": {
                        "disabled": [
                          "card"
                        ],
                        "enabled": [
                          "card"
                        ],
                        "include_platform_defaults": true
                      }
                    },
                    "type": "checkout_change"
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
                  "type": "add_cancel_offer",
                  "updated_at": "2026-01-01T12:00:00.000Z",
                  "workflow": {
                    "api_version": "2026-01-01",
                    "steps": [
                      {
                        "arguments": {
                          "id": "plan_xxxxxxxxxxxxxx",
                          "visibility": "hidden"
                        },
                        "error": null,
                        "operation": "updatePlan",
                        "status": "pending",
                        "title": "Offer the Ceramic Coating Package on the website"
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
            preview: Nullable<RecommendedActionPreview>.value(RecommendedActionPreview.checkoutChange(
                .init(
                    control: RecommendedActionCheckoutPreviewSide(
                        branding: Nullable<CheckoutSessionBranding>.value(CheckoutSessionBranding(
                            backgroundColor: .null,
                            backgroundTextColor: .null,
                            borderStyle: .null,
                            buttonColor: .null,
                            buttonRadius: .null,
                            buttonTextColor: .null,
                            containerRadius: .null,
                            fontFamily: .null,
                            fontUrl: .null,
                            inputRadius: .null,
                            resolvedFontFamily: .null
                        )),
                        paymentMethodConfiguration: Nullable<CheckoutSessionPaymentMethodConfiguration>.value(CheckoutSessionPaymentMethodConfiguration(
                            disabled: [
                                "card"
                            ],
                            enabled: [
                                "card"
                            ],
                            includePlatformDefaults: true
                        ))
                    ),
                    planId: "plan_id",
                    treatment: RecommendedActionCheckoutPreviewSide(
                        branding: Nullable<CheckoutSessionBranding>.value(CheckoutSessionBranding(
                            backgroundColor: .null,
                            backgroundTextColor: .null,
                            borderStyle: .null,
                            buttonColor: .null,
                            buttonRadius: .null,
                            buttonTextColor: .null,
                            containerRadius: .null,
                            fontFamily: .null,
                            fontUrl: .null,
                            inputRadius: .null,
                            resolvedFontFamily: .null
                        )),
                        paymentMethodConfiguration: Nullable<CheckoutSessionPaymentMethodConfiguration>.value(CheckoutSessionPaymentMethodConfiguration(
                            disabled: [
                                "card"
                            ],
                            enabled: [
                                "card"
                            ],
                            includePlatformDefaults: true
                        ))
                    ),
                    additionalProperties: [
                        "type": JSONValue.string("checkout_change")
                    ]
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
            type: RecommendedActionType.addCancelOffer,
            updatedAt: "2026-01-01T12:00:00.000Z",
            workflow: Nullable<RecommendedActionWorkflow>.value(RecommendedActionWorkflow(
                apiVersion: "2026-01-01",
                steps: [
                    RecommendedActionWorkflowStep(
                        arguments: [
                            "id": JSONValue.string("plan_xxxxxxxxxxxxxx"), 
                            "visibility": JSONValue.string("hidden")
                        ],
                        error: .null,
                        operation: "updatePlan",
                        status: RecommendedActionWorkflowStepStatus.pending,
                        title: "Offer the Ceramic Coating Package on the website"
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
                    "type": "checkout_change",
                    "control": {
                      "branding": {
                        "background_color": "background_color",
                        "background_text_color": "background_text_color",
                        "border_style": "rounded",
                        "button_color": "button_color",
                        "button_radius": "button_radius",
                        "button_text_color": "button_text_color",
                        "container_radius": "container_radius",
                        "font_family": "system",
                        "font_url": "font_url",
                        "input_radius": "input_radius",
                        "resolved_font_family": "resolved_font_family"
                      },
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
                      }
                    },
                    "plan_id": "plan_id",
                    "treatment": {
                      "branding": {
                        "background_color": "background_color",
                        "background_text_color": "background_text_color",
                        "border_style": "rounded",
                        "button_color": "button_color",
                        "button_radius": "button_radius",
                        "button_text_color": "button_text_color",
                        "container_radius": "container_radius",
                        "font_family": "system",
                        "font_url": "font_url",
                        "input_radius": "input_radius",
                        "resolved_font_family": "resolved_font_family"
                      },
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
                      }
                    }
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
                  "type": "add_cancel_offer",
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
            preview: Nullable<RecommendedActionPreview>.value(RecommendedActionPreview.checkoutChange(
                .init(
                    control: RecommendedActionCheckoutPreviewSide(
                        branding: Nullable<CheckoutSessionBranding>.value(CheckoutSessionBranding(
                            backgroundColor: Nullable<String>.value("background_color"),
                            backgroundTextColor: Nullable<String>.value("background_text_color"),
                            borderStyle: Nullable<CheckoutSessionBrandingBorderStyle>.value(CheckoutSessionBrandingBorderStyle.rounded),
                            buttonColor: Nullable<String>.value("button_color"),
                            buttonRadius: Nullable<String>.value("button_radius"),
                            buttonTextColor: Nullable<String>.value("button_text_color"),
                            containerRadius: Nullable<String>.value("container_radius"),
                            fontFamily: Nullable<CheckoutSessionBrandingFontFamily>.value(CheckoutSessionBrandingFontFamily.system),
                            fontUrl: Nullable<String>.value("font_url"),
                            inputRadius: Nullable<String>.value("input_radius"),
                            resolvedFontFamily: Nullable<String>.value("resolved_font_family")
                        )),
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
                        ))
                    ),
                    planId: "plan_id",
                    treatment: RecommendedActionCheckoutPreviewSide(
                        branding: Nullable<CheckoutSessionBranding>.value(CheckoutSessionBranding(
                            backgroundColor: Nullable<String>.value("background_color"),
                            backgroundTextColor: Nullable<String>.value("background_text_color"),
                            borderStyle: Nullable<CheckoutSessionBrandingBorderStyle>.value(CheckoutSessionBrandingBorderStyle.rounded),
                            buttonColor: Nullable<String>.value("button_color"),
                            buttonRadius: Nullable<String>.value("button_radius"),
                            buttonTextColor: Nullable<String>.value("button_text_color"),
                            containerRadius: Nullable<String>.value("container_radius"),
                            fontFamily: Nullable<CheckoutSessionBrandingFontFamily>.value(CheckoutSessionBrandingFontFamily.system),
                            fontUrl: Nullable<String>.value("font_url"),
                            inputRadius: Nullable<String>.value("input_radius"),
                            resolvedFontFamily: Nullable<String>.value("resolved_font_family")
                        )),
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
                        ))
                    ),
                    additionalProperties: [
                        "type": JSONValue.string("checkout_change")
                    ]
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
            type: RecommendedActionType.addCancelOffer,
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
                    "app_id": "app_xxxxxxxxxxxxxx",
                    "base_build_id": "apbu_xxxxxxxxxxxxxx",
                    "changed_resources": [
                      {
                        "id": "plan_xxxxxxxxxxxxxx",
                        "resource_type": "variant"
                      }
                    ],
                    "draft_build_id": "apbu_xxxxxxxxxxxxxx",
                    "page_paths": [
                      "/"
                    ],
                    "traffic_percent": 50,
                    "type": "website_ab_test"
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
                  "type": "improve_landing_page",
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
                          "account_id": "biz_3xV9cT7rQwLm",
                          "bucket_by": "anonymous",
                          "control": {
                            "related_resource": {
                              "id": "apbu_Base7Kp2Vn",
                              "object": "app_build"
                            }
                          },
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
                              "related_resource": {
                                "id": "apbu_Draft9Qe4Ls",
                                "object": "app_build"
                              },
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
                          "id": "{{steps[2].id}}"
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
            preview: Nullable<RecommendedActionPreview>.value(RecommendedActionPreview.websiteAbTest(
                .init(
                    appId: "app_xxxxxxxxxxxxxx",
                    baseBuildId: "apbu_xxxxxxxxxxxxxx",
                    changedResources: [
                        RecommendedActionChangedResource(
                            id: "plan_xxxxxxxxxxxxxx",
                            resourceType: RecommendedActionChangedResourceResourceType.variant
                        )
                    ],
                    draftBuildId: "apbu_xxxxxxxxxxxxxx",
                    pagePaths: [
                        "/"
                    ],
                    trafficPercent: 50,
                    additionalProperties: [
                        "type": JSONValue.string("website_ab_test")
                    ]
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
            type: RecommendedActionType.improveLandingPage,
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
                            "account_id": JSONValue.string("biz_3xV9cT7rQwLm"), 
                            "bucket_by": JSONValue.string("anonymous"), 
                            "control": JSONValue.object(
                                [
                                    "related_resource": JSONValue.object(
                                        [
                                            "id": JSONValue.string("apbu_Base7Kp2Vn"), 
                                            "object": JSONValue.string("app_build")
                                        ]
                                    )
                                ]
                            ), 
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
                                        "related_resource": JSONValue.object(
                                            [
                                                "id": JSONValue.string("apbu_Draft9Qe4Ls"), 
                                                "object": JSONValue.string("app_build")
                                            ]
                                        ), 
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
                            "id": JSONValue.string("{{steps[2].id}}")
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
                    "type": "checkout_change",
                    "control": {
                      "branding": {
                        "background_color": "background_color",
                        "background_text_color": "background_text_color",
                        "border_style": "rounded",
                        "button_color": "button_color",
                        "button_radius": "button_radius",
                        "button_text_color": "button_text_color",
                        "container_radius": "container_radius",
                        "font_family": "system",
                        "font_url": "font_url",
                        "input_radius": "input_radius",
                        "resolved_font_family": "resolved_font_family"
                      },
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
                      }
                    },
                    "plan_id": "plan_id",
                    "treatment": {
                      "branding": {
                        "background_color": "background_color",
                        "background_text_color": "background_text_color",
                        "border_style": "rounded",
                        "button_color": "button_color",
                        "button_radius": "button_radius",
                        "button_text_color": "button_text_color",
                        "container_radius": "container_radius",
                        "font_family": "system",
                        "font_url": "font_url",
                        "input_radius": "input_radius",
                        "resolved_font_family": "resolved_font_family"
                      },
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
                      }
                    }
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
                  "type": "add_cancel_offer",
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
            preview: Nullable<RecommendedActionPreview>.value(RecommendedActionPreview.checkoutChange(
                .init(
                    control: RecommendedActionCheckoutPreviewSide(
                        branding: Nullable<CheckoutSessionBranding>.value(CheckoutSessionBranding(
                            backgroundColor: Nullable<String>.value("background_color"),
                            backgroundTextColor: Nullable<String>.value("background_text_color"),
                            borderStyle: Nullable<CheckoutSessionBrandingBorderStyle>.value(CheckoutSessionBrandingBorderStyle.rounded),
                            buttonColor: Nullable<String>.value("button_color"),
                            buttonRadius: Nullable<String>.value("button_radius"),
                            buttonTextColor: Nullable<String>.value("button_text_color"),
                            containerRadius: Nullable<String>.value("container_radius"),
                            fontFamily: Nullable<CheckoutSessionBrandingFontFamily>.value(CheckoutSessionBrandingFontFamily.system),
                            fontUrl: Nullable<String>.value("font_url"),
                            inputRadius: Nullable<String>.value("input_radius"),
                            resolvedFontFamily: Nullable<String>.value("resolved_font_family")
                        )),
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
                        ))
                    ),
                    planId: "plan_id",
                    treatment: RecommendedActionCheckoutPreviewSide(
                        branding: Nullable<CheckoutSessionBranding>.value(CheckoutSessionBranding(
                            backgroundColor: Nullable<String>.value("background_color"),
                            backgroundTextColor: Nullable<String>.value("background_text_color"),
                            borderStyle: Nullable<CheckoutSessionBrandingBorderStyle>.value(CheckoutSessionBrandingBorderStyle.rounded),
                            buttonColor: Nullable<String>.value("button_color"),
                            buttonRadius: Nullable<String>.value("button_radius"),
                            buttonTextColor: Nullable<String>.value("button_text_color"),
                            containerRadius: Nullable<String>.value("container_radius"),
                            fontFamily: Nullable<CheckoutSessionBrandingFontFamily>.value(CheckoutSessionBrandingFontFamily.system),
                            fontUrl: Nullable<String>.value("font_url"),
                            inputRadius: Nullable<String>.value("input_radius"),
                            resolvedFontFamily: Nullable<String>.value("resolved_font_family")
                        )),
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
                        ))
                    ),
                    additionalProperties: [
                        "type": JSONValue.string("checkout_change")
                    ]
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
            type: RecommendedActionType.addCancelOffer,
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
                    "app_id": "app_xxxxxxxxxxxxxx",
                    "base_build_id": "apbu_xxxxxxxxxxxxxx",
                    "changed_resources": [
                      {
                        "id": "plan_xxxxxxxxxxxxxx",
                        "resource_type": "variant"
                      }
                    ],
                    "draft_build_id": "apbu_xxxxxxxxxxxxxx",
                    "page_paths": [
                      "/"
                    ],
                    "traffic_percent": 50,
                    "type": "website_ab_test"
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
                  "type": "improve_landing_page",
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
                          "account_id": "biz_3xV9cT7rQwLm",
                          "bucket_by": "anonymous",
                          "control": {
                            "related_resource": {
                              "id": "apbu_Base7Kp2Vn",
                              "object": "app_build"
                            }
                          },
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
                              "related_resource": {
                                "id": "apbu_Draft9Qe4Ls",
                                "object": "app_build"
                              },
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
                          "id": "{{steps[2].id}}"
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
            preview: Nullable<RecommendedActionPreview>.value(RecommendedActionPreview.websiteAbTest(
                .init(
                    appId: "app_xxxxxxxxxxxxxx",
                    baseBuildId: "apbu_xxxxxxxxxxxxxx",
                    changedResources: [
                        RecommendedActionChangedResource(
                            id: "plan_xxxxxxxxxxxxxx",
                            resourceType: RecommendedActionChangedResourceResourceType.variant
                        )
                    ],
                    draftBuildId: "apbu_xxxxxxxxxxxxxx",
                    pagePaths: [
                        "/"
                    ],
                    trafficPercent: 50,
                    additionalProperties: [
                        "type": JSONValue.string("website_ab_test")
                    ]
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
            type: RecommendedActionType.improveLandingPage,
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
                            "account_id": JSONValue.string("biz_3xV9cT7rQwLm"), 
                            "bucket_by": JSONValue.string("anonymous"), 
                            "control": JSONValue.object(
                                [
                                    "related_resource": JSONValue.object(
                                        [
                                            "id": JSONValue.string("apbu_Base7Kp2Vn"), 
                                            "object": JSONValue.string("app_build")
                                        ]
                                    )
                                ]
                            ), 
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
                                        "related_resource": JSONValue.object(
                                            [
                                                "id": JSONValue.string("apbu_Draft9Qe4Ls"), 
                                                "object": JSONValue.string("app_build")
                                            ]
                                        ), 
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
                            "id": JSONValue.string("{{steps[2].id}}")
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
                    "type": "checkout_change",
                    "control": {
                      "branding": {
                        "background_color": "background_color",
                        "background_text_color": "background_text_color",
                        "border_style": "rounded",
                        "button_color": "button_color",
                        "button_radius": "button_radius",
                        "button_text_color": "button_text_color",
                        "container_radius": "container_radius",
                        "font_family": "system",
                        "font_url": "font_url",
                        "input_radius": "input_radius",
                        "resolved_font_family": "resolved_font_family"
                      },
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
                      }
                    },
                    "plan_id": "plan_id",
                    "treatment": {
                      "branding": {
                        "background_color": "background_color",
                        "background_text_color": "background_text_color",
                        "border_style": "rounded",
                        "button_color": "button_color",
                        "button_radius": "button_radius",
                        "button_text_color": "button_text_color",
                        "container_radius": "container_radius",
                        "font_family": "system",
                        "font_url": "font_url",
                        "input_radius": "input_radius",
                        "resolved_font_family": "resolved_font_family"
                      },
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
                      }
                    }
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
                  "type": "add_cancel_offer",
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
            preview: Nullable<RecommendedActionPreview>.value(RecommendedActionPreview.checkoutChange(
                .init(
                    control: RecommendedActionCheckoutPreviewSide(
                        branding: Nullable<CheckoutSessionBranding>.value(CheckoutSessionBranding(
                            backgroundColor: Nullable<String>.value("background_color"),
                            backgroundTextColor: Nullable<String>.value("background_text_color"),
                            borderStyle: Nullable<CheckoutSessionBrandingBorderStyle>.value(CheckoutSessionBrandingBorderStyle.rounded),
                            buttonColor: Nullable<String>.value("button_color"),
                            buttonRadius: Nullable<String>.value("button_radius"),
                            buttonTextColor: Nullable<String>.value("button_text_color"),
                            containerRadius: Nullable<String>.value("container_radius"),
                            fontFamily: Nullable<CheckoutSessionBrandingFontFamily>.value(CheckoutSessionBrandingFontFamily.system),
                            fontUrl: Nullable<String>.value("font_url"),
                            inputRadius: Nullable<String>.value("input_radius"),
                            resolvedFontFamily: Nullable<String>.value("resolved_font_family")
                        )),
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
                        ))
                    ),
                    planId: "plan_id",
                    treatment: RecommendedActionCheckoutPreviewSide(
                        branding: Nullable<CheckoutSessionBranding>.value(CheckoutSessionBranding(
                            backgroundColor: Nullable<String>.value("background_color"),
                            backgroundTextColor: Nullable<String>.value("background_text_color"),
                            borderStyle: Nullable<CheckoutSessionBrandingBorderStyle>.value(CheckoutSessionBrandingBorderStyle.rounded),
                            buttonColor: Nullable<String>.value("button_color"),
                            buttonRadius: Nullable<String>.value("button_radius"),
                            buttonTextColor: Nullable<String>.value("button_text_color"),
                            containerRadius: Nullable<String>.value("container_radius"),
                            fontFamily: Nullable<CheckoutSessionBrandingFontFamily>.value(CheckoutSessionBrandingFontFamily.system),
                            fontUrl: Nullable<String>.value("font_url"),
                            inputRadius: Nullable<String>.value("input_radius"),
                            resolvedFontFamily: Nullable<String>.value("resolved_font_family")
                        )),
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
                        ))
                    ),
                    additionalProperties: [
                        "type": JSONValue.string("checkout_change")
                    ]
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
            type: RecommendedActionType.addCancelOffer,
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
import Foundation
import Testing
import WhopSDK

@Suite("AdsClient Wire Tests") struct AdsClientWireTests {
    @Test func reportIssues1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "data": [
                    {
                      "created_at": "2026-01-01T12:00:00.000Z",
                      "id": "adiss_xxxxxxxxxxxxxx",
                      "message": "Some claims in this ad may be misleading.",
                      "policy": "misleading",
                      "reason": "content_rejected",
                      "resource_id": "ad_xxxxxxxxxxxxxx",
                      "resource_type": "ad",
                      "updated_at": "2026-01-01T12:00:00.000Z"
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
        let expectedResponse = ReportIssuesAdsResponse(
            data: [
                AdIssue(
                    createdAt: "2026-01-01T12:00:00.000Z",
                    id: "adiss_xxxxxxxxxxxxxx",
                    message: "Some claims in this ad may be misleading.",
                    policy: Nullable<AdIssuePolicy>.value(AdIssuePolicy.misleading),
                    reason: AdIssueReason.contentRejected,
                    resourceId: Nullable<String>.value("ad_xxxxxxxxxxxxxx"),
                    resourceType: AdIssueResourceType.ad,
                    updatedAt: "2026-01-01T12:00:00.000Z"
                )
            ]
        )
        let response = try await client.ads.reportIssues(
            request: .init(issues: [
                ReportIssuesAdsRequestIssuesItem(
                    reason: .contentRejected
                )
            ]),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func reportIssues2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "data": [
                    {
                      "created_at": "created_at",
                      "id": "id",
                      "message": "message",
                      "policy": "misleading",
                      "reason": "content_rejected",
                      "resource_id": "resource_id",
                      "resource_type": "ad",
                      "updated_at": "updated_at"
                    },
                    {
                      "created_at": "created_at",
                      "id": "id",
                      "message": "message",
                      "policy": "misleading",
                      "reason": "content_rejected",
                      "resource_id": "resource_id",
                      "resource_type": "ad",
                      "updated_at": "updated_at"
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
        let expectedResponse = ReportIssuesAdsResponse(
            data: [
                AdIssue(
                    createdAt: "created_at",
                    id: "id",
                    message: "message",
                    policy: Nullable<AdIssuePolicy>.value(AdIssuePolicy.misleading),
                    reason: AdIssueReason.contentRejected,
                    resourceId: Nullable<String>.value("resource_id"),
                    resourceType: AdIssueResourceType.ad,
                    updatedAt: "updated_at"
                ),
                AdIssue(
                    createdAt: "created_at",
                    id: "id",
                    message: "message",
                    policy: Nullable<AdIssuePolicy>.value(AdIssuePolicy.misleading),
                    reason: AdIssueReason.contentRejected,
                    resourceId: Nullable<String>.value("resource_id"),
                    resourceType: AdIssueResourceType.ad,
                    updatedAt: "updated_at"
                )
            ]
        )
        let response = try await client.ads.reportIssues(
            request: .init(issues: [
                ReportIssuesAdsRequestIssuesItem(
                    reason: .contentRejected
                ),
                ReportIssuesAdsRequestIssuesItem(
                    reason: .contentRejected
                )
            ]),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func reportStats1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "ad_campaign_id": "adcamp_xxxxxxxxxxxxxx",
                  "ad_group_id": "adgrp_xxxxxxxxxxxxxx",
                  "ad_id": "ad_xxxxxxxxxxxxxx",
                  "bid_cap": {
                    "amount": "-1234.56",
                    "currency": "usd",
                    "decimals": 2,
                    "display_decimals": 2
                  },
                  "breakdowns": [
                    {
                      "dimension": "age",
                      "impressions": 2400,
                      "spend": {
                        "amount": "-1234.56",
                        "currency": "usd",
                        "decimals": 2,
                        "display_decimals": 2
                      },
                      "value": "male"
                    }
                  ],
                  "clicks": 0,
                  "comments": 0,
                  "cost_cap": {
                    "amount": "-1234.56",
                    "currency": "usd",
                    "decimals": 2,
                    "display_decimals": 2
                  },
                  "hour_started_at": "2026-01-01T12:00:00.000Z",
                  "impressions": 6000,
                  "likes": 0,
                  "shares": 0,
                  "spend": {
                    "amount": "-1234.56",
                    "currency": "usd",
                    "decimals": 2,
                    "display_decimals": 2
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
        let expectedResponse = AdStat(
            adCampaignId: "adcamp_xxxxxxxxxxxxxx",
            adGroupId: "adgrp_xxxxxxxxxxxxxx",
            adId: "ad_xxxxxxxxxxxxxx",
            bidCap: Nullable<Money>.value(Money(
                amount: "-1234.56",
                currency: "usd",
                decimals: 2,
                displayDecimals: 2
            )),
            breakdowns: [
                AdStatBreakdown(
                    dimension: AdStatBreakdownDimension.age,
                    impressions: 2400,
                    spend: Money(
                        amount: "-1234.56",
                        currency: "usd",
                        decimals: 2,
                        displayDecimals: 2
                    ),
                    value: "male"
                )
            ],
            clicks: 0,
            comments: 0,
            costCap: Nullable<Money>.value(Money(
                amount: "-1234.56",
                currency: "usd",
                decimals: 2,
                displayDecimals: 2
            )),
            hourStartedAt: "2026-01-01T12:00:00.000Z",
            impressions: 6000,
            likes: 0,
            shares: 0,
            spend: Money(
                amount: "-1234.56",
                currency: "usd",
                decimals: 2,
                displayDecimals: 2
            )
        )
        let response = try await client.ads.reportStats(
            request: .init(
                adId: "ad_xxxxxxxxxxxxxx",
                hourStartedAt: try! Date("2026-01-01T12:00:00Z", strategy: .iso8601)
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func reportStats2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "ad_campaign_id": "ad_campaign_id",
                  "ad_group_id": "ad_group_id",
                  "ad_id": "ad_id",
                  "bid_cap": {
                    "amount": "amount",
                    "currency": "currency",
                    "decimals": 1,
                    "display_decimals": 1
                  },
                  "breakdowns": [
                    {
                      "dimension": "age",
                      "impressions": 1,
                      "spend": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "value": "value"
                    },
                    {
                      "dimension": "age",
                      "impressions": 1,
                      "spend": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "value": "value"
                    }
                  ],
                  "clicks": 1,
                  "comments": 1,
                  "cost_cap": {
                    "amount": "amount",
                    "currency": "currency",
                    "decimals": 1,
                    "display_decimals": 1
                  },
                  "hour_started_at": "hour_started_at",
                  "impressions": 1,
                  "likes": 1,
                  "shares": 1,
                  "spend": {
                    "amount": "amount",
                    "currency": "currency",
                    "decimals": 1,
                    "display_decimals": 1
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
        let expectedResponse = AdStat(
            adCampaignId: "ad_campaign_id",
            adGroupId: "ad_group_id",
            adId: "ad_id",
            bidCap: Nullable<Money>.value(Money(
                amount: "amount",
                currency: "currency",
                decimals: 1,
                displayDecimals: 1
            )),
            breakdowns: [
                AdStatBreakdown(
                    dimension: AdStatBreakdownDimension.age,
                    impressions: 1,
                    spend: Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    ),
                    value: "value"
                ),
                AdStatBreakdown(
                    dimension: AdStatBreakdownDimension.age,
                    impressions: 1,
                    spend: Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    ),
                    value: "value"
                )
            ],
            clicks: 1,
            comments: 1,
            costCap: Nullable<Money>.value(Money(
                amount: "amount",
                currency: "currency",
                decimals: 1,
                displayDecimals: 1
            )),
            hourStartedAt: "hour_started_at",
            impressions: 1,
            likes: 1,
            shares: 1,
            spend: Money(
                amount: "amount",
                currency: "currency",
                decimals: 1,
                displayDecimals: 1
            )
        )
        let response = try await client.ads.reportStats(
            request: .init(
                adId: "ad_id",
                hourStartedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func list1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "data": [
                    {
                      "ad_campaign": {
                        "id": "adcamp_xxxxxxxxxxxxxx"
                      },
                      "ad_group": {
                        "id": "adcamp_xxxxxxxxxxxxxx"
                      },
                      "added_to_cart_value": 1850,
                      "added_to_carts": 74,
                      "appeal_available_at": "2026-01-01T12:00:00.000Z",
                      "call_to_action": "learn_more",
                      "click_through_rate": 0.0209,
                      "clicks": 1337,
                      "comments": 0,
                      "completed_registration_value": 95,
                      "completed_registrations": 19,
                      "contact_value": 175,
                      "contacts": 27,
                      "content_review": {
                        "blocked_by_website": false,
                        "status": "reviewed",
                        "tags": [
                          {
                            "blocking": true,
                            "locations": [
                              "creative"
                            ],
                            "message": "message",
                            "title": "title"
                          }
                        ]
                      },
                      "cost_per_added_to_cart": 6.515675675675676,
                      "cost_per_click": 0.45,
                      "cost_per_completed_registration": 25.37684210526316,
                      "cost_per_contact": 17.85777777777778,
                      "cost_per_lead": 3.984793388429752,
                      "cost_per_mille": 9.42,
                      "cost_per_purchase": 12.68842105263158,
                      "cost_per_result": 12.68842105263158,
                      "cost_per_schedule": 10.48173913043478,
                      "cost_per_submitted_application": 40.18,
                      "cost_per_unique_click": 0.48,
                      "cost_per_viewed_content": 0.2253084112149533,
                      "created_at": "2026-01-01T12:00:00.000Z",
                      "creatives": [
                        {
                          "crop": {
                            "height": 1000,
                            "width": 1000,
                            "x": 40,
                            "y": 0
                          },
                          "format": null,
                          "id": "file_xxxxxxxxxxxxxx",
                          "language": null,
                          "media_type": "image",
                          "source_id": "file_xxxxxxxxxxxxxx",
                          "url": "https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"
                        }
                      ],
                      "custom_conversions": 63,
                      "custom_event_counts": {
                        "booked_detail": 63
                      },
                      "custom_event_values": {
                        "booked_detail": 4820
                      },
                      "decline_note": "This promotes last year's cohort.",
                      "decline_reason": "off_brand",
                      "delivery_status": "rejected",
                      "descriptions": [
                        {
                          "language": null,
                          "text": "Austin's mobile detailers"
                        }
                      ],
                      "frequency": 1.1,
                      "headlines": [
                        {
                          "language": null,
                          "text": "Austin's mobile detailers"
                        }
                      ],
                      "id": "ad_xxxxxxxxxxxxxx",
                      "impressions": 51204,
                      "issues": [
                        {
                          "category": "information",
                          "id": "adiss_xxxxxxxxxxxxxx",
                          "message": "Your ad didn't pass our content review. Update it to follow our ad guidelines and resubmit.",
                          "resource_id": "ad_xxxxxxxxxxxxxx",
                          "resource_type": "ad_campaign",
                          "title": "Content review"
                        }
                      ],
                      "lead_value": 1180,
                      "leads": 121,
                      "likes": 0,
                      "link_clicks": 1071,
                      "post_url": "post_url",
                      "primary_texts": [
                        {
                          "language": null,
                          "text": "Austin's mobile detailers"
                        }
                      ],
                      "purchase_value": 9462,
                      "purchases": 38,
                      "reach": 0,
                      "reference_files": [
                        {
                          "blurhash": "LA6bDXT$E3b:R6i+RibEIWbp%ej1",
                          "content_type": "image/png",
                          "created_at": "2026-01-01T12:00:00.000Z",
                          "duration_seconds": null,
                          "filename": "coating-manual.pdf",
                          "height": 100,
                          "id": "file_xxxxxxxxxxxxxx",
                          "multipart_chunk_size": 5242880,
                          "multipart_upload_id": "upload-id",
                          "multipart_upload_urls": [
                            {
                              "part_number": 1,
                              "url": "https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf"
                            }
                          ],
                          "object": "file",
                          "optimized_url": null,
                          "removed_by_moderation": false,
                          "size": 76,
                          "upload_headers": {
                            "key": "value"
                          },
                          "upload_status": "pending",
                          "upload_url": "https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf",
                          "url": "https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx",
                          "visibility": "public",
                          "waveform_url": null,
                          "width": 100
                        }
                      ],
                      "result_event": "purchase",
                      "result_event_name": "booked_detail",
                      "results": 38,
                      "return_on_ad_spend": 19.62419113987058,
                      "schedule_value": 640,
                      "schedules": 46,
                      "shares": 0,
                      "spend": 482.16,
                      "spend_currency": "usd",
                      "status": "active",
                      "submitted_application_value": 300,
                      "submitted_applications": 12,
                      "title": "Hero video (Copy 1)",
                      "unique_click_through_rate": 1.1,
                      "unique_clicks": 1012,
                      "updated_at": "2026-01-01T12:00:00.000Z",
                      "url": "https://shinetime.example/ceramic-coating",
                      "url_parameters": {
                        "key": "value"
                      },
                      "viewed_content_value": 0,
                      "viewed_contents": 2140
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
        let expectedResponse = ListAdsResponse(
            data: [
                Ad(
                    adCampaign: AdEntityReference(
                        id: "adcamp_xxxxxxxxxxxxxx"
                    ),
                    adGroup: AdEntityReference(
                        id: "adcamp_xxxxxxxxxxxxxx"
                    ),
                    addedToCartValue: 1850,
                    addedToCarts: 74,
                    appealAvailableAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
                    callToAction: Nullable<AdCallToAction>.value(AdCallToAction.learnMore),
                    clickThroughRate: 0.0209,
                    clicks: 1337,
                    comments: 0,
                    completedRegistrationValue: 95,
                    completedRegistrations: 19,
                    contactValue: 175,
                    contacts: 27,
                    contentReview: AdContentReview(
                        blockedByWebsite: false,
                        status: AdContentReviewStatus.reviewed,
                        tags: [
                            AdContentReviewTag(
                                blocking: true,
                                locations: [
                                    AdContentReviewTagLocationsItem.creative
                                ],
                                message: "message",
                                title: "title"
                            )
                        ]
                    ),
                    costPerAddedToCart: Nullable<Double>.value(6.515675675675676),
                    costPerClick: 0.45,
                    costPerCompletedRegistration: Nullable<Double>.value(25.37684210526316),
                    costPerContact: Nullable<Double>.value(17.85777777777778),
                    costPerLead: Nullable<Double>.value(3.984793388429752),
                    costPerMille: 9.42,
                    costPerPurchase: Nullable<Double>.value(12.68842105263158),
                    costPerResult: Nullable<Double>.value(12.68842105263158),
                    costPerSchedule: Nullable<Double>.value(10.48173913043478),
                    costPerSubmittedApplication: Nullable<Double>.value(40.18),
                    costPerUniqueClick: Nullable<Double>.value(0.48),
                    costPerViewedContent: Nullable<Double>.value(0.2253084112149533),
                    createdAt: "2026-01-01T12:00:00.000Z",
                    creatives: [
                        AdCreative(
                            crop: Nullable<AdCreativeCrop>.value(AdCreativeCrop(
                                height: 1000,
                                width: 1000,
                                x: 40,
                                y: 0
                            )),
                            format: .null,
                            id: "file_xxxxxxxxxxxxxx",
                            language: .null,
                            mediaType: Nullable<String>.value("image"),
                            sourceId: Nullable<String>.value("file_xxxxxxxxxxxxxx"),
                            url: Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx")
                        )
                    ],
                    customConversions: 63,
                    customEventCounts: [
                        "booked_detail": JSONValue.number(63)
                    ],
                    customEventValues: [
                        "booked_detail": JSONValue.number(4820)
                    ],
                    declineNote: Nullable<String>.value("This promotes last year's cohort."),
                    declineReason: Nullable<AdDeclineReason>.value(AdDeclineReason.offBrand),
                    deliveryStatus: AdDeliveryStatus.rejected,
                    descriptions: [
                        AdText(
                            language: .null,
                            text: "Austin's mobile detailers"
                        )
                    ],
                    frequency: Nullable<Double>.value(1.1),
                    headlines: [
                        AdText(
                            language: .null,
                            text: "Austin's mobile detailers"
                        )
                    ],
                    id: "ad_xxxxxxxxxxxxxx",
                    impressions: 51204,
                    issues: [
                        AdPlatformIssue(
                            category: AdPlatformIssueCategory.information,
                            id: "adiss_xxxxxxxxxxxxxx",
                            message: "Your ad didn't pass our content review. Update it to follow our ad guidelines and resubmit.",
                            resourceId: Nullable<String>.value("ad_xxxxxxxxxxxxxx"),
                            resourceType: AdPlatformIssueResourceType.adCampaign,
                            title: "Content review"
                        )
                    ],
                    leadValue: 1180,
                    leads: 121,
                    likes: 0,
                    linkClicks: 1071,
                    postUrl: Nullable<String>.value("post_url"),
                    primaryTexts: [
                        AdText(
                            language: .null,
                            text: "Austin's mobile detailers"
                        )
                    ],
                    purchaseValue: 9462,
                    purchases: 38,
                    reach: 0,
                    referenceFiles: [
                        File(
                            blurhash: Nullable<String>.value("LA6bDXT$E3b:R6i+RibEIWbp%ej1"),
                            contentType: Nullable<String>.value("image/png"),
                            createdAt: "2026-01-01T12:00:00.000Z",
                            durationSeconds: .null,
                            filename: Nullable<String>.value("coating-manual.pdf"),
                            height: Nullable<Int>.value(100),
                            id: "file_xxxxxxxxxxxxxx",
                            multipartChunkSize: Optional(Nullable<Int>.value(5242880)),
                            multipartUploadId: Optional(Nullable<String>.value("upload-id")),
                            multipartUploadUrls: Optional(Nullable<[FileMultipartUrl]>.value([
                                FileMultipartUrl(
                                    partNumber: 1,
                                    url: "https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf"
                                )
                            ])),
                            object: "file",
                            optimizedUrl: .null,
                            removedByModeration: false,
                            size: Nullable<Int>.value(76),
                            uploadHeaders: Optional([
                                "key": JSONValue.string("value")
                            ]),
                            uploadStatus: FileUploadStatus.pending,
                            uploadUrl: Optional(Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf")),
                            url: Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"),
                            visibility: FileVisibility.public,
                            waveformUrl: .null,
                            width: Nullable<Int>.value(100)
                        )
                    ],
                    resultEvent: Nullable<AdResultEvent>.value(AdResultEvent.purchase),
                    resultEventName: Nullable<String>.value("booked_detail"),
                    results: Nullable<Double>.value(38),
                    returnOnAdSpend: 19.62419113987058,
                    scheduleValue: 640,
                    schedules: 46,
                    shares: 0,
                    spend: 482.16,
                    spendCurrency: Nullable<String>.value("usd"),
                    status: AdStatus.active,
                    submittedApplicationValue: 300,
                    submittedApplications: 12,
                    title: Nullable<String>.value("Hero video (Copy 1)"),
                    uniqueClickThroughRate: Nullable<Double>.value(1.1),
                    uniqueClicks: 1012,
                    updatedAt: "2026-01-01T12:00:00.000Z",
                    url: Nullable<String>.value("https://shinetime.example/ceramic-coating"),
                    urlParameters: [
                        "key": JSONValue.string("value")
                    ],
                    viewedContentValue: 0,
                    viewedContents: 2140
                )
            ],
            pageInfo: ListAdsResponsePageInfo(
                endCursor: Nullable<String>.value("end_cursor"),
                hasNextPage: false,
                hasPreviousPage: false,
                startCursor: Nullable<String>.value("WyJjdXJzb3IiLDFd"),
                totalCount: Nullable<Int>.value(1),
                totalCountCapped: true
            )
        )
        let response = try await client.ads.list(
            adCampaignIds: [
                "adcamp_xxxxxxxxxxxxxx"
            ],
            adGroupIds: [
                "adgrp_xxxxxxxxxxxxxx"
            ],
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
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
                      "ad_campaign": {
                        "id": "id"
                      },
                      "ad_group": {
                        "id": "id"
                      },
                      "added_to_cart_value": 1.1,
                      "added_to_carts": 1.1,
                      "appeal_available_at": "appeal_available_at",
                      "call_to_action": "learn_more",
                      "click_through_rate": 1.1,
                      "clicks": 1.1,
                      "comments": 1.1,
                      "completed_registration_value": 1.1,
                      "completed_registrations": 1.1,
                      "contact_value": 1.1,
                      "contacts": 1.1,
                      "content_review": {
                        "blocked_by_website": true,
                        "status": "reviewed",
                        "tags": [
                          {
                            "blocking": true,
                            "locations": [
                              "creative",
                              "creative"
                            ],
                            "message": "message",
                            "title": "title"
                          },
                          {
                            "blocking": true,
                            "locations": [
                              "creative",
                              "creative"
                            ],
                            "message": "message",
                            "title": "title"
                          }
                        ]
                      },
                      "cost_per_added_to_cart": 1.1,
                      "cost_per_click": 1.1,
                      "cost_per_completed_registration": 1.1,
                      "cost_per_contact": 1.1,
                      "cost_per_lead": 1.1,
                      "cost_per_mille": 1.1,
                      "cost_per_purchase": 1.1,
                      "cost_per_result": 1.1,
                      "cost_per_schedule": 1.1,
                      "cost_per_submitted_application": 1.1,
                      "cost_per_unique_click": 1.1,
                      "cost_per_viewed_content": 1.1,
                      "created_at": "created_at",
                      "creatives": [
                        {
                          "crop": {
                            "height": 1.1,
                            "width": 1.1,
                            "x": 1.1,
                            "y": 1.1
                          },
                          "format": "square",
                          "id": "id",
                          "language": "language",
                          "media_type": "media_type",
                          "source_id": "source_id",
                          "url": "url"
                        },
                        {
                          "crop": {
                            "height": 1.1,
                            "width": 1.1,
                            "x": 1.1,
                            "y": 1.1
                          },
                          "format": "square",
                          "id": "id",
                          "language": "language",
                          "media_type": "media_type",
                          "source_id": "source_id",
                          "url": "url"
                        }
                      ],
                      "custom_conversions": 1.1,
                      "custom_event_counts": {
                        "custom_event_counts": {
                          "key": "value"
                        }
                      },
                      "custom_event_values": {
                        "custom_event_values": {
                          "key": "value"
                        }
                      },
                      "decline_note": "decline_note",
                      "decline_reason": "off_brand",
                      "delivery_status": "rejected",
                      "descriptions": [
                        {
                          "language": "language",
                          "text": "text"
                        },
                        {
                          "language": "language",
                          "text": "text"
                        }
                      ],
                      "frequency": 1.1,
                      "headlines": [
                        {
                          "language": "language",
                          "text": "text"
                        },
                        {
                          "language": "language",
                          "text": "text"
                        }
                      ],
                      "id": "id",
                      "impressions": 1.1,
                      "issues": [
                        {
                          "category": "information",
                          "id": "id",
                          "message": "message",
                          "resource_id": "resource_id",
                          "resource_type": "ad_campaign",
                          "title": "title"
                        },
                        {
                          "category": "information",
                          "id": "id",
                          "message": "message",
                          "resource_id": "resource_id",
                          "resource_type": "ad_campaign",
                          "title": "title"
                        }
                      ],
                      "lead_value": 1.1,
                      "leads": 1.1,
                      "likes": 1.1,
                      "link_clicks": 1.1,
                      "post_url": "post_url",
                      "primary_texts": [
                        {
                          "language": "language",
                          "text": "text"
                        },
                        {
                          "language": "language",
                          "text": "text"
                        }
                      ],
                      "purchase_value": 1.1,
                      "purchases": 1.1,
                      "reach": 1.1,
                      "reference_files": [
                        {
                          "blurhash": "blurhash",
                          "content_type": "content_type",
                          "created_at": "created_at",
                          "duration_seconds": 1.1,
                          "filename": "filename",
                          "height": 1,
                          "id": "id",
                          "multipart_chunk_size": 1,
                          "multipart_upload_id": "multipart_upload_id",
                          "multipart_upload_urls": [
                            {
                              "part_number": 1,
                              "url": "url"
                            },
                            {
                              "part_number": 1,
                              "url": "url"
                            }
                          ],
                          "object": "object",
                          "optimized_url": "optimized_url",
                          "removed_by_moderation": true,
                          "size": 1,
                          "upload_headers": {
                            "upload_headers": {
                              "key": "value"
                            }
                          },
                          "upload_status": "pending",
                          "upload_url": "upload_url",
                          "url": "url",
                          "visibility": "public",
                          "waveform_url": "waveform_url",
                          "width": 1
                        },
                        {
                          "blurhash": "blurhash",
                          "content_type": "content_type",
                          "created_at": "created_at",
                          "duration_seconds": 1.1,
                          "filename": "filename",
                          "height": 1,
                          "id": "id",
                          "multipart_chunk_size": 1,
                          "multipart_upload_id": "multipart_upload_id",
                          "multipart_upload_urls": [
                            {
                              "part_number": 1,
                              "url": "url"
                            },
                            {
                              "part_number": 1,
                              "url": "url"
                            }
                          ],
                          "object": "object",
                          "optimized_url": "optimized_url",
                          "removed_by_moderation": true,
                          "size": 1,
                          "upload_headers": {
                            "upload_headers": {
                              "key": "value"
                            }
                          },
                          "upload_status": "pending",
                          "upload_url": "upload_url",
                          "url": "url",
                          "visibility": "public",
                          "waveform_url": "waveform_url",
                          "width": 1
                        }
                      ],
                      "result_event": "purchase",
                      "result_event_name": "result_event_name",
                      "results": 1.1,
                      "return_on_ad_spend": 1.1,
                      "schedule_value": 1.1,
                      "schedules": 1.1,
                      "shares": 1.1,
                      "spend": 1.1,
                      "spend_currency": "spend_currency",
                      "status": "active",
                      "submitted_application_value": 1.1,
                      "submitted_applications": 1.1,
                      "title": "title",
                      "unique_click_through_rate": 1.1,
                      "unique_clicks": 1.1,
                      "updated_at": "updated_at",
                      "url": "url",
                      "url_parameters": {
                        "url_parameters": {
                          "key": "value"
                        }
                      },
                      "viewed_content_value": 1.1,
                      "viewed_contents": 1.1
                    },
                    {
                      "ad_campaign": {
                        "id": "id"
                      },
                      "ad_group": {
                        "id": "id"
                      },
                      "added_to_cart_value": 1.1,
                      "added_to_carts": 1.1,
                      "appeal_available_at": "appeal_available_at",
                      "call_to_action": "learn_more",
                      "click_through_rate": 1.1,
                      "clicks": 1.1,
                      "comments": 1.1,
                      "completed_registration_value": 1.1,
                      "completed_registrations": 1.1,
                      "contact_value": 1.1,
                      "contacts": 1.1,
                      "content_review": {
                        "blocked_by_website": true,
                        "status": "reviewed",
                        "tags": [
                          {
                            "blocking": true,
                            "locations": [
                              "creative",
                              "creative"
                            ],
                            "message": "message",
                            "title": "title"
                          },
                          {
                            "blocking": true,
                            "locations": [
                              "creative",
                              "creative"
                            ],
                            "message": "message",
                            "title": "title"
                          }
                        ]
                      },
                      "cost_per_added_to_cart": 1.1,
                      "cost_per_click": 1.1,
                      "cost_per_completed_registration": 1.1,
                      "cost_per_contact": 1.1,
                      "cost_per_lead": 1.1,
                      "cost_per_mille": 1.1,
                      "cost_per_purchase": 1.1,
                      "cost_per_result": 1.1,
                      "cost_per_schedule": 1.1,
                      "cost_per_submitted_application": 1.1,
                      "cost_per_unique_click": 1.1,
                      "cost_per_viewed_content": 1.1,
                      "created_at": "created_at",
                      "creatives": [
                        {
                          "crop": {
                            "height": 1.1,
                            "width": 1.1,
                            "x": 1.1,
                            "y": 1.1
                          },
                          "format": "square",
                          "id": "id",
                          "language": "language",
                          "media_type": "media_type",
                          "source_id": "source_id",
                          "url": "url"
                        },
                        {
                          "crop": {
                            "height": 1.1,
                            "width": 1.1,
                            "x": 1.1,
                            "y": 1.1
                          },
                          "format": "square",
                          "id": "id",
                          "language": "language",
                          "media_type": "media_type",
                          "source_id": "source_id",
                          "url": "url"
                        }
                      ],
                      "custom_conversions": 1.1,
                      "custom_event_counts": {
                        "custom_event_counts": {
                          "key": "value"
                        }
                      },
                      "custom_event_values": {
                        "custom_event_values": {
                          "key": "value"
                        }
                      },
                      "decline_note": "decline_note",
                      "decline_reason": "off_brand",
                      "delivery_status": "rejected",
                      "descriptions": [
                        {
                          "language": "language",
                          "text": "text"
                        },
                        {
                          "language": "language",
                          "text": "text"
                        }
                      ],
                      "frequency": 1.1,
                      "headlines": [
                        {
                          "language": "language",
                          "text": "text"
                        },
                        {
                          "language": "language",
                          "text": "text"
                        }
                      ],
                      "id": "id",
                      "impressions": 1.1,
                      "issues": [
                        {
                          "category": "information",
                          "id": "id",
                          "message": "message",
                          "resource_id": "resource_id",
                          "resource_type": "ad_campaign",
                          "title": "title"
                        },
                        {
                          "category": "information",
                          "id": "id",
                          "message": "message",
                          "resource_id": "resource_id",
                          "resource_type": "ad_campaign",
                          "title": "title"
                        }
                      ],
                      "lead_value": 1.1,
                      "leads": 1.1,
                      "likes": 1.1,
                      "link_clicks": 1.1,
                      "post_url": "post_url",
                      "primary_texts": [
                        {
                          "language": "language",
                          "text": "text"
                        },
                        {
                          "language": "language",
                          "text": "text"
                        }
                      ],
                      "purchase_value": 1.1,
                      "purchases": 1.1,
                      "reach": 1.1,
                      "reference_files": [
                        {
                          "blurhash": "blurhash",
                          "content_type": "content_type",
                          "created_at": "created_at",
                          "duration_seconds": 1.1,
                          "filename": "filename",
                          "height": 1,
                          "id": "id",
                          "multipart_chunk_size": 1,
                          "multipart_upload_id": "multipart_upload_id",
                          "multipart_upload_urls": [
                            {
                              "part_number": 1,
                              "url": "url"
                            },
                            {
                              "part_number": 1,
                              "url": "url"
                            }
                          ],
                          "object": "object",
                          "optimized_url": "optimized_url",
                          "removed_by_moderation": true,
                          "size": 1,
                          "upload_headers": {
                            "upload_headers": {
                              "key": "value"
                            }
                          },
                          "upload_status": "pending",
                          "upload_url": "upload_url",
                          "url": "url",
                          "visibility": "public",
                          "waveform_url": "waveform_url",
                          "width": 1
                        },
                        {
                          "blurhash": "blurhash",
                          "content_type": "content_type",
                          "created_at": "created_at",
                          "duration_seconds": 1.1,
                          "filename": "filename",
                          "height": 1,
                          "id": "id",
                          "multipart_chunk_size": 1,
                          "multipart_upload_id": "multipart_upload_id",
                          "multipart_upload_urls": [
                            {
                              "part_number": 1,
                              "url": "url"
                            },
                            {
                              "part_number": 1,
                              "url": "url"
                            }
                          ],
                          "object": "object",
                          "optimized_url": "optimized_url",
                          "removed_by_moderation": true,
                          "size": 1,
                          "upload_headers": {
                            "upload_headers": {
                              "key": "value"
                            }
                          },
                          "upload_status": "pending",
                          "upload_url": "upload_url",
                          "url": "url",
                          "visibility": "public",
                          "waveform_url": "waveform_url",
                          "width": 1
                        }
                      ],
                      "result_event": "purchase",
                      "result_event_name": "result_event_name",
                      "results": 1.1,
                      "return_on_ad_spend": 1.1,
                      "schedule_value": 1.1,
                      "schedules": 1.1,
                      "shares": 1.1,
                      "spend": 1.1,
                      "spend_currency": "spend_currency",
                      "status": "active",
                      "submitted_application_value": 1.1,
                      "submitted_applications": 1.1,
                      "title": "title",
                      "unique_click_through_rate": 1.1,
                      "unique_clicks": 1.1,
                      "updated_at": "updated_at",
                      "url": "url",
                      "url_parameters": {
                        "url_parameters": {
                          "key": "value"
                        }
                      },
                      "viewed_content_value": 1.1,
                      "viewed_contents": 1.1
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
        let expectedResponse = ListAdsResponse(
            data: [
                Ad(
                    adCampaign: AdEntityReference(
                        id: "id"
                    ),
                    adGroup: AdEntityReference(
                        id: "id"
                    ),
                    addedToCartValue: 1.1,
                    addedToCarts: 1.1,
                    appealAvailableAt: Nullable<String>.value("appeal_available_at"),
                    callToAction: Nullable<AdCallToAction>.value(AdCallToAction.learnMore),
                    clickThroughRate: 1.1,
                    clicks: 1.1,
                    comments: 1.1,
                    completedRegistrationValue: 1.1,
                    completedRegistrations: 1.1,
                    contactValue: 1.1,
                    contacts: 1.1,
                    contentReview: AdContentReview(
                        blockedByWebsite: true,
                        status: AdContentReviewStatus.reviewed,
                        tags: [
                            AdContentReviewTag(
                                blocking: true,
                                locations: [
                                    AdContentReviewTagLocationsItem.creative,
                                    AdContentReviewTagLocationsItem.creative
                                ],
                                message: "message",
                                title: "title"
                            ),
                            AdContentReviewTag(
                                blocking: true,
                                locations: [
                                    AdContentReviewTagLocationsItem.creative,
                                    AdContentReviewTagLocationsItem.creative
                                ],
                                message: "message",
                                title: "title"
                            )
                        ]
                    ),
                    costPerAddedToCart: Nullable<Double>.value(1.1),
                    costPerClick: 1.1,
                    costPerCompletedRegistration: Nullable<Double>.value(1.1),
                    costPerContact: Nullable<Double>.value(1.1),
                    costPerLead: Nullable<Double>.value(1.1),
                    costPerMille: 1.1,
                    costPerPurchase: Nullable<Double>.value(1.1),
                    costPerResult: Nullable<Double>.value(1.1),
                    costPerSchedule: Nullable<Double>.value(1.1),
                    costPerSubmittedApplication: Nullable<Double>.value(1.1),
                    costPerUniqueClick: Nullable<Double>.value(1.1),
                    costPerViewedContent: Nullable<Double>.value(1.1),
                    createdAt: "created_at",
                    creatives: [
                        AdCreative(
                            crop: Nullable<AdCreativeCrop>.value(AdCreativeCrop(
                                height: 1.1,
                                width: 1.1,
                                x: 1.1,
                                y: 1.1
                            )),
                            format: Nullable<AdCreativeFormat>.value(AdCreativeFormat.square),
                            id: "id",
                            language: Nullable<String>.value("language"),
                            mediaType: Nullable<String>.value("media_type"),
                            sourceId: Nullable<String>.value("source_id"),
                            url: Nullable<String>.value("url")
                        ),
                        AdCreative(
                            crop: Nullable<AdCreativeCrop>.value(AdCreativeCrop(
                                height: 1.1,
                                width: 1.1,
                                x: 1.1,
                                y: 1.1
                            )),
                            format: Nullable<AdCreativeFormat>.value(AdCreativeFormat.square),
                            id: "id",
                            language: Nullable<String>.value("language"),
                            mediaType: Nullable<String>.value("media_type"),
                            sourceId: Nullable<String>.value("source_id"),
                            url: Nullable<String>.value("url")
                        )
                    ],
                    customConversions: 1.1,
                    customEventCounts: [
                        "custom_event_counts": JSONValue.object(
                            [
                                "key": JSONValue.string("value")
                            ]
                        )
                    ],
                    customEventValues: [
                        "custom_event_values": JSONValue.object(
                            [
                                "key": JSONValue.string("value")
                            ]
                        )
                    ],
                    declineNote: Nullable<String>.value("decline_note"),
                    declineReason: Nullable<AdDeclineReason>.value(AdDeclineReason.offBrand),
                    deliveryStatus: AdDeliveryStatus.rejected,
                    descriptions: [
                        AdText(
                            language: Nullable<String>.value("language"),
                            text: "text"
                        ),
                        AdText(
                            language: Nullable<String>.value("language"),
                            text: "text"
                        )
                    ],
                    frequency: Nullable<Double>.value(1.1),
                    headlines: [
                        AdText(
                            language: Nullable<String>.value("language"),
                            text: "text"
                        ),
                        AdText(
                            language: Nullable<String>.value("language"),
                            text: "text"
                        )
                    ],
                    id: "id",
                    impressions: 1.1,
                    issues: [
                        AdPlatformIssue(
                            category: AdPlatformIssueCategory.information,
                            id: "id",
                            message: "message",
                            resourceId: Nullable<String>.value("resource_id"),
                            resourceType: AdPlatformIssueResourceType.adCampaign,
                            title: "title"
                        ),
                        AdPlatformIssue(
                            category: AdPlatformIssueCategory.information,
                            id: "id",
                            message: "message",
                            resourceId: Nullable<String>.value("resource_id"),
                            resourceType: AdPlatformIssueResourceType.adCampaign,
                            title: "title"
                        )
                    ],
                    leadValue: 1.1,
                    leads: 1.1,
                    likes: 1.1,
                    linkClicks: 1.1,
                    postUrl: Nullable<String>.value("post_url"),
                    primaryTexts: [
                        AdText(
                            language: Nullable<String>.value("language"),
                            text: "text"
                        ),
                        AdText(
                            language: Nullable<String>.value("language"),
                            text: "text"
                        )
                    ],
                    purchaseValue: 1.1,
                    purchases: 1.1,
                    reach: 1.1,
                    referenceFiles: [
                        File(
                            blurhash: Nullable<String>.value("blurhash"),
                            contentType: Nullable<String>.value("content_type"),
                            createdAt: "created_at",
                            durationSeconds: Nullable<Double>.value(1.1),
                            filename: Nullable<String>.value("filename"),
                            height: Nullable<Int>.value(1),
                            id: "id",
                            multipartChunkSize: Optional(Nullable<Int>.value(1)),
                            multipartUploadId: Optional(Nullable<String>.value("multipart_upload_id")),
                            multipartUploadUrls: Optional(Nullable<[FileMultipartUrl]>.value([
                                FileMultipartUrl(
                                    partNumber: 1,
                                    url: "url"
                                ),
                                FileMultipartUrl(
                                    partNumber: 1,
                                    url: "url"
                                )
                            ])),
                            object: "object",
                            optimizedUrl: Nullable<String>.value("optimized_url"),
                            removedByModeration: true,
                            size: Nullable<Int>.value(1),
                            uploadHeaders: Optional([
                                "upload_headers": JSONValue.object(
                                    [
                                        "key": JSONValue.string("value")
                                    ]
                                )
                            ]),
                            uploadStatus: FileUploadStatus.pending,
                            uploadUrl: Optional(Nullable<String>.value("upload_url")),
                            url: Nullable<String>.value("url"),
                            visibility: FileVisibility.public,
                            waveformUrl: Nullable<String>.value("waveform_url"),
                            width: Nullable<Int>.value(1)
                        ),
                        File(
                            blurhash: Nullable<String>.value("blurhash"),
                            contentType: Nullable<String>.value("content_type"),
                            createdAt: "created_at",
                            durationSeconds: Nullable<Double>.value(1.1),
                            filename: Nullable<String>.value("filename"),
                            height: Nullable<Int>.value(1),
                            id: "id",
                            multipartChunkSize: Optional(Nullable<Int>.value(1)),
                            multipartUploadId: Optional(Nullable<String>.value("multipart_upload_id")),
                            multipartUploadUrls: Optional(Nullable<[FileMultipartUrl]>.value([
                                FileMultipartUrl(
                                    partNumber: 1,
                                    url: "url"
                                ),
                                FileMultipartUrl(
                                    partNumber: 1,
                                    url: "url"
                                )
                            ])),
                            object: "object",
                            optimizedUrl: Nullable<String>.value("optimized_url"),
                            removedByModeration: true,
                            size: Nullable<Int>.value(1),
                            uploadHeaders: Optional([
                                "upload_headers": JSONValue.object(
                                    [
                                        "key": JSONValue.string("value")
                                    ]
                                )
                            ]),
                            uploadStatus: FileUploadStatus.pending,
                            uploadUrl: Optional(Nullable<String>.value("upload_url")),
                            url: Nullable<String>.value("url"),
                            visibility: FileVisibility.public,
                            waveformUrl: Nullable<String>.value("waveform_url"),
                            width: Nullable<Int>.value(1)
                        )
                    ],
                    resultEvent: Nullable<AdResultEvent>.value(AdResultEvent.purchase),
                    resultEventName: Nullable<String>.value("result_event_name"),
                    results: Nullable<Double>.value(1.1),
                    returnOnAdSpend: 1.1,
                    scheduleValue: 1.1,
                    schedules: 1.1,
                    shares: 1.1,
                    spend: 1.1,
                    spendCurrency: Nullable<String>.value("spend_currency"),
                    status: AdStatus.active,
                    submittedApplicationValue: 1.1,
                    submittedApplications: 1.1,
                    title: Nullable<String>.value("title"),
                    uniqueClickThroughRate: Nullable<Double>.value(1.1),
                    uniqueClicks: 1.1,
                    updatedAt: "updated_at",
                    url: Nullable<String>.value("url"),
                    urlParameters: [
                        "url_parameters": JSONValue.object(
                            [
                                "key": JSONValue.string("value")
                            ]
                        )
                    ],
                    viewedContentValue: 1.1,
                    viewedContents: 1.1
                ),
                Ad(
                    adCampaign: AdEntityReference(
                        id: "id"
                    ),
                    adGroup: AdEntityReference(
                        id: "id"
                    ),
                    addedToCartValue: 1.1,
                    addedToCarts: 1.1,
                    appealAvailableAt: Nullable<String>.value("appeal_available_at"),
                    callToAction: Nullable<AdCallToAction>.value(AdCallToAction.learnMore),
                    clickThroughRate: 1.1,
                    clicks: 1.1,
                    comments: 1.1,
                    completedRegistrationValue: 1.1,
                    completedRegistrations: 1.1,
                    contactValue: 1.1,
                    contacts: 1.1,
                    contentReview: AdContentReview(
                        blockedByWebsite: true,
                        status: AdContentReviewStatus.reviewed,
                        tags: [
                            AdContentReviewTag(
                                blocking: true,
                                locations: [
                                    AdContentReviewTagLocationsItem.creative,
                                    AdContentReviewTagLocationsItem.creative
                                ],
                                message: "message",
                                title: "title"
                            ),
                            AdContentReviewTag(
                                blocking: true,
                                locations: [
                                    AdContentReviewTagLocationsItem.creative,
                                    AdContentReviewTagLocationsItem.creative
                                ],
                                message: "message",
                                title: "title"
                            )
                        ]
                    ),
                    costPerAddedToCart: Nullable<Double>.value(1.1),
                    costPerClick: 1.1,
                    costPerCompletedRegistration: Nullable<Double>.value(1.1),
                    costPerContact: Nullable<Double>.value(1.1),
                    costPerLead: Nullable<Double>.value(1.1),
                    costPerMille: 1.1,
                    costPerPurchase: Nullable<Double>.value(1.1),
                    costPerResult: Nullable<Double>.value(1.1),
                    costPerSchedule: Nullable<Double>.value(1.1),
                    costPerSubmittedApplication: Nullable<Double>.value(1.1),
                    costPerUniqueClick: Nullable<Double>.value(1.1),
                    costPerViewedContent: Nullable<Double>.value(1.1),
                    createdAt: "created_at",
                    creatives: [
                        AdCreative(
                            crop: Nullable<AdCreativeCrop>.value(AdCreativeCrop(
                                height: 1.1,
                                width: 1.1,
                                x: 1.1,
                                y: 1.1
                            )),
                            format: Nullable<AdCreativeFormat>.value(AdCreativeFormat.square),
                            id: "id",
                            language: Nullable<String>.value("language"),
                            mediaType: Nullable<String>.value("media_type"),
                            sourceId: Nullable<String>.value("source_id"),
                            url: Nullable<String>.value("url")
                        ),
                        AdCreative(
                            crop: Nullable<AdCreativeCrop>.value(AdCreativeCrop(
                                height: 1.1,
                                width: 1.1,
                                x: 1.1,
                                y: 1.1
                            )),
                            format: Nullable<AdCreativeFormat>.value(AdCreativeFormat.square),
                            id: "id",
                            language: Nullable<String>.value("language"),
                            mediaType: Nullable<String>.value("media_type"),
                            sourceId: Nullable<String>.value("source_id"),
                            url: Nullable<String>.value("url")
                        )
                    ],
                    customConversions: 1.1,
                    customEventCounts: [
                        "custom_event_counts": JSONValue.object(
                            [
                                "key": JSONValue.string("value")
                            ]
                        )
                    ],
                    customEventValues: [
                        "custom_event_values": JSONValue.object(
                            [
                                "key": JSONValue.string("value")
                            ]
                        )
                    ],
                    declineNote: Nullable<String>.value("decline_note"),
                    declineReason: Nullable<AdDeclineReason>.value(AdDeclineReason.offBrand),
                    deliveryStatus: AdDeliveryStatus.rejected,
                    descriptions: [
                        AdText(
                            language: Nullable<String>.value("language"),
                            text: "text"
                        ),
                        AdText(
                            language: Nullable<String>.value("language"),
                            text: "text"
                        )
                    ],
                    frequency: Nullable<Double>.value(1.1),
                    headlines: [
                        AdText(
                            language: Nullable<String>.value("language"),
                            text: "text"
                        ),
                        AdText(
                            language: Nullable<String>.value("language"),
                            text: "text"
                        )
                    ],
                    id: "id",
                    impressions: 1.1,
                    issues: [
                        AdPlatformIssue(
                            category: AdPlatformIssueCategory.information,
                            id: "id",
                            message: "message",
                            resourceId: Nullable<String>.value("resource_id"),
                            resourceType: AdPlatformIssueResourceType.adCampaign,
                            title: "title"
                        ),
                        AdPlatformIssue(
                            category: AdPlatformIssueCategory.information,
                            id: "id",
                            message: "message",
                            resourceId: Nullable<String>.value("resource_id"),
                            resourceType: AdPlatformIssueResourceType.adCampaign,
                            title: "title"
                        )
                    ],
                    leadValue: 1.1,
                    leads: 1.1,
                    likes: 1.1,
                    linkClicks: 1.1,
                    postUrl: Nullable<String>.value("post_url"),
                    primaryTexts: [
                        AdText(
                            language: Nullable<String>.value("language"),
                            text: "text"
                        ),
                        AdText(
                            language: Nullable<String>.value("language"),
                            text: "text"
                        )
                    ],
                    purchaseValue: 1.1,
                    purchases: 1.1,
                    reach: 1.1,
                    referenceFiles: [
                        File(
                            blurhash: Nullable<String>.value("blurhash"),
                            contentType: Nullable<String>.value("content_type"),
                            createdAt: "created_at",
                            durationSeconds: Nullable<Double>.value(1.1),
                            filename: Nullable<String>.value("filename"),
                            height: Nullable<Int>.value(1),
                            id: "id",
                            multipartChunkSize: Optional(Nullable<Int>.value(1)),
                            multipartUploadId: Optional(Nullable<String>.value("multipart_upload_id")),
                            multipartUploadUrls: Optional(Nullable<[FileMultipartUrl]>.value([
                                FileMultipartUrl(
                                    partNumber: 1,
                                    url: "url"
                                ),
                                FileMultipartUrl(
                                    partNumber: 1,
                                    url: "url"
                                )
                            ])),
                            object: "object",
                            optimizedUrl: Nullable<String>.value("optimized_url"),
                            removedByModeration: true,
                            size: Nullable<Int>.value(1),
                            uploadHeaders: Optional([
                                "upload_headers": JSONValue.object(
                                    [
                                        "key": JSONValue.string("value")
                                    ]
                                )
                            ]),
                            uploadStatus: FileUploadStatus.pending,
                            uploadUrl: Optional(Nullable<String>.value("upload_url")),
                            url: Nullable<String>.value("url"),
                            visibility: FileVisibility.public,
                            waveformUrl: Nullable<String>.value("waveform_url"),
                            width: Nullable<Int>.value(1)
                        ),
                        File(
                            blurhash: Nullable<String>.value("blurhash"),
                            contentType: Nullable<String>.value("content_type"),
                            createdAt: "created_at",
                            durationSeconds: Nullable<Double>.value(1.1),
                            filename: Nullable<String>.value("filename"),
                            height: Nullable<Int>.value(1),
                            id: "id",
                            multipartChunkSize: Optional(Nullable<Int>.value(1)),
                            multipartUploadId: Optional(Nullable<String>.value("multipart_upload_id")),
                            multipartUploadUrls: Optional(Nullable<[FileMultipartUrl]>.value([
                                FileMultipartUrl(
                                    partNumber: 1,
                                    url: "url"
                                ),
                                FileMultipartUrl(
                                    partNumber: 1,
                                    url: "url"
                                )
                            ])),
                            object: "object",
                            optimizedUrl: Nullable<String>.value("optimized_url"),
                            removedByModeration: true,
                            size: Nullable<Int>.value(1),
                            uploadHeaders: Optional([
                                "upload_headers": JSONValue.object(
                                    [
                                        "key": JSONValue.string("value")
                                    ]
                                )
                            ]),
                            uploadStatus: FileUploadStatus.pending,
                            uploadUrl: Optional(Nullable<String>.value("upload_url")),
                            url: Nullable<String>.value("url"),
                            visibility: FileVisibility.public,
                            waveformUrl: Nullable<String>.value("waveform_url"),
                            width: Nullable<Int>.value(1)
                        )
                    ],
                    resultEvent: Nullable<AdResultEvent>.value(AdResultEvent.purchase),
                    resultEventName: Nullable<String>.value("result_event_name"),
                    results: Nullable<Double>.value(1.1),
                    returnOnAdSpend: 1.1,
                    scheduleValue: 1.1,
                    schedules: 1.1,
                    shares: 1.1,
                    spend: 1.1,
                    spendCurrency: Nullable<String>.value("spend_currency"),
                    status: AdStatus.active,
                    submittedApplicationValue: 1.1,
                    submittedApplications: 1.1,
                    title: Nullable<String>.value("title"),
                    uniqueClickThroughRate: Nullable<Double>.value(1.1),
                    uniqueClicks: 1.1,
                    updatedAt: "updated_at",
                    url: Nullable<String>.value("url"),
                    urlParameters: [
                        "url_parameters": JSONValue.object(
                            [
                                "key": JSONValue.string("value")
                            ]
                        )
                    ],
                    viewedContentValue: 1.1,
                    viewedContents: 1.1
                )
            ],
            pageInfo: ListAdsResponsePageInfo(
                endCursor: Nullable<String>.value("end_cursor"),
                hasNextPage: true,
                hasPreviousPage: true,
                startCursor: Nullable<String>.value("start_cursor"),
                totalCount: Nullable<Int>.value(1),
                totalCountCapped: true
            )
        )
        let response = try await client.ads.list(requestOptions: RequestOptions(additionalHeaders: stub.headers))
        try #require(response == expectedResponse)
    }

    @Test func create1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "ad_campaign": {
                    "id": "adcamp_xxxxxxxxxxxxxx"
                  },
                  "ad_group": {
                    "id": "adcamp_xxxxxxxxxxxxxx"
                  },
                  "added_to_cart_value": 1850,
                  "added_to_carts": 74,
                  "appeal_available_at": "2026-01-01T12:00:00.000Z",
                  "call_to_action": "learn_more",
                  "click_through_rate": 0.0209,
                  "clicks": 1337,
                  "comments": 0,
                  "completed_registration_value": 95,
                  "completed_registrations": 19,
                  "contact_value": 175,
                  "contacts": 27,
                  "content_review": {
                    "blocked_by_website": false,
                    "status": "reviewed",
                    "tags": [
                      {
                        "blocking": true,
                        "locations": [
                          "creative"
                        ],
                        "message": "message",
                        "title": "title"
                      }
                    ]
                  },
                  "cost_per_added_to_cart": 6.515675675675676,
                  "cost_per_click": 0.45,
                  "cost_per_completed_registration": 25.37684210526316,
                  "cost_per_contact": 17.85777777777778,
                  "cost_per_lead": 3.984793388429752,
                  "cost_per_mille": 9.42,
                  "cost_per_purchase": 12.68842105263158,
                  "cost_per_result": 12.68842105263158,
                  "cost_per_schedule": 10.48173913043478,
                  "cost_per_submitted_application": 40.18,
                  "cost_per_unique_click": 0.48,
                  "cost_per_viewed_content": 0.2253084112149533,
                  "created_at": "2026-01-01T12:00:00.000Z",
                  "creatives": [
                    {
                      "crop": {
                        "height": 1000,
                        "width": 1000,
                        "x": 40,
                        "y": 0
                      },
                      "format": "square",
                      "id": "file_xxxxxxxxxxxxxx",
                      "language": "language",
                      "media_type": "image",
                      "source_id": "file_xxxxxxxxxxxxxx",
                      "url": "https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"
                    }
                  ],
                  "custom_conversions": 63,
                  "custom_event_counts": {
                    "booked_detail": 63
                  },
                  "custom_event_values": {
                    "booked_detail": 4820
                  },
                  "decline_note": "This promotes last year's cohort.",
                  "decline_reason": "off_brand",
                  "delivery_status": "rejected",
                  "descriptions": [
                    {
                      "language": "language",
                      "text": "Austin's mobile detailers"
                    }
                  ],
                  "frequency": 1.1,
                  "headlines": [
                    {
                      "language": "language",
                      "text": "Austin's mobile detailers"
                    }
                  ],
                  "id": "ad_xxxxxxxxxxxxxx",
                  "impressions": 51204,
                  "issues": [
                    {
                      "category": "information",
                      "id": "adiss_xxxxxxxxxxxxxx",
                      "message": "Your ad didn't pass our content review. Update it to follow our ad guidelines and resubmit.",
                      "resource_id": "ad_xxxxxxxxxxxxxx",
                      "resource_type": "ad_campaign",
                      "title": "Content review"
                    }
                  ],
                  "lead_value": 1180,
                  "leads": 121,
                  "likes": 0,
                  "link_clicks": 1071,
                  "post_url": "post_url",
                  "primary_texts": [
                    {
                      "language": "language",
                      "text": "Austin's mobile detailers"
                    }
                  ],
                  "purchase_value": 9462,
                  "purchases": 38,
                  "reach": 0,
                  "reference_files": [
                    {
                      "blurhash": "LA6bDXT$E3b:R6i+RibEIWbp%ej1",
                      "content_type": "image/png",
                      "created_at": "2026-01-01T12:00:00.000Z",
                      "duration_seconds": 1.1,
                      "filename": "coating-manual.pdf",
                      "height": 100,
                      "id": "file_xxxxxxxxxxxxxx",
                      "multipart_chunk_size": 5242880,
                      "multipart_upload_id": "upload-id",
                      "multipart_upload_urls": [
                        {
                          "part_number": 1,
                          "url": "https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf"
                        }
                      ],
                      "object": "file",
                      "optimized_url": "optimized_url",
                      "removed_by_moderation": false,
                      "size": 76,
                      "upload_headers": {
                        "key": "value"
                      },
                      "upload_status": "pending",
                      "upload_url": "https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf",
                      "url": "https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx",
                      "visibility": "public",
                      "waveform_url": "waveform_url",
                      "width": 100
                    }
                  ],
                  "result_event": "purchase",
                  "result_event_name": "booked_detail",
                  "results": 38,
                  "return_on_ad_spend": 19.62419113987058,
                  "schedule_value": 640,
                  "schedules": 46,
                  "shares": 0,
                  "spend": 482.16,
                  "spend_currency": "usd",
                  "status": "active",
                  "submitted_application_value": 300,
                  "submitted_applications": 12,
                  "title": "Hero video (Copy 1)",
                  "unique_click_through_rate": 1.1,
                  "unique_clicks": 1012,
                  "updated_at": "2026-01-01T12:00:00.000Z",
                  "url": "https://shinetime.example/ceramic-coating",
                  "url_parameters": {
                    "key": "value"
                  },
                  "viewed_content_value": 0,
                  "viewed_contents": 2140
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = Ad(
            adCampaign: AdEntityReference(
                id: "adcamp_xxxxxxxxxxxxxx"
            ),
            adGroup: AdEntityReference(
                id: "adcamp_xxxxxxxxxxxxxx"
            ),
            addedToCartValue: 1850,
            addedToCarts: 74,
            appealAvailableAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            callToAction: Nullable<AdCallToAction>.value(AdCallToAction.learnMore),
            clickThroughRate: 0.0209,
            clicks: 1337,
            comments: 0,
            completedRegistrationValue: 95,
            completedRegistrations: 19,
            contactValue: 175,
            contacts: 27,
            contentReview: AdContentReview(
                blockedByWebsite: false,
                status: AdContentReviewStatus.reviewed,
                tags: [
                    AdContentReviewTag(
                        blocking: true,
                        locations: [
                            AdContentReviewTagLocationsItem.creative
                        ],
                        message: "message",
                        title: "title"
                    )
                ]
            ),
            costPerAddedToCart: Nullable<Double>.value(6.515675675675676),
            costPerClick: 0.45,
            costPerCompletedRegistration: Nullable<Double>.value(25.37684210526316),
            costPerContact: Nullable<Double>.value(17.85777777777778),
            costPerLead: Nullable<Double>.value(3.984793388429752),
            costPerMille: 9.42,
            costPerPurchase: Nullable<Double>.value(12.68842105263158),
            costPerResult: Nullable<Double>.value(12.68842105263158),
            costPerSchedule: Nullable<Double>.value(10.48173913043478),
            costPerSubmittedApplication: Nullable<Double>.value(40.18),
            costPerUniqueClick: Nullable<Double>.value(0.48),
            costPerViewedContent: Nullable<Double>.value(0.2253084112149533),
            createdAt: "2026-01-01T12:00:00.000Z",
            creatives: [
                AdCreative(
                    crop: Nullable<AdCreativeCrop>.value(AdCreativeCrop(
                        height: 1000,
                        width: 1000,
                        x: 40,
                        y: 0
                    )),
                    format: Nullable<AdCreativeFormat>.value(AdCreativeFormat.square),
                    id: "file_xxxxxxxxxxxxxx",
                    language: Nullable<String>.value("language"),
                    mediaType: Nullable<String>.value("image"),
                    sourceId: Nullable<String>.value("file_xxxxxxxxxxxxxx"),
                    url: Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx")
                )
            ],
            customConversions: 63,
            customEventCounts: [
                "booked_detail": JSONValue.number(63)
            ],
            customEventValues: [
                "booked_detail": JSONValue.number(4820)
            ],
            declineNote: Nullable<String>.value("This promotes last year's cohort."),
            declineReason: Nullable<AdDeclineReason>.value(AdDeclineReason.offBrand),
            deliveryStatus: AdDeliveryStatus.rejected,
            descriptions: [
                AdText(
                    language: Nullable<String>.value("language"),
                    text: "Austin's mobile detailers"
                )
            ],
            frequency: Nullable<Double>.value(1.1),
            headlines: [
                AdText(
                    language: Nullable<String>.value("language"),
                    text: "Austin's mobile detailers"
                )
            ],
            id: "ad_xxxxxxxxxxxxxx",
            impressions: 51204,
            issues: [
                AdPlatformIssue(
                    category: AdPlatformIssueCategory.information,
                    id: "adiss_xxxxxxxxxxxxxx",
                    message: "Your ad didn't pass our content review. Update it to follow our ad guidelines and resubmit.",
                    resourceId: Nullable<String>.value("ad_xxxxxxxxxxxxxx"),
                    resourceType: AdPlatformIssueResourceType.adCampaign,
                    title: "Content review"
                )
            ],
            leadValue: 1180,
            leads: 121,
            likes: 0,
            linkClicks: 1071,
            postUrl: Nullable<String>.value("post_url"),
            primaryTexts: [
                AdText(
                    language: Nullable<String>.value("language"),
                    text: "Austin's mobile detailers"
                )
            ],
            purchaseValue: 9462,
            purchases: 38,
            reach: 0,
            referenceFiles: [
                File(
                    blurhash: Nullable<String>.value("LA6bDXT$E3b:R6i+RibEIWbp%ej1"),
                    contentType: Nullable<String>.value("image/png"),
                    createdAt: "2026-01-01T12:00:00.000Z",
                    durationSeconds: Nullable<Double>.value(1.1),
                    filename: Nullable<String>.value("coating-manual.pdf"),
                    height: Nullable<Int>.value(100),
                    id: "file_xxxxxxxxxxxxxx",
                    multipartChunkSize: Optional(Nullable<Int>.value(5242880)),
                    multipartUploadId: Optional(Nullable<String>.value("upload-id")),
                    multipartUploadUrls: Optional(Nullable<[FileMultipartUrl]>.value([
                        FileMultipartUrl(
                            partNumber: 1,
                            url: "https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf"
                        )
                    ])),
                    object: "file",
                    optimizedUrl: Nullable<String>.value("optimized_url"),
                    removedByModeration: false,
                    size: Nullable<Int>.value(76),
                    uploadHeaders: Optional([
                        "key": JSONValue.string("value")
                    ]),
                    uploadStatus: FileUploadStatus.pending,
                    uploadUrl: Optional(Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf")),
                    url: Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"),
                    visibility: FileVisibility.public,
                    waveformUrl: Nullable<String>.value("waveform_url"),
                    width: Nullable<Int>.value(100)
                )
            ],
            resultEvent: Nullable<AdResultEvent>.value(AdResultEvent.purchase),
            resultEventName: Nullable<String>.value("booked_detail"),
            results: Nullable<Double>.value(38),
            returnOnAdSpend: 19.62419113987058,
            scheduleValue: 640,
            schedules: 46,
            shares: 0,
            spend: 482.16,
            spendCurrency: Nullable<String>.value("usd"),
            status: AdStatus.active,
            submittedApplicationValue: 300,
            submittedApplications: 12,
            title: Nullable<String>.value("Hero video (Copy 1)"),
            uniqueClickThroughRate: Nullable<Double>.value(1.1),
            uniqueClicks: 1012,
            updatedAt: "2026-01-01T12:00:00.000Z",
            url: Nullable<String>.value("https://shinetime.example/ceramic-coating"),
            urlParameters: [
                "key": JSONValue.string("value")
            ],
            viewedContentValue: 0,
            viewedContents: 2140
        )
        let response = try await client.ads.create(
            request: .init(),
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
                  "ad_campaign": {
                    "id": "id"
                  },
                  "ad_group": {
                    "id": "id"
                  },
                  "added_to_cart_value": 1.1,
                  "added_to_carts": 1.1,
                  "appeal_available_at": "appeal_available_at",
                  "call_to_action": "learn_more",
                  "click_through_rate": 1.1,
                  "clicks": 1.1,
                  "comments": 1.1,
                  "completed_registration_value": 1.1,
                  "completed_registrations": 1.1,
                  "contact_value": 1.1,
                  "contacts": 1.1,
                  "content_review": {
                    "blocked_by_website": true,
                    "status": "reviewed",
                    "tags": [
                      {
                        "blocking": true,
                        "locations": [
                          "creative",
                          "creative"
                        ],
                        "message": "message",
                        "title": "title"
                      },
                      {
                        "blocking": true,
                        "locations": [
                          "creative",
                          "creative"
                        ],
                        "message": "message",
                        "title": "title"
                      }
                    ]
                  },
                  "cost_per_added_to_cart": 1.1,
                  "cost_per_click": 1.1,
                  "cost_per_completed_registration": 1.1,
                  "cost_per_contact": 1.1,
                  "cost_per_lead": 1.1,
                  "cost_per_mille": 1.1,
                  "cost_per_purchase": 1.1,
                  "cost_per_result": 1.1,
                  "cost_per_schedule": 1.1,
                  "cost_per_submitted_application": 1.1,
                  "cost_per_unique_click": 1.1,
                  "cost_per_viewed_content": 1.1,
                  "created_at": "created_at",
                  "creatives": [
                    {
                      "crop": {
                        "height": 1.1,
                        "width": 1.1,
                        "x": 1.1,
                        "y": 1.1
                      },
                      "format": "square",
                      "id": "id",
                      "language": "language",
                      "media_type": "media_type",
                      "source_id": "source_id",
                      "url": "url"
                    },
                    {
                      "crop": {
                        "height": 1.1,
                        "width": 1.1,
                        "x": 1.1,
                        "y": 1.1
                      },
                      "format": "square",
                      "id": "id",
                      "language": "language",
                      "media_type": "media_type",
                      "source_id": "source_id",
                      "url": "url"
                    }
                  ],
                  "custom_conversions": 1.1,
                  "custom_event_counts": {
                    "custom_event_counts": {
                      "key": "value"
                    }
                  },
                  "custom_event_values": {
                    "custom_event_values": {
                      "key": "value"
                    }
                  },
                  "decline_note": "decline_note",
                  "decline_reason": "off_brand",
                  "delivery_status": "rejected",
                  "descriptions": [
                    {
                      "language": "language",
                      "text": "text"
                    },
                    {
                      "language": "language",
                      "text": "text"
                    }
                  ],
                  "frequency": 1.1,
                  "headlines": [
                    {
                      "language": "language",
                      "text": "text"
                    },
                    {
                      "language": "language",
                      "text": "text"
                    }
                  ],
                  "id": "id",
                  "impressions": 1.1,
                  "issues": [
                    {
                      "category": "information",
                      "id": "id",
                      "message": "message",
                      "resource_id": "resource_id",
                      "resource_type": "ad_campaign",
                      "title": "title"
                    },
                    {
                      "category": "information",
                      "id": "id",
                      "message": "message",
                      "resource_id": "resource_id",
                      "resource_type": "ad_campaign",
                      "title": "title"
                    }
                  ],
                  "lead_value": 1.1,
                  "leads": 1.1,
                  "likes": 1.1,
                  "link_clicks": 1.1,
                  "post_url": "post_url",
                  "primary_texts": [
                    {
                      "language": "language",
                      "text": "text"
                    },
                    {
                      "language": "language",
                      "text": "text"
                    }
                  ],
                  "purchase_value": 1.1,
                  "purchases": 1.1,
                  "reach": 1.1,
                  "reference_files": [
                    {
                      "blurhash": "blurhash",
                      "content_type": "content_type",
                      "created_at": "created_at",
                      "duration_seconds": 1.1,
                      "filename": "filename",
                      "height": 1,
                      "id": "id",
                      "multipart_chunk_size": 1,
                      "multipart_upload_id": "multipart_upload_id",
                      "multipart_upload_urls": [
                        {
                          "part_number": 1,
                          "url": "url"
                        },
                        {
                          "part_number": 1,
                          "url": "url"
                        }
                      ],
                      "object": "object",
                      "optimized_url": "optimized_url",
                      "removed_by_moderation": true,
                      "size": 1,
                      "upload_headers": {
                        "upload_headers": {
                          "key": "value"
                        }
                      },
                      "upload_status": "pending",
                      "upload_url": "upload_url",
                      "url": "url",
                      "visibility": "public",
                      "waveform_url": "waveform_url",
                      "width": 1
                    },
                    {
                      "blurhash": "blurhash",
                      "content_type": "content_type",
                      "created_at": "created_at",
                      "duration_seconds": 1.1,
                      "filename": "filename",
                      "height": 1,
                      "id": "id",
                      "multipart_chunk_size": 1,
                      "multipart_upload_id": "multipart_upload_id",
                      "multipart_upload_urls": [
                        {
                          "part_number": 1,
                          "url": "url"
                        },
                        {
                          "part_number": 1,
                          "url": "url"
                        }
                      ],
                      "object": "object",
                      "optimized_url": "optimized_url",
                      "removed_by_moderation": true,
                      "size": 1,
                      "upload_headers": {
                        "upload_headers": {
                          "key": "value"
                        }
                      },
                      "upload_status": "pending",
                      "upload_url": "upload_url",
                      "url": "url",
                      "visibility": "public",
                      "waveform_url": "waveform_url",
                      "width": 1
                    }
                  ],
                  "result_event": "purchase",
                  "result_event_name": "result_event_name",
                  "results": 1.1,
                  "return_on_ad_spend": 1.1,
                  "schedule_value": 1.1,
                  "schedules": 1.1,
                  "shares": 1.1,
                  "spend": 1.1,
                  "spend_currency": "spend_currency",
                  "status": "active",
                  "submitted_application_value": 1.1,
                  "submitted_applications": 1.1,
                  "title": "title",
                  "unique_click_through_rate": 1.1,
                  "unique_clicks": 1.1,
                  "updated_at": "updated_at",
                  "url": "url",
                  "url_parameters": {
                    "url_parameters": {
                      "key": "value"
                    }
                  },
                  "viewed_content_value": 1.1,
                  "viewed_contents": 1.1
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = Ad(
            adCampaign: AdEntityReference(
                id: "id"
            ),
            adGroup: AdEntityReference(
                id: "id"
            ),
            addedToCartValue: 1.1,
            addedToCarts: 1.1,
            appealAvailableAt: Nullable<String>.value("appeal_available_at"),
            callToAction: Nullable<AdCallToAction>.value(AdCallToAction.learnMore),
            clickThroughRate: 1.1,
            clicks: 1.1,
            comments: 1.1,
            completedRegistrationValue: 1.1,
            completedRegistrations: 1.1,
            contactValue: 1.1,
            contacts: 1.1,
            contentReview: AdContentReview(
                blockedByWebsite: true,
                status: AdContentReviewStatus.reviewed,
                tags: [
                    AdContentReviewTag(
                        blocking: true,
                        locations: [
                            AdContentReviewTagLocationsItem.creative,
                            AdContentReviewTagLocationsItem.creative
                        ],
                        message: "message",
                        title: "title"
                    ),
                    AdContentReviewTag(
                        blocking: true,
                        locations: [
                            AdContentReviewTagLocationsItem.creative,
                            AdContentReviewTagLocationsItem.creative
                        ],
                        message: "message",
                        title: "title"
                    )
                ]
            ),
            costPerAddedToCart: Nullable<Double>.value(1.1),
            costPerClick: 1.1,
            costPerCompletedRegistration: Nullable<Double>.value(1.1),
            costPerContact: Nullable<Double>.value(1.1),
            costPerLead: Nullable<Double>.value(1.1),
            costPerMille: 1.1,
            costPerPurchase: Nullable<Double>.value(1.1),
            costPerResult: Nullable<Double>.value(1.1),
            costPerSchedule: Nullable<Double>.value(1.1),
            costPerSubmittedApplication: Nullable<Double>.value(1.1),
            costPerUniqueClick: Nullable<Double>.value(1.1),
            costPerViewedContent: Nullable<Double>.value(1.1),
            createdAt: "created_at",
            creatives: [
                AdCreative(
                    crop: Nullable<AdCreativeCrop>.value(AdCreativeCrop(
                        height: 1.1,
                        width: 1.1,
                        x: 1.1,
                        y: 1.1
                    )),
                    format: Nullable<AdCreativeFormat>.value(AdCreativeFormat.square),
                    id: "id",
                    language: Nullable<String>.value("language"),
                    mediaType: Nullable<String>.value("media_type"),
                    sourceId: Nullable<String>.value("source_id"),
                    url: Nullable<String>.value("url")
                ),
                AdCreative(
                    crop: Nullable<AdCreativeCrop>.value(AdCreativeCrop(
                        height: 1.1,
                        width: 1.1,
                        x: 1.1,
                        y: 1.1
                    )),
                    format: Nullable<AdCreativeFormat>.value(AdCreativeFormat.square),
                    id: "id",
                    language: Nullable<String>.value("language"),
                    mediaType: Nullable<String>.value("media_type"),
                    sourceId: Nullable<String>.value("source_id"),
                    url: Nullable<String>.value("url")
                )
            ],
            customConversions: 1.1,
            customEventCounts: [
                "custom_event_counts": JSONValue.object(
                    [
                        "key": JSONValue.string("value")
                    ]
                )
            ],
            customEventValues: [
                "custom_event_values": JSONValue.object(
                    [
                        "key": JSONValue.string("value")
                    ]
                )
            ],
            declineNote: Nullable<String>.value("decline_note"),
            declineReason: Nullable<AdDeclineReason>.value(AdDeclineReason.offBrand),
            deliveryStatus: AdDeliveryStatus.rejected,
            descriptions: [
                AdText(
                    language: Nullable<String>.value("language"),
                    text: "text"
                ),
                AdText(
                    language: Nullable<String>.value("language"),
                    text: "text"
                )
            ],
            frequency: Nullable<Double>.value(1.1),
            headlines: [
                AdText(
                    language: Nullable<String>.value("language"),
                    text: "text"
                ),
                AdText(
                    language: Nullable<String>.value("language"),
                    text: "text"
                )
            ],
            id: "id",
            impressions: 1.1,
            issues: [
                AdPlatformIssue(
                    category: AdPlatformIssueCategory.information,
                    id: "id",
                    message: "message",
                    resourceId: Nullable<String>.value("resource_id"),
                    resourceType: AdPlatformIssueResourceType.adCampaign,
                    title: "title"
                ),
                AdPlatformIssue(
                    category: AdPlatformIssueCategory.information,
                    id: "id",
                    message: "message",
                    resourceId: Nullable<String>.value("resource_id"),
                    resourceType: AdPlatformIssueResourceType.adCampaign,
                    title: "title"
                )
            ],
            leadValue: 1.1,
            leads: 1.1,
            likes: 1.1,
            linkClicks: 1.1,
            postUrl: Nullable<String>.value("post_url"),
            primaryTexts: [
                AdText(
                    language: Nullable<String>.value("language"),
                    text: "text"
                ),
                AdText(
                    language: Nullable<String>.value("language"),
                    text: "text"
                )
            ],
            purchaseValue: 1.1,
            purchases: 1.1,
            reach: 1.1,
            referenceFiles: [
                File(
                    blurhash: Nullable<String>.value("blurhash"),
                    contentType: Nullable<String>.value("content_type"),
                    createdAt: "created_at",
                    durationSeconds: Nullable<Double>.value(1.1),
                    filename: Nullable<String>.value("filename"),
                    height: Nullable<Int>.value(1),
                    id: "id",
                    multipartChunkSize: Optional(Nullable<Int>.value(1)),
                    multipartUploadId: Optional(Nullable<String>.value("multipart_upload_id")),
                    multipartUploadUrls: Optional(Nullable<[FileMultipartUrl]>.value([
                        FileMultipartUrl(
                            partNumber: 1,
                            url: "url"
                        ),
                        FileMultipartUrl(
                            partNumber: 1,
                            url: "url"
                        )
                    ])),
                    object: "object",
                    optimizedUrl: Nullable<String>.value("optimized_url"),
                    removedByModeration: true,
                    size: Nullable<Int>.value(1),
                    uploadHeaders: Optional([
                        "upload_headers": JSONValue.object(
                            [
                                "key": JSONValue.string("value")
                            ]
                        )
                    ]),
                    uploadStatus: FileUploadStatus.pending,
                    uploadUrl: Optional(Nullable<String>.value("upload_url")),
                    url: Nullable<String>.value("url"),
                    visibility: FileVisibility.public,
                    waveformUrl: Nullable<String>.value("waveform_url"),
                    width: Nullable<Int>.value(1)
                ),
                File(
                    blurhash: Nullable<String>.value("blurhash"),
                    contentType: Nullable<String>.value("content_type"),
                    createdAt: "created_at",
                    durationSeconds: Nullable<Double>.value(1.1),
                    filename: Nullable<String>.value("filename"),
                    height: Nullable<Int>.value(1),
                    id: "id",
                    multipartChunkSize: Optional(Nullable<Int>.value(1)),
                    multipartUploadId: Optional(Nullable<String>.value("multipart_upload_id")),
                    multipartUploadUrls: Optional(Nullable<[FileMultipartUrl]>.value([
                        FileMultipartUrl(
                            partNumber: 1,
                            url: "url"
                        ),
                        FileMultipartUrl(
                            partNumber: 1,
                            url: "url"
                        )
                    ])),
                    object: "object",
                    optimizedUrl: Nullable<String>.value("optimized_url"),
                    removedByModeration: true,
                    size: Nullable<Int>.value(1),
                    uploadHeaders: Optional([
                        "upload_headers": JSONValue.object(
                            [
                                "key": JSONValue.string("value")
                            ]
                        )
                    ]),
                    uploadStatus: FileUploadStatus.pending,
                    uploadUrl: Optional(Nullable<String>.value("upload_url")),
                    url: Nullable<String>.value("url"),
                    visibility: FileVisibility.public,
                    waveformUrl: Nullable<String>.value("waveform_url"),
                    width: Nullable<Int>.value(1)
                )
            ],
            resultEvent: Nullable<AdResultEvent>.value(AdResultEvent.purchase),
            resultEventName: Nullable<String>.value("result_event_name"),
            results: Nullable<Double>.value(1.1),
            returnOnAdSpend: 1.1,
            scheduleValue: 1.1,
            schedules: 1.1,
            shares: 1.1,
            spend: 1.1,
            spendCurrency: Nullable<String>.value("spend_currency"),
            status: AdStatus.active,
            submittedApplicationValue: 1.1,
            submittedApplications: 1.1,
            title: Nullable<String>.value("title"),
            uniqueClickThroughRate: Nullable<Double>.value(1.1),
            uniqueClicks: 1.1,
            updatedAt: "updated_at",
            url: Nullable<String>.value("url"),
            urlParameters: [
                "url_parameters": JSONValue.object(
                    [
                        "key": JSONValue.string("value")
                    ]
                )
            ],
            viewedContentValue: 1.1,
            viewedContents: 1.1
        )
        let response = try await client.ads.create(
            request: .init(),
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
                  "ad_campaign": {
                    "id": "adcamp_xxxxxxxxxxxxxx"
                  },
                  "ad_group": {
                    "id": "adcamp_xxxxxxxxxxxxxx"
                  },
                  "added_to_cart_value": 1850,
                  "added_to_carts": 74,
                  "appeal_available_at": "2026-01-01T12:00:00.000Z",
                  "call_to_action": "learn_more",
                  "click_through_rate": 0.0209,
                  "clicks": 1337,
                  "comments": 0,
                  "completed_registration_value": 95,
                  "completed_registrations": 19,
                  "contact_value": 175,
                  "contacts": 27,
                  "content_review": {
                    "blocked_by_website": false,
                    "status": "reviewed",
                    "tags": [
                      {
                        "blocking": true,
                        "locations": [
                          "creative"
                        ],
                        "message": "message",
                        "title": "title"
                      }
                    ]
                  },
                  "cost_per_added_to_cart": 6.515675675675676,
                  "cost_per_click": 0.45,
                  "cost_per_completed_registration": 25.37684210526316,
                  "cost_per_contact": 17.85777777777778,
                  "cost_per_lead": 3.984793388429752,
                  "cost_per_mille": 9.42,
                  "cost_per_purchase": 12.68842105263158,
                  "cost_per_result": 12.68842105263158,
                  "cost_per_schedule": 10.48173913043478,
                  "cost_per_submitted_application": 40.18,
                  "cost_per_unique_click": 0.48,
                  "cost_per_viewed_content": 0.2253084112149533,
                  "created_at": "2026-01-01T12:00:00.000Z",
                  "creatives": [
                    {
                      "crop": {
                        "height": 1000,
                        "width": 1000,
                        "x": 40,
                        "y": 0
                      },
                      "format": "square",
                      "id": "file_xxxxxxxxxxxxxx",
                      "language": "language",
                      "media_type": "image",
                      "source_id": "file_xxxxxxxxxxxxxx",
                      "url": "https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"
                    }
                  ],
                  "custom_conversions": 63,
                  "custom_event_counts": {
                    "booked_detail": 63
                  },
                  "custom_event_values": {
                    "booked_detail": 4820
                  },
                  "decline_note": "This promotes last year's cohort.",
                  "decline_reason": "off_brand",
                  "delivery_status": "rejected",
                  "descriptions": [
                    {
                      "language": "language",
                      "text": "Austin's mobile detailers"
                    }
                  ],
                  "frequency": 1.1,
                  "headlines": [
                    {
                      "language": "language",
                      "text": "Austin's mobile detailers"
                    }
                  ],
                  "id": "ad_xxxxxxxxxxxxxx",
                  "impressions": 51204,
                  "issues": [
                    {
                      "category": "information",
                      "id": "adiss_xxxxxxxxxxxxxx",
                      "message": "Your ad didn't pass our content review. Update it to follow our ad guidelines and resubmit.",
                      "resource_id": "ad_xxxxxxxxxxxxxx",
                      "resource_type": "ad_campaign",
                      "title": "Content review"
                    }
                  ],
                  "lead_value": 1180,
                  "leads": 121,
                  "likes": 0,
                  "link_clicks": 1071,
                  "post_url": "post_url",
                  "primary_texts": [
                    {
                      "language": "language",
                      "text": "Austin's mobile detailers"
                    }
                  ],
                  "purchase_value": 9462,
                  "purchases": 38,
                  "reach": 0,
                  "reference_files": [
                    {
                      "blurhash": "LA6bDXT$E3b:R6i+RibEIWbp%ej1",
                      "content_type": "image/png",
                      "created_at": "2026-01-01T12:00:00.000Z",
                      "duration_seconds": 1.1,
                      "filename": "coating-manual.pdf",
                      "height": 100,
                      "id": "file_xxxxxxxxxxxxxx",
                      "multipart_chunk_size": 5242880,
                      "multipart_upload_id": "upload-id",
                      "multipart_upload_urls": [
                        {
                          "part_number": 1,
                          "url": "https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf"
                        }
                      ],
                      "object": "file",
                      "optimized_url": "optimized_url",
                      "removed_by_moderation": false,
                      "size": 76,
                      "upload_headers": {
                        "key": "value"
                      },
                      "upload_status": "pending",
                      "upload_url": "https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf",
                      "url": "https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx",
                      "visibility": "public",
                      "waveform_url": "waveform_url",
                      "width": 100
                    }
                  ],
                  "result_event": "purchase",
                  "result_event_name": "booked_detail",
                  "results": 38,
                  "return_on_ad_spend": 19.62419113987058,
                  "schedule_value": 640,
                  "schedules": 46,
                  "shares": 0,
                  "spend": 482.16,
                  "spend_currency": "usd",
                  "status": "active",
                  "submitted_application_value": 300,
                  "submitted_applications": 12,
                  "title": "Hero video (Copy 1)",
                  "unique_click_through_rate": 1.1,
                  "unique_clicks": 1012,
                  "updated_at": "2026-01-01T12:00:00.000Z",
                  "url": "https://shinetime.example/ceramic-coating",
                  "url_parameters": {
                    "key": "value"
                  },
                  "viewed_content_value": 0,
                  "viewed_contents": 2140
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = Ad(
            adCampaign: AdEntityReference(
                id: "adcamp_xxxxxxxxxxxxxx"
            ),
            adGroup: AdEntityReference(
                id: "adcamp_xxxxxxxxxxxxxx"
            ),
            addedToCartValue: 1850,
            addedToCarts: 74,
            appealAvailableAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            callToAction: Nullable<AdCallToAction>.value(AdCallToAction.learnMore),
            clickThroughRate: 0.0209,
            clicks: 1337,
            comments: 0,
            completedRegistrationValue: 95,
            completedRegistrations: 19,
            contactValue: 175,
            contacts: 27,
            contentReview: AdContentReview(
                blockedByWebsite: false,
                status: AdContentReviewStatus.reviewed,
                tags: [
                    AdContentReviewTag(
                        blocking: true,
                        locations: [
                            AdContentReviewTagLocationsItem.creative
                        ],
                        message: "message",
                        title: "title"
                    )
                ]
            ),
            costPerAddedToCart: Nullable<Double>.value(6.515675675675676),
            costPerClick: 0.45,
            costPerCompletedRegistration: Nullable<Double>.value(25.37684210526316),
            costPerContact: Nullable<Double>.value(17.85777777777778),
            costPerLead: Nullable<Double>.value(3.984793388429752),
            costPerMille: 9.42,
            costPerPurchase: Nullable<Double>.value(12.68842105263158),
            costPerResult: Nullable<Double>.value(12.68842105263158),
            costPerSchedule: Nullable<Double>.value(10.48173913043478),
            costPerSubmittedApplication: Nullable<Double>.value(40.18),
            costPerUniqueClick: Nullable<Double>.value(0.48),
            costPerViewedContent: Nullable<Double>.value(0.2253084112149533),
            createdAt: "2026-01-01T12:00:00.000Z",
            creatives: [
                AdCreative(
                    crop: Nullable<AdCreativeCrop>.value(AdCreativeCrop(
                        height: 1000,
                        width: 1000,
                        x: 40,
                        y: 0
                    )),
                    format: Nullable<AdCreativeFormat>.value(AdCreativeFormat.square),
                    id: "file_xxxxxxxxxxxxxx",
                    language: Nullable<String>.value("language"),
                    mediaType: Nullable<String>.value("image"),
                    sourceId: Nullable<String>.value("file_xxxxxxxxxxxxxx"),
                    url: Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx")
                )
            ],
            customConversions: 63,
            customEventCounts: [
                "booked_detail": JSONValue.number(63)
            ],
            customEventValues: [
                "booked_detail": JSONValue.number(4820)
            ],
            declineNote: Nullable<String>.value("This promotes last year's cohort."),
            declineReason: Nullable<AdDeclineReason>.value(AdDeclineReason.offBrand),
            deliveryStatus: AdDeliveryStatus.rejected,
            descriptions: [
                AdText(
                    language: Nullable<String>.value("language"),
                    text: "Austin's mobile detailers"
                )
            ],
            frequency: Nullable<Double>.value(1.1),
            headlines: [
                AdText(
                    language: Nullable<String>.value("language"),
                    text: "Austin's mobile detailers"
                )
            ],
            id: "ad_xxxxxxxxxxxxxx",
            impressions: 51204,
            issues: [
                AdPlatformIssue(
                    category: AdPlatformIssueCategory.information,
                    id: "adiss_xxxxxxxxxxxxxx",
                    message: "Your ad didn't pass our content review. Update it to follow our ad guidelines and resubmit.",
                    resourceId: Nullable<String>.value("ad_xxxxxxxxxxxxxx"),
                    resourceType: AdPlatformIssueResourceType.adCampaign,
                    title: "Content review"
                )
            ],
            leadValue: 1180,
            leads: 121,
            likes: 0,
            linkClicks: 1071,
            postUrl: Nullable<String>.value("post_url"),
            primaryTexts: [
                AdText(
                    language: Nullable<String>.value("language"),
                    text: "Austin's mobile detailers"
                )
            ],
            purchaseValue: 9462,
            purchases: 38,
            reach: 0,
            referenceFiles: [
                File(
                    blurhash: Nullable<String>.value("LA6bDXT$E3b:R6i+RibEIWbp%ej1"),
                    contentType: Nullable<String>.value("image/png"),
                    createdAt: "2026-01-01T12:00:00.000Z",
                    durationSeconds: Nullable<Double>.value(1.1),
                    filename: Nullable<String>.value("coating-manual.pdf"),
                    height: Nullable<Int>.value(100),
                    id: "file_xxxxxxxxxxxxxx",
                    multipartChunkSize: Optional(Nullable<Int>.value(5242880)),
                    multipartUploadId: Optional(Nullable<String>.value("upload-id")),
                    multipartUploadUrls: Optional(Nullable<[FileMultipartUrl]>.value([
                        FileMultipartUrl(
                            partNumber: 1,
                            url: "https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf"
                        )
                    ])),
                    object: "file",
                    optimizedUrl: Nullable<String>.value("optimized_url"),
                    removedByModeration: false,
                    size: Nullable<Int>.value(76),
                    uploadHeaders: Optional([
                        "key": JSONValue.string("value")
                    ]),
                    uploadStatus: FileUploadStatus.pending,
                    uploadUrl: Optional(Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf")),
                    url: Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"),
                    visibility: FileVisibility.public,
                    waveformUrl: Nullable<String>.value("waveform_url"),
                    width: Nullable<Int>.value(100)
                )
            ],
            resultEvent: Nullable<AdResultEvent>.value(AdResultEvent.purchase),
            resultEventName: Nullable<String>.value("booked_detail"),
            results: Nullable<Double>.value(38),
            returnOnAdSpend: 19.62419113987058,
            scheduleValue: 640,
            schedules: 46,
            shares: 0,
            spend: 482.16,
            spendCurrency: Nullable<String>.value("usd"),
            status: AdStatus.active,
            submittedApplicationValue: 300,
            submittedApplications: 12,
            title: Nullable<String>.value("Hero video (Copy 1)"),
            uniqueClickThroughRate: Nullable<Double>.value(1.1),
            uniqueClicks: 1012,
            updatedAt: "2026-01-01T12:00:00.000Z",
            url: Nullable<String>.value("https://shinetime.example/ceramic-coating"),
            urlParameters: [
                "key": JSONValue.string("value")
            ],
            viewedContentValue: 0,
            viewedContents: 2140
        )
        let response = try await client.ads.retrieve(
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
                  "ad_campaign": {
                    "id": "id"
                  },
                  "ad_group": {
                    "id": "id"
                  },
                  "added_to_cart_value": 1.1,
                  "added_to_carts": 1.1,
                  "appeal_available_at": "appeal_available_at",
                  "call_to_action": "learn_more",
                  "click_through_rate": 1.1,
                  "clicks": 1.1,
                  "comments": 1.1,
                  "completed_registration_value": 1.1,
                  "completed_registrations": 1.1,
                  "contact_value": 1.1,
                  "contacts": 1.1,
                  "content_review": {
                    "blocked_by_website": true,
                    "status": "reviewed",
                    "tags": [
                      {
                        "blocking": true,
                        "locations": [
                          "creative",
                          "creative"
                        ],
                        "message": "message",
                        "title": "title"
                      },
                      {
                        "blocking": true,
                        "locations": [
                          "creative",
                          "creative"
                        ],
                        "message": "message",
                        "title": "title"
                      }
                    ]
                  },
                  "cost_per_added_to_cart": 1.1,
                  "cost_per_click": 1.1,
                  "cost_per_completed_registration": 1.1,
                  "cost_per_contact": 1.1,
                  "cost_per_lead": 1.1,
                  "cost_per_mille": 1.1,
                  "cost_per_purchase": 1.1,
                  "cost_per_result": 1.1,
                  "cost_per_schedule": 1.1,
                  "cost_per_submitted_application": 1.1,
                  "cost_per_unique_click": 1.1,
                  "cost_per_viewed_content": 1.1,
                  "created_at": "created_at",
                  "creatives": [
                    {
                      "crop": {
                        "height": 1.1,
                        "width": 1.1,
                        "x": 1.1,
                        "y": 1.1
                      },
                      "format": "square",
                      "id": "id",
                      "language": "language",
                      "media_type": "media_type",
                      "source_id": "source_id",
                      "url": "url"
                    },
                    {
                      "crop": {
                        "height": 1.1,
                        "width": 1.1,
                        "x": 1.1,
                        "y": 1.1
                      },
                      "format": "square",
                      "id": "id",
                      "language": "language",
                      "media_type": "media_type",
                      "source_id": "source_id",
                      "url": "url"
                    }
                  ],
                  "custom_conversions": 1.1,
                  "custom_event_counts": {
                    "custom_event_counts": {
                      "key": "value"
                    }
                  },
                  "custom_event_values": {
                    "custom_event_values": {
                      "key": "value"
                    }
                  },
                  "decline_note": "decline_note",
                  "decline_reason": "off_brand",
                  "delivery_status": "rejected",
                  "descriptions": [
                    {
                      "language": "language",
                      "text": "text"
                    },
                    {
                      "language": "language",
                      "text": "text"
                    }
                  ],
                  "frequency": 1.1,
                  "headlines": [
                    {
                      "language": "language",
                      "text": "text"
                    },
                    {
                      "language": "language",
                      "text": "text"
                    }
                  ],
                  "id": "id",
                  "impressions": 1.1,
                  "issues": [
                    {
                      "category": "information",
                      "id": "id",
                      "message": "message",
                      "resource_id": "resource_id",
                      "resource_type": "ad_campaign",
                      "title": "title"
                    },
                    {
                      "category": "information",
                      "id": "id",
                      "message": "message",
                      "resource_id": "resource_id",
                      "resource_type": "ad_campaign",
                      "title": "title"
                    }
                  ],
                  "lead_value": 1.1,
                  "leads": 1.1,
                  "likes": 1.1,
                  "link_clicks": 1.1,
                  "post_url": "post_url",
                  "primary_texts": [
                    {
                      "language": "language",
                      "text": "text"
                    },
                    {
                      "language": "language",
                      "text": "text"
                    }
                  ],
                  "purchase_value": 1.1,
                  "purchases": 1.1,
                  "reach": 1.1,
                  "reference_files": [
                    {
                      "blurhash": "blurhash",
                      "content_type": "content_type",
                      "created_at": "created_at",
                      "duration_seconds": 1.1,
                      "filename": "filename",
                      "height": 1,
                      "id": "id",
                      "multipart_chunk_size": 1,
                      "multipart_upload_id": "multipart_upload_id",
                      "multipart_upload_urls": [
                        {
                          "part_number": 1,
                          "url": "url"
                        },
                        {
                          "part_number": 1,
                          "url": "url"
                        }
                      ],
                      "object": "object",
                      "optimized_url": "optimized_url",
                      "removed_by_moderation": true,
                      "size": 1,
                      "upload_headers": {
                        "upload_headers": {
                          "key": "value"
                        }
                      },
                      "upload_status": "pending",
                      "upload_url": "upload_url",
                      "url": "url",
                      "visibility": "public",
                      "waveform_url": "waveform_url",
                      "width": 1
                    },
                    {
                      "blurhash": "blurhash",
                      "content_type": "content_type",
                      "created_at": "created_at",
                      "duration_seconds": 1.1,
                      "filename": "filename",
                      "height": 1,
                      "id": "id",
                      "multipart_chunk_size": 1,
                      "multipart_upload_id": "multipart_upload_id",
                      "multipart_upload_urls": [
                        {
                          "part_number": 1,
                          "url": "url"
                        },
                        {
                          "part_number": 1,
                          "url": "url"
                        }
                      ],
                      "object": "object",
                      "optimized_url": "optimized_url",
                      "removed_by_moderation": true,
                      "size": 1,
                      "upload_headers": {
                        "upload_headers": {
                          "key": "value"
                        }
                      },
                      "upload_status": "pending",
                      "upload_url": "upload_url",
                      "url": "url",
                      "visibility": "public",
                      "waveform_url": "waveform_url",
                      "width": 1
                    }
                  ],
                  "result_event": "purchase",
                  "result_event_name": "result_event_name",
                  "results": 1.1,
                  "return_on_ad_spend": 1.1,
                  "schedule_value": 1.1,
                  "schedules": 1.1,
                  "shares": 1.1,
                  "spend": 1.1,
                  "spend_currency": "spend_currency",
                  "status": "active",
                  "submitted_application_value": 1.1,
                  "submitted_applications": 1.1,
                  "title": "title",
                  "unique_click_through_rate": 1.1,
                  "unique_clicks": 1.1,
                  "updated_at": "updated_at",
                  "url": "url",
                  "url_parameters": {
                    "url_parameters": {
                      "key": "value"
                    }
                  },
                  "viewed_content_value": 1.1,
                  "viewed_contents": 1.1
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = Ad(
            adCampaign: AdEntityReference(
                id: "id"
            ),
            adGroup: AdEntityReference(
                id: "id"
            ),
            addedToCartValue: 1.1,
            addedToCarts: 1.1,
            appealAvailableAt: Nullable<String>.value("appeal_available_at"),
            callToAction: Nullable<AdCallToAction>.value(AdCallToAction.learnMore),
            clickThroughRate: 1.1,
            clicks: 1.1,
            comments: 1.1,
            completedRegistrationValue: 1.1,
            completedRegistrations: 1.1,
            contactValue: 1.1,
            contacts: 1.1,
            contentReview: AdContentReview(
                blockedByWebsite: true,
                status: AdContentReviewStatus.reviewed,
                tags: [
                    AdContentReviewTag(
                        blocking: true,
                        locations: [
                            AdContentReviewTagLocationsItem.creative,
                            AdContentReviewTagLocationsItem.creative
                        ],
                        message: "message",
                        title: "title"
                    ),
                    AdContentReviewTag(
                        blocking: true,
                        locations: [
                            AdContentReviewTagLocationsItem.creative,
                            AdContentReviewTagLocationsItem.creative
                        ],
                        message: "message",
                        title: "title"
                    )
                ]
            ),
            costPerAddedToCart: Nullable<Double>.value(1.1),
            costPerClick: 1.1,
            costPerCompletedRegistration: Nullable<Double>.value(1.1),
            costPerContact: Nullable<Double>.value(1.1),
            costPerLead: Nullable<Double>.value(1.1),
            costPerMille: 1.1,
            costPerPurchase: Nullable<Double>.value(1.1),
            costPerResult: Nullable<Double>.value(1.1),
            costPerSchedule: Nullable<Double>.value(1.1),
            costPerSubmittedApplication: Nullable<Double>.value(1.1),
            costPerUniqueClick: Nullable<Double>.value(1.1),
            costPerViewedContent: Nullable<Double>.value(1.1),
            createdAt: "created_at",
            creatives: [
                AdCreative(
                    crop: Nullable<AdCreativeCrop>.value(AdCreativeCrop(
                        height: 1.1,
                        width: 1.1,
                        x: 1.1,
                        y: 1.1
                    )),
                    format: Nullable<AdCreativeFormat>.value(AdCreativeFormat.square),
                    id: "id",
                    language: Nullable<String>.value("language"),
                    mediaType: Nullable<String>.value("media_type"),
                    sourceId: Nullable<String>.value("source_id"),
                    url: Nullable<String>.value("url")
                ),
                AdCreative(
                    crop: Nullable<AdCreativeCrop>.value(AdCreativeCrop(
                        height: 1.1,
                        width: 1.1,
                        x: 1.1,
                        y: 1.1
                    )),
                    format: Nullable<AdCreativeFormat>.value(AdCreativeFormat.square),
                    id: "id",
                    language: Nullable<String>.value("language"),
                    mediaType: Nullable<String>.value("media_type"),
                    sourceId: Nullable<String>.value("source_id"),
                    url: Nullable<String>.value("url")
                )
            ],
            customConversions: 1.1,
            customEventCounts: [
                "custom_event_counts": JSONValue.object(
                    [
                        "key": JSONValue.string("value")
                    ]
                )
            ],
            customEventValues: [
                "custom_event_values": JSONValue.object(
                    [
                        "key": JSONValue.string("value")
                    ]
                )
            ],
            declineNote: Nullable<String>.value("decline_note"),
            declineReason: Nullable<AdDeclineReason>.value(AdDeclineReason.offBrand),
            deliveryStatus: AdDeliveryStatus.rejected,
            descriptions: [
                AdText(
                    language: Nullable<String>.value("language"),
                    text: "text"
                ),
                AdText(
                    language: Nullable<String>.value("language"),
                    text: "text"
                )
            ],
            frequency: Nullable<Double>.value(1.1),
            headlines: [
                AdText(
                    language: Nullable<String>.value("language"),
                    text: "text"
                ),
                AdText(
                    language: Nullable<String>.value("language"),
                    text: "text"
                )
            ],
            id: "id",
            impressions: 1.1,
            issues: [
                AdPlatformIssue(
                    category: AdPlatformIssueCategory.information,
                    id: "id",
                    message: "message",
                    resourceId: Nullable<String>.value("resource_id"),
                    resourceType: AdPlatformIssueResourceType.adCampaign,
                    title: "title"
                ),
                AdPlatformIssue(
                    category: AdPlatformIssueCategory.information,
                    id: "id",
                    message: "message",
                    resourceId: Nullable<String>.value("resource_id"),
                    resourceType: AdPlatformIssueResourceType.adCampaign,
                    title: "title"
                )
            ],
            leadValue: 1.1,
            leads: 1.1,
            likes: 1.1,
            linkClicks: 1.1,
            postUrl: Nullable<String>.value("post_url"),
            primaryTexts: [
                AdText(
                    language: Nullable<String>.value("language"),
                    text: "text"
                ),
                AdText(
                    language: Nullable<String>.value("language"),
                    text: "text"
                )
            ],
            purchaseValue: 1.1,
            purchases: 1.1,
            reach: 1.1,
            referenceFiles: [
                File(
                    blurhash: Nullable<String>.value("blurhash"),
                    contentType: Nullable<String>.value("content_type"),
                    createdAt: "created_at",
                    durationSeconds: Nullable<Double>.value(1.1),
                    filename: Nullable<String>.value("filename"),
                    height: Nullable<Int>.value(1),
                    id: "id",
                    multipartChunkSize: Optional(Nullable<Int>.value(1)),
                    multipartUploadId: Optional(Nullable<String>.value("multipart_upload_id")),
                    multipartUploadUrls: Optional(Nullable<[FileMultipartUrl]>.value([
                        FileMultipartUrl(
                            partNumber: 1,
                            url: "url"
                        ),
                        FileMultipartUrl(
                            partNumber: 1,
                            url: "url"
                        )
                    ])),
                    object: "object",
                    optimizedUrl: Nullable<String>.value("optimized_url"),
                    removedByModeration: true,
                    size: Nullable<Int>.value(1),
                    uploadHeaders: Optional([
                        "upload_headers": JSONValue.object(
                            [
                                "key": JSONValue.string("value")
                            ]
                        )
                    ]),
                    uploadStatus: FileUploadStatus.pending,
                    uploadUrl: Optional(Nullable<String>.value("upload_url")),
                    url: Nullable<String>.value("url"),
                    visibility: FileVisibility.public,
                    waveformUrl: Nullable<String>.value("waveform_url"),
                    width: Nullable<Int>.value(1)
                ),
                File(
                    blurhash: Nullable<String>.value("blurhash"),
                    contentType: Nullable<String>.value("content_type"),
                    createdAt: "created_at",
                    durationSeconds: Nullable<Double>.value(1.1),
                    filename: Nullable<String>.value("filename"),
                    height: Nullable<Int>.value(1),
                    id: "id",
                    multipartChunkSize: Optional(Nullable<Int>.value(1)),
                    multipartUploadId: Optional(Nullable<String>.value("multipart_upload_id")),
                    multipartUploadUrls: Optional(Nullable<[FileMultipartUrl]>.value([
                        FileMultipartUrl(
                            partNumber: 1,
                            url: "url"
                        ),
                        FileMultipartUrl(
                            partNumber: 1,
                            url: "url"
                        )
                    ])),
                    object: "object",
                    optimizedUrl: Nullable<String>.value("optimized_url"),
                    removedByModeration: true,
                    size: Nullable<Int>.value(1),
                    uploadHeaders: Optional([
                        "upload_headers": JSONValue.object(
                            [
                                "key": JSONValue.string("value")
                            ]
                        )
                    ]),
                    uploadStatus: FileUploadStatus.pending,
                    uploadUrl: Optional(Nullable<String>.value("upload_url")),
                    url: Nullable<String>.value("url"),
                    visibility: FileVisibility.public,
                    waveformUrl: Nullable<String>.value("waveform_url"),
                    width: Nullable<Int>.value(1)
                )
            ],
            resultEvent: Nullable<AdResultEvent>.value(AdResultEvent.purchase),
            resultEventName: Nullable<String>.value("result_event_name"),
            results: Nullable<Double>.value(1.1),
            returnOnAdSpend: 1.1,
            scheduleValue: 1.1,
            schedules: 1.1,
            shares: 1.1,
            spend: 1.1,
            spendCurrency: Nullable<String>.value("spend_currency"),
            status: AdStatus.active,
            submittedApplicationValue: 1.1,
            submittedApplications: 1.1,
            title: Nullable<String>.value("title"),
            uniqueClickThroughRate: Nullable<Double>.value(1.1),
            uniqueClicks: 1.1,
            updatedAt: "updated_at",
            url: Nullable<String>.value("url"),
            urlParameters: [
                "url_parameters": JSONValue.object(
                    [
                        "key": JSONValue.string("value")
                    ]
                )
            ],
            viewedContentValue: 1.1,
            viewedContents: 1.1
        )
        let response = try await client.ads.retrieve(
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
                  "id": "ad_xxxxxxxxxxxxxx"
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = DeleteAdsResponse(
            deleted: true,
            id: "ad_xxxxxxxxxxxxxx"
        )
        let response = try await client.ads.delete(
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
        let expectedResponse = DeleteAdsResponse(
            deleted: true,
            id: "id"
        )
        let response = try await client.ads.delete(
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
                  "ad_campaign": {
                    "id": "adcamp_xxxxxxxxxxxxxx"
                  },
                  "ad_group": {
                    "id": "adcamp_xxxxxxxxxxxxxx"
                  },
                  "added_to_cart_value": 1850,
                  "added_to_carts": 74,
                  "appeal_available_at": "2026-01-01T12:00:00.000Z",
                  "call_to_action": "learn_more",
                  "click_through_rate": 0.0209,
                  "clicks": 1337,
                  "comments": 0,
                  "completed_registration_value": 95,
                  "completed_registrations": 19,
                  "contact_value": 175,
                  "contacts": 27,
                  "content_review": {
                    "blocked_by_website": false,
                    "status": "reviewed",
                    "tags": [
                      {
                        "blocking": true,
                        "locations": [
                          "creative"
                        ],
                        "message": "message",
                        "title": "title"
                      }
                    ]
                  },
                  "cost_per_added_to_cart": 6.515675675675676,
                  "cost_per_click": 0.45,
                  "cost_per_completed_registration": 25.37684210526316,
                  "cost_per_contact": 17.85777777777778,
                  "cost_per_lead": 3.984793388429752,
                  "cost_per_mille": 9.42,
                  "cost_per_purchase": 12.68842105263158,
                  "cost_per_result": 12.68842105263158,
                  "cost_per_schedule": 10.48173913043478,
                  "cost_per_submitted_application": 40.18,
                  "cost_per_unique_click": 0.48,
                  "cost_per_viewed_content": 0.2253084112149533,
                  "created_at": "2026-01-01T12:00:00.000Z",
                  "creatives": [
                    {
                      "crop": {
                        "height": 1000,
                        "width": 1000,
                        "x": 40,
                        "y": 0
                      },
                      "format": "square",
                      "id": "file_xxxxxxxxxxxxxx",
                      "language": "language",
                      "media_type": "image",
                      "source_id": "file_xxxxxxxxxxxxxx",
                      "url": "https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"
                    }
                  ],
                  "custom_conversions": 63,
                  "custom_event_counts": {
                    "booked_detail": 63
                  },
                  "custom_event_values": {
                    "booked_detail": 4820
                  },
                  "decline_note": "This promotes last year's cohort.",
                  "decline_reason": "off_brand",
                  "delivery_status": "rejected",
                  "descriptions": [
                    {
                      "language": "language",
                      "text": "Austin's mobile detailers"
                    }
                  ],
                  "frequency": 1.1,
                  "headlines": [
                    {
                      "language": "language",
                      "text": "Austin's mobile detailers"
                    }
                  ],
                  "id": "ad_xxxxxxxxxxxxxx",
                  "impressions": 51204,
                  "issues": [
                    {
                      "category": "information",
                      "id": "adiss_xxxxxxxxxxxxxx",
                      "message": "Your ad didn't pass our content review. Update it to follow our ad guidelines and resubmit.",
                      "resource_id": "ad_xxxxxxxxxxxxxx",
                      "resource_type": "ad_campaign",
                      "title": "Content review"
                    }
                  ],
                  "lead_value": 1180,
                  "leads": 121,
                  "likes": 0,
                  "link_clicks": 1071,
                  "post_url": "post_url",
                  "primary_texts": [
                    {
                      "language": "language",
                      "text": "Austin's mobile detailers"
                    }
                  ],
                  "purchase_value": 9462,
                  "purchases": 38,
                  "reach": 0,
                  "reference_files": [
                    {
                      "blurhash": "LA6bDXT$E3b:R6i+RibEIWbp%ej1",
                      "content_type": "image/png",
                      "created_at": "2026-01-01T12:00:00.000Z",
                      "duration_seconds": 1.1,
                      "filename": "coating-manual.pdf",
                      "height": 100,
                      "id": "file_xxxxxxxxxxxxxx",
                      "multipart_chunk_size": 5242880,
                      "multipart_upload_id": "upload-id",
                      "multipart_upload_urls": [
                        {
                          "part_number": 1,
                          "url": "https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf"
                        }
                      ],
                      "object": "file",
                      "optimized_url": "optimized_url",
                      "removed_by_moderation": false,
                      "size": 76,
                      "upload_headers": {
                        "key": "value"
                      },
                      "upload_status": "pending",
                      "upload_url": "https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf",
                      "url": "https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx",
                      "visibility": "public",
                      "waveform_url": "waveform_url",
                      "width": 100
                    }
                  ],
                  "result_event": "purchase",
                  "result_event_name": "booked_detail",
                  "results": 38,
                  "return_on_ad_spend": 19.62419113987058,
                  "schedule_value": 640,
                  "schedules": 46,
                  "shares": 0,
                  "spend": 482.16,
                  "spend_currency": "usd",
                  "status": "active",
                  "submitted_application_value": 300,
                  "submitted_applications": 12,
                  "title": "Hero video (Copy 1)",
                  "unique_click_through_rate": 1.1,
                  "unique_clicks": 1012,
                  "updated_at": "2026-01-01T12:00:00.000Z",
                  "url": "https://shinetime.example/ceramic-coating",
                  "url_parameters": {
                    "key": "value"
                  },
                  "viewed_content_value": 0,
                  "viewed_contents": 2140
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = Ad(
            adCampaign: AdEntityReference(
                id: "adcamp_xxxxxxxxxxxxxx"
            ),
            adGroup: AdEntityReference(
                id: "adcamp_xxxxxxxxxxxxxx"
            ),
            addedToCartValue: 1850,
            addedToCarts: 74,
            appealAvailableAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            callToAction: Nullable<AdCallToAction>.value(AdCallToAction.learnMore),
            clickThroughRate: 0.0209,
            clicks: 1337,
            comments: 0,
            completedRegistrationValue: 95,
            completedRegistrations: 19,
            contactValue: 175,
            contacts: 27,
            contentReview: AdContentReview(
                blockedByWebsite: false,
                status: AdContentReviewStatus.reviewed,
                tags: [
                    AdContentReviewTag(
                        blocking: true,
                        locations: [
                            AdContentReviewTagLocationsItem.creative
                        ],
                        message: "message",
                        title: "title"
                    )
                ]
            ),
            costPerAddedToCart: Nullable<Double>.value(6.515675675675676),
            costPerClick: 0.45,
            costPerCompletedRegistration: Nullable<Double>.value(25.37684210526316),
            costPerContact: Nullable<Double>.value(17.85777777777778),
            costPerLead: Nullable<Double>.value(3.984793388429752),
            costPerMille: 9.42,
            costPerPurchase: Nullable<Double>.value(12.68842105263158),
            costPerResult: Nullable<Double>.value(12.68842105263158),
            costPerSchedule: Nullable<Double>.value(10.48173913043478),
            costPerSubmittedApplication: Nullable<Double>.value(40.18),
            costPerUniqueClick: Nullable<Double>.value(0.48),
            costPerViewedContent: Nullable<Double>.value(0.2253084112149533),
            createdAt: "2026-01-01T12:00:00.000Z",
            creatives: [
                AdCreative(
                    crop: Nullable<AdCreativeCrop>.value(AdCreativeCrop(
                        height: 1000,
                        width: 1000,
                        x: 40,
                        y: 0
                    )),
                    format: Nullable<AdCreativeFormat>.value(AdCreativeFormat.square),
                    id: "file_xxxxxxxxxxxxxx",
                    language: Nullable<String>.value("language"),
                    mediaType: Nullable<String>.value("image"),
                    sourceId: Nullable<String>.value("file_xxxxxxxxxxxxxx"),
                    url: Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx")
                )
            ],
            customConversions: 63,
            customEventCounts: [
                "booked_detail": JSONValue.number(63)
            ],
            customEventValues: [
                "booked_detail": JSONValue.number(4820)
            ],
            declineNote: Nullable<String>.value("This promotes last year's cohort."),
            declineReason: Nullable<AdDeclineReason>.value(AdDeclineReason.offBrand),
            deliveryStatus: AdDeliveryStatus.rejected,
            descriptions: [
                AdText(
                    language: Nullable<String>.value("language"),
                    text: "Austin's mobile detailers"
                )
            ],
            frequency: Nullable<Double>.value(1.1),
            headlines: [
                AdText(
                    language: Nullable<String>.value("language"),
                    text: "Austin's mobile detailers"
                )
            ],
            id: "ad_xxxxxxxxxxxxxx",
            impressions: 51204,
            issues: [
                AdPlatformIssue(
                    category: AdPlatformIssueCategory.information,
                    id: "adiss_xxxxxxxxxxxxxx",
                    message: "Your ad didn't pass our content review. Update it to follow our ad guidelines and resubmit.",
                    resourceId: Nullable<String>.value("ad_xxxxxxxxxxxxxx"),
                    resourceType: AdPlatformIssueResourceType.adCampaign,
                    title: "Content review"
                )
            ],
            leadValue: 1180,
            leads: 121,
            likes: 0,
            linkClicks: 1071,
            postUrl: Nullable<String>.value("post_url"),
            primaryTexts: [
                AdText(
                    language: Nullable<String>.value("language"),
                    text: "Austin's mobile detailers"
                )
            ],
            purchaseValue: 9462,
            purchases: 38,
            reach: 0,
            referenceFiles: [
                File(
                    blurhash: Nullable<String>.value("LA6bDXT$E3b:R6i+RibEIWbp%ej1"),
                    contentType: Nullable<String>.value("image/png"),
                    createdAt: "2026-01-01T12:00:00.000Z",
                    durationSeconds: Nullable<Double>.value(1.1),
                    filename: Nullable<String>.value("coating-manual.pdf"),
                    height: Nullable<Int>.value(100),
                    id: "file_xxxxxxxxxxxxxx",
                    multipartChunkSize: Optional(Nullable<Int>.value(5242880)),
                    multipartUploadId: Optional(Nullable<String>.value("upload-id")),
                    multipartUploadUrls: Optional(Nullable<[FileMultipartUrl]>.value([
                        FileMultipartUrl(
                            partNumber: 1,
                            url: "https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf"
                        )
                    ])),
                    object: "file",
                    optimizedUrl: Nullable<String>.value("optimized_url"),
                    removedByModeration: false,
                    size: Nullable<Int>.value(76),
                    uploadHeaders: Optional([
                        "key": JSONValue.string("value")
                    ]),
                    uploadStatus: FileUploadStatus.pending,
                    uploadUrl: Optional(Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf")),
                    url: Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"),
                    visibility: FileVisibility.public,
                    waveformUrl: Nullable<String>.value("waveform_url"),
                    width: Nullable<Int>.value(100)
                )
            ],
            resultEvent: Nullable<AdResultEvent>.value(AdResultEvent.purchase),
            resultEventName: Nullable<String>.value("booked_detail"),
            results: Nullable<Double>.value(38),
            returnOnAdSpend: 19.62419113987058,
            scheduleValue: 640,
            schedules: 46,
            shares: 0,
            spend: 482.16,
            spendCurrency: Nullable<String>.value("usd"),
            status: AdStatus.active,
            submittedApplicationValue: 300,
            submittedApplications: 12,
            title: Nullable<String>.value("Hero video (Copy 1)"),
            uniqueClickThroughRate: Nullable<Double>.value(1.1),
            uniqueClicks: 1012,
            updatedAt: "2026-01-01T12:00:00.000Z",
            url: Nullable<String>.value("https://shinetime.example/ceramic-coating"),
            urlParameters: [
                "key": JSONValue.string("value")
            ],
            viewedContentValue: 0,
            viewedContents: 2140
        )
        let response = try await client.ads.update(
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
                  "ad_campaign": {
                    "id": "id"
                  },
                  "ad_group": {
                    "id": "id"
                  },
                  "added_to_cart_value": 1.1,
                  "added_to_carts": 1.1,
                  "appeal_available_at": "appeal_available_at",
                  "call_to_action": "learn_more",
                  "click_through_rate": 1.1,
                  "clicks": 1.1,
                  "comments": 1.1,
                  "completed_registration_value": 1.1,
                  "completed_registrations": 1.1,
                  "contact_value": 1.1,
                  "contacts": 1.1,
                  "content_review": {
                    "blocked_by_website": true,
                    "status": "reviewed",
                    "tags": [
                      {
                        "blocking": true,
                        "locations": [
                          "creative",
                          "creative"
                        ],
                        "message": "message",
                        "title": "title"
                      },
                      {
                        "blocking": true,
                        "locations": [
                          "creative",
                          "creative"
                        ],
                        "message": "message",
                        "title": "title"
                      }
                    ]
                  },
                  "cost_per_added_to_cart": 1.1,
                  "cost_per_click": 1.1,
                  "cost_per_completed_registration": 1.1,
                  "cost_per_contact": 1.1,
                  "cost_per_lead": 1.1,
                  "cost_per_mille": 1.1,
                  "cost_per_purchase": 1.1,
                  "cost_per_result": 1.1,
                  "cost_per_schedule": 1.1,
                  "cost_per_submitted_application": 1.1,
                  "cost_per_unique_click": 1.1,
                  "cost_per_viewed_content": 1.1,
                  "created_at": "created_at",
                  "creatives": [
                    {
                      "crop": {
                        "height": 1.1,
                        "width": 1.1,
                        "x": 1.1,
                        "y": 1.1
                      },
                      "format": "square",
                      "id": "id",
                      "language": "language",
                      "media_type": "media_type",
                      "source_id": "source_id",
                      "url": "url"
                    },
                    {
                      "crop": {
                        "height": 1.1,
                        "width": 1.1,
                        "x": 1.1,
                        "y": 1.1
                      },
                      "format": "square",
                      "id": "id",
                      "language": "language",
                      "media_type": "media_type",
                      "source_id": "source_id",
                      "url": "url"
                    }
                  ],
                  "custom_conversions": 1.1,
                  "custom_event_counts": {
                    "custom_event_counts": {
                      "key": "value"
                    }
                  },
                  "custom_event_values": {
                    "custom_event_values": {
                      "key": "value"
                    }
                  },
                  "decline_note": "decline_note",
                  "decline_reason": "off_brand",
                  "delivery_status": "rejected",
                  "descriptions": [
                    {
                      "language": "language",
                      "text": "text"
                    },
                    {
                      "language": "language",
                      "text": "text"
                    }
                  ],
                  "frequency": 1.1,
                  "headlines": [
                    {
                      "language": "language",
                      "text": "text"
                    },
                    {
                      "language": "language",
                      "text": "text"
                    }
                  ],
                  "id": "id",
                  "impressions": 1.1,
                  "issues": [
                    {
                      "category": "information",
                      "id": "id",
                      "message": "message",
                      "resource_id": "resource_id",
                      "resource_type": "ad_campaign",
                      "title": "title"
                    },
                    {
                      "category": "information",
                      "id": "id",
                      "message": "message",
                      "resource_id": "resource_id",
                      "resource_type": "ad_campaign",
                      "title": "title"
                    }
                  ],
                  "lead_value": 1.1,
                  "leads": 1.1,
                  "likes": 1.1,
                  "link_clicks": 1.1,
                  "post_url": "post_url",
                  "primary_texts": [
                    {
                      "language": "language",
                      "text": "text"
                    },
                    {
                      "language": "language",
                      "text": "text"
                    }
                  ],
                  "purchase_value": 1.1,
                  "purchases": 1.1,
                  "reach": 1.1,
                  "reference_files": [
                    {
                      "blurhash": "blurhash",
                      "content_type": "content_type",
                      "created_at": "created_at",
                      "duration_seconds": 1.1,
                      "filename": "filename",
                      "height": 1,
                      "id": "id",
                      "multipart_chunk_size": 1,
                      "multipart_upload_id": "multipart_upload_id",
                      "multipart_upload_urls": [
                        {
                          "part_number": 1,
                          "url": "url"
                        },
                        {
                          "part_number": 1,
                          "url": "url"
                        }
                      ],
                      "object": "object",
                      "optimized_url": "optimized_url",
                      "removed_by_moderation": true,
                      "size": 1,
                      "upload_headers": {
                        "upload_headers": {
                          "key": "value"
                        }
                      },
                      "upload_status": "pending",
                      "upload_url": "upload_url",
                      "url": "url",
                      "visibility": "public",
                      "waveform_url": "waveform_url",
                      "width": 1
                    },
                    {
                      "blurhash": "blurhash",
                      "content_type": "content_type",
                      "created_at": "created_at",
                      "duration_seconds": 1.1,
                      "filename": "filename",
                      "height": 1,
                      "id": "id",
                      "multipart_chunk_size": 1,
                      "multipart_upload_id": "multipart_upload_id",
                      "multipart_upload_urls": [
                        {
                          "part_number": 1,
                          "url": "url"
                        },
                        {
                          "part_number": 1,
                          "url": "url"
                        }
                      ],
                      "object": "object",
                      "optimized_url": "optimized_url",
                      "removed_by_moderation": true,
                      "size": 1,
                      "upload_headers": {
                        "upload_headers": {
                          "key": "value"
                        }
                      },
                      "upload_status": "pending",
                      "upload_url": "upload_url",
                      "url": "url",
                      "visibility": "public",
                      "waveform_url": "waveform_url",
                      "width": 1
                    }
                  ],
                  "result_event": "purchase",
                  "result_event_name": "result_event_name",
                  "results": 1.1,
                  "return_on_ad_spend": 1.1,
                  "schedule_value": 1.1,
                  "schedules": 1.1,
                  "shares": 1.1,
                  "spend": 1.1,
                  "spend_currency": "spend_currency",
                  "status": "active",
                  "submitted_application_value": 1.1,
                  "submitted_applications": 1.1,
                  "title": "title",
                  "unique_click_through_rate": 1.1,
                  "unique_clicks": 1.1,
                  "updated_at": "updated_at",
                  "url": "url",
                  "url_parameters": {
                    "url_parameters": {
                      "key": "value"
                    }
                  },
                  "viewed_content_value": 1.1,
                  "viewed_contents": 1.1
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = Ad(
            adCampaign: AdEntityReference(
                id: "id"
            ),
            adGroup: AdEntityReference(
                id: "id"
            ),
            addedToCartValue: 1.1,
            addedToCarts: 1.1,
            appealAvailableAt: Nullable<String>.value("appeal_available_at"),
            callToAction: Nullable<AdCallToAction>.value(AdCallToAction.learnMore),
            clickThroughRate: 1.1,
            clicks: 1.1,
            comments: 1.1,
            completedRegistrationValue: 1.1,
            completedRegistrations: 1.1,
            contactValue: 1.1,
            contacts: 1.1,
            contentReview: AdContentReview(
                blockedByWebsite: true,
                status: AdContentReviewStatus.reviewed,
                tags: [
                    AdContentReviewTag(
                        blocking: true,
                        locations: [
                            AdContentReviewTagLocationsItem.creative,
                            AdContentReviewTagLocationsItem.creative
                        ],
                        message: "message",
                        title: "title"
                    ),
                    AdContentReviewTag(
                        blocking: true,
                        locations: [
                            AdContentReviewTagLocationsItem.creative,
                            AdContentReviewTagLocationsItem.creative
                        ],
                        message: "message",
                        title: "title"
                    )
                ]
            ),
            costPerAddedToCart: Nullable<Double>.value(1.1),
            costPerClick: 1.1,
            costPerCompletedRegistration: Nullable<Double>.value(1.1),
            costPerContact: Nullable<Double>.value(1.1),
            costPerLead: Nullable<Double>.value(1.1),
            costPerMille: 1.1,
            costPerPurchase: Nullable<Double>.value(1.1),
            costPerResult: Nullable<Double>.value(1.1),
            costPerSchedule: Nullable<Double>.value(1.1),
            costPerSubmittedApplication: Nullable<Double>.value(1.1),
            costPerUniqueClick: Nullable<Double>.value(1.1),
            costPerViewedContent: Nullable<Double>.value(1.1),
            createdAt: "created_at",
            creatives: [
                AdCreative(
                    crop: Nullable<AdCreativeCrop>.value(AdCreativeCrop(
                        height: 1.1,
                        width: 1.1,
                        x: 1.1,
                        y: 1.1
                    )),
                    format: Nullable<AdCreativeFormat>.value(AdCreativeFormat.square),
                    id: "id",
                    language: Nullable<String>.value("language"),
                    mediaType: Nullable<String>.value("media_type"),
                    sourceId: Nullable<String>.value("source_id"),
                    url: Nullable<String>.value("url")
                ),
                AdCreative(
                    crop: Nullable<AdCreativeCrop>.value(AdCreativeCrop(
                        height: 1.1,
                        width: 1.1,
                        x: 1.1,
                        y: 1.1
                    )),
                    format: Nullable<AdCreativeFormat>.value(AdCreativeFormat.square),
                    id: "id",
                    language: Nullable<String>.value("language"),
                    mediaType: Nullable<String>.value("media_type"),
                    sourceId: Nullable<String>.value("source_id"),
                    url: Nullable<String>.value("url")
                )
            ],
            customConversions: 1.1,
            customEventCounts: [
                "custom_event_counts": JSONValue.object(
                    [
                        "key": JSONValue.string("value")
                    ]
                )
            ],
            customEventValues: [
                "custom_event_values": JSONValue.object(
                    [
                        "key": JSONValue.string("value")
                    ]
                )
            ],
            declineNote: Nullable<String>.value("decline_note"),
            declineReason: Nullable<AdDeclineReason>.value(AdDeclineReason.offBrand),
            deliveryStatus: AdDeliveryStatus.rejected,
            descriptions: [
                AdText(
                    language: Nullable<String>.value("language"),
                    text: "text"
                ),
                AdText(
                    language: Nullable<String>.value("language"),
                    text: "text"
                )
            ],
            frequency: Nullable<Double>.value(1.1),
            headlines: [
                AdText(
                    language: Nullable<String>.value("language"),
                    text: "text"
                ),
                AdText(
                    language: Nullable<String>.value("language"),
                    text: "text"
                )
            ],
            id: "id",
            impressions: 1.1,
            issues: [
                AdPlatformIssue(
                    category: AdPlatformIssueCategory.information,
                    id: "id",
                    message: "message",
                    resourceId: Nullable<String>.value("resource_id"),
                    resourceType: AdPlatformIssueResourceType.adCampaign,
                    title: "title"
                ),
                AdPlatformIssue(
                    category: AdPlatformIssueCategory.information,
                    id: "id",
                    message: "message",
                    resourceId: Nullable<String>.value("resource_id"),
                    resourceType: AdPlatformIssueResourceType.adCampaign,
                    title: "title"
                )
            ],
            leadValue: 1.1,
            leads: 1.1,
            likes: 1.1,
            linkClicks: 1.1,
            postUrl: Nullable<String>.value("post_url"),
            primaryTexts: [
                AdText(
                    language: Nullable<String>.value("language"),
                    text: "text"
                ),
                AdText(
                    language: Nullable<String>.value("language"),
                    text: "text"
                )
            ],
            purchaseValue: 1.1,
            purchases: 1.1,
            reach: 1.1,
            referenceFiles: [
                File(
                    blurhash: Nullable<String>.value("blurhash"),
                    contentType: Nullable<String>.value("content_type"),
                    createdAt: "created_at",
                    durationSeconds: Nullable<Double>.value(1.1),
                    filename: Nullable<String>.value("filename"),
                    height: Nullable<Int>.value(1),
                    id: "id",
                    multipartChunkSize: Optional(Nullable<Int>.value(1)),
                    multipartUploadId: Optional(Nullable<String>.value("multipart_upload_id")),
                    multipartUploadUrls: Optional(Nullable<[FileMultipartUrl]>.value([
                        FileMultipartUrl(
                            partNumber: 1,
                            url: "url"
                        ),
                        FileMultipartUrl(
                            partNumber: 1,
                            url: "url"
                        )
                    ])),
                    object: "object",
                    optimizedUrl: Nullable<String>.value("optimized_url"),
                    removedByModeration: true,
                    size: Nullable<Int>.value(1),
                    uploadHeaders: Optional([
                        "upload_headers": JSONValue.object(
                            [
                                "key": JSONValue.string("value")
                            ]
                        )
                    ]),
                    uploadStatus: FileUploadStatus.pending,
                    uploadUrl: Optional(Nullable<String>.value("upload_url")),
                    url: Nullable<String>.value("url"),
                    visibility: FileVisibility.public,
                    waveformUrl: Nullable<String>.value("waveform_url"),
                    width: Nullable<Int>.value(1)
                ),
                File(
                    blurhash: Nullable<String>.value("blurhash"),
                    contentType: Nullable<String>.value("content_type"),
                    createdAt: "created_at",
                    durationSeconds: Nullable<Double>.value(1.1),
                    filename: Nullable<String>.value("filename"),
                    height: Nullable<Int>.value(1),
                    id: "id",
                    multipartChunkSize: Optional(Nullable<Int>.value(1)),
                    multipartUploadId: Optional(Nullable<String>.value("multipart_upload_id")),
                    multipartUploadUrls: Optional(Nullable<[FileMultipartUrl]>.value([
                        FileMultipartUrl(
                            partNumber: 1,
                            url: "url"
                        ),
                        FileMultipartUrl(
                            partNumber: 1,
                            url: "url"
                        )
                    ])),
                    object: "object",
                    optimizedUrl: Nullable<String>.value("optimized_url"),
                    removedByModeration: true,
                    size: Nullable<Int>.value(1),
                    uploadHeaders: Optional([
                        "upload_headers": JSONValue.object(
                            [
                                "key": JSONValue.string("value")
                            ]
                        )
                    ]),
                    uploadStatus: FileUploadStatus.pending,
                    uploadUrl: Optional(Nullable<String>.value("upload_url")),
                    url: Nullable<String>.value("url"),
                    visibility: FileVisibility.public,
                    waveformUrl: Nullable<String>.value("waveform_url"),
                    width: Nullable<Int>.value(1)
                )
            ],
            resultEvent: Nullable<AdResultEvent>.value(AdResultEvent.purchase),
            resultEventName: Nullable<String>.value("result_event_name"),
            results: Nullable<Double>.value(1.1),
            returnOnAdSpend: 1.1,
            scheduleValue: 1.1,
            schedules: 1.1,
            shares: 1.1,
            spend: 1.1,
            spendCurrency: Nullable<String>.value("spend_currency"),
            status: AdStatus.active,
            submittedApplicationValue: 1.1,
            submittedApplications: 1.1,
            title: Nullable<String>.value("title"),
            uniqueClickThroughRate: Nullable<Double>.value(1.1),
            uniqueClicks: 1.1,
            updatedAt: "updated_at",
            url: Nullable<String>.value("url"),
            urlParameters: [
                "url_parameters": JSONValue.object(
                    [
                        "key": JSONValue.string("value")
                    ]
                )
            ],
            viewedContentValue: 1.1,
            viewedContents: 1.1
        )
        let response = try await client.ads.update(
            id: "id",
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func appeal1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "ad_campaign": {
                    "id": "adcamp_xxxxxxxxxxxxxx"
                  },
                  "ad_group": {
                    "id": "adcamp_xxxxxxxxxxxxxx"
                  },
                  "added_to_cart_value": 1850,
                  "added_to_carts": 74,
                  "appeal_available_at": "2026-01-01T12:00:00.000Z",
                  "call_to_action": "learn_more",
                  "click_through_rate": 0.0209,
                  "clicks": 1337,
                  "comments": 0,
                  "completed_registration_value": 95,
                  "completed_registrations": 19,
                  "contact_value": 175,
                  "contacts": 27,
                  "content_review": {
                    "blocked_by_website": false,
                    "status": "reviewed",
                    "tags": [
                      {
                        "blocking": true,
                        "locations": [
                          "creative"
                        ],
                        "message": "message",
                        "title": "title"
                      }
                    ]
                  },
                  "cost_per_added_to_cart": 6.515675675675676,
                  "cost_per_click": 0.45,
                  "cost_per_completed_registration": 25.37684210526316,
                  "cost_per_contact": 17.85777777777778,
                  "cost_per_lead": 3.984793388429752,
                  "cost_per_mille": 9.42,
                  "cost_per_purchase": 12.68842105263158,
                  "cost_per_result": 12.68842105263158,
                  "cost_per_schedule": 10.48173913043478,
                  "cost_per_submitted_application": 40.18,
                  "cost_per_unique_click": 0.48,
                  "cost_per_viewed_content": 0.2253084112149533,
                  "created_at": "2026-01-01T12:00:00.000Z",
                  "creatives": [
                    {
                      "crop": {
                        "height": 1000,
                        "width": 1000,
                        "x": 40,
                        "y": 0
                      },
                      "format": "square",
                      "id": "file_xxxxxxxxxxxxxx",
                      "language": "language",
                      "media_type": "image",
                      "source_id": "file_xxxxxxxxxxxxxx",
                      "url": "https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"
                    }
                  ],
                  "custom_conversions": 63,
                  "custom_event_counts": {
                    "booked_detail": 63
                  },
                  "custom_event_values": {
                    "booked_detail": 4820
                  },
                  "decline_note": "This promotes last year's cohort.",
                  "decline_reason": "off_brand",
                  "delivery_status": "rejected",
                  "descriptions": [
                    {
                      "language": "language",
                      "text": "Austin's mobile detailers"
                    }
                  ],
                  "frequency": 1.1,
                  "headlines": [
                    {
                      "language": "language",
                      "text": "Austin's mobile detailers"
                    }
                  ],
                  "id": "ad_xxxxxxxxxxxxxx",
                  "impressions": 51204,
                  "issues": [
                    {
                      "category": "information",
                      "id": "adiss_xxxxxxxxxxxxxx",
                      "message": "Your ad didn't pass our content review. Update it to follow our ad guidelines and resubmit.",
                      "resource_id": "ad_xxxxxxxxxxxxxx",
                      "resource_type": "ad_campaign",
                      "title": "Content review"
                    }
                  ],
                  "lead_value": 1180,
                  "leads": 121,
                  "likes": 0,
                  "link_clicks": 1071,
                  "post_url": "post_url",
                  "primary_texts": [
                    {
                      "language": "language",
                      "text": "Austin's mobile detailers"
                    }
                  ],
                  "purchase_value": 9462,
                  "purchases": 38,
                  "reach": 0,
                  "reference_files": [
                    {
                      "blurhash": "LA6bDXT$E3b:R6i+RibEIWbp%ej1",
                      "content_type": "image/png",
                      "created_at": "2026-01-01T12:00:00.000Z",
                      "duration_seconds": 1.1,
                      "filename": "coating-manual.pdf",
                      "height": 100,
                      "id": "file_xxxxxxxxxxxxxx",
                      "multipart_chunk_size": 5242880,
                      "multipart_upload_id": "upload-id",
                      "multipart_upload_urls": [
                        {
                          "part_number": 1,
                          "url": "https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf"
                        }
                      ],
                      "object": "file",
                      "optimized_url": "optimized_url",
                      "removed_by_moderation": false,
                      "size": 76,
                      "upload_headers": {
                        "key": "value"
                      },
                      "upload_status": "pending",
                      "upload_url": "https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf",
                      "url": "https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx",
                      "visibility": "public",
                      "waveform_url": "waveform_url",
                      "width": 100
                    }
                  ],
                  "result_event": "purchase",
                  "result_event_name": "booked_detail",
                  "results": 38,
                  "return_on_ad_spend": 19.62419113987058,
                  "schedule_value": 640,
                  "schedules": 46,
                  "shares": 0,
                  "spend": 482.16,
                  "spend_currency": "usd",
                  "status": "active",
                  "submitted_application_value": 300,
                  "submitted_applications": 12,
                  "title": "Hero video (Copy 1)",
                  "unique_click_through_rate": 1.1,
                  "unique_clicks": 1012,
                  "updated_at": "2026-01-01T12:00:00.000Z",
                  "url": "https://shinetime.example/ceramic-coating",
                  "url_parameters": {
                    "key": "value"
                  },
                  "viewed_content_value": 0,
                  "viewed_contents": 2140
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = Ad(
            adCampaign: AdEntityReference(
                id: "adcamp_xxxxxxxxxxxxxx"
            ),
            adGroup: AdEntityReference(
                id: "adcamp_xxxxxxxxxxxxxx"
            ),
            addedToCartValue: 1850,
            addedToCarts: 74,
            appealAvailableAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            callToAction: Nullable<AdCallToAction>.value(AdCallToAction.learnMore),
            clickThroughRate: 0.0209,
            clicks: 1337,
            comments: 0,
            completedRegistrationValue: 95,
            completedRegistrations: 19,
            contactValue: 175,
            contacts: 27,
            contentReview: AdContentReview(
                blockedByWebsite: false,
                status: AdContentReviewStatus.reviewed,
                tags: [
                    AdContentReviewTag(
                        blocking: true,
                        locations: [
                            AdContentReviewTagLocationsItem.creative
                        ],
                        message: "message",
                        title: "title"
                    )
                ]
            ),
            costPerAddedToCart: Nullable<Double>.value(6.515675675675676),
            costPerClick: 0.45,
            costPerCompletedRegistration: Nullable<Double>.value(25.37684210526316),
            costPerContact: Nullable<Double>.value(17.85777777777778),
            costPerLead: Nullable<Double>.value(3.984793388429752),
            costPerMille: 9.42,
            costPerPurchase: Nullable<Double>.value(12.68842105263158),
            costPerResult: Nullable<Double>.value(12.68842105263158),
            costPerSchedule: Nullable<Double>.value(10.48173913043478),
            costPerSubmittedApplication: Nullable<Double>.value(40.18),
            costPerUniqueClick: Nullable<Double>.value(0.48),
            costPerViewedContent: Nullable<Double>.value(0.2253084112149533),
            createdAt: "2026-01-01T12:00:00.000Z",
            creatives: [
                AdCreative(
                    crop: Nullable<AdCreativeCrop>.value(AdCreativeCrop(
                        height: 1000,
                        width: 1000,
                        x: 40,
                        y: 0
                    )),
                    format: Nullable<AdCreativeFormat>.value(AdCreativeFormat.square),
                    id: "file_xxxxxxxxxxxxxx",
                    language: Nullable<String>.value("language"),
                    mediaType: Nullable<String>.value("image"),
                    sourceId: Nullable<String>.value("file_xxxxxxxxxxxxxx"),
                    url: Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx")
                )
            ],
            customConversions: 63,
            customEventCounts: [
                "booked_detail": JSONValue.number(63)
            ],
            customEventValues: [
                "booked_detail": JSONValue.number(4820)
            ],
            declineNote: Nullable<String>.value("This promotes last year's cohort."),
            declineReason: Nullable<AdDeclineReason>.value(AdDeclineReason.offBrand),
            deliveryStatus: AdDeliveryStatus.rejected,
            descriptions: [
                AdText(
                    language: Nullable<String>.value("language"),
                    text: "Austin's mobile detailers"
                )
            ],
            frequency: Nullable<Double>.value(1.1),
            headlines: [
                AdText(
                    language: Nullable<String>.value("language"),
                    text: "Austin's mobile detailers"
                )
            ],
            id: "ad_xxxxxxxxxxxxxx",
            impressions: 51204,
            issues: [
                AdPlatformIssue(
                    category: AdPlatformIssueCategory.information,
                    id: "adiss_xxxxxxxxxxxxxx",
                    message: "Your ad didn't pass our content review. Update it to follow our ad guidelines and resubmit.",
                    resourceId: Nullable<String>.value("ad_xxxxxxxxxxxxxx"),
                    resourceType: AdPlatformIssueResourceType.adCampaign,
                    title: "Content review"
                )
            ],
            leadValue: 1180,
            leads: 121,
            likes: 0,
            linkClicks: 1071,
            postUrl: Nullable<String>.value("post_url"),
            primaryTexts: [
                AdText(
                    language: Nullable<String>.value("language"),
                    text: "Austin's mobile detailers"
                )
            ],
            purchaseValue: 9462,
            purchases: 38,
            reach: 0,
            referenceFiles: [
                File(
                    blurhash: Nullable<String>.value("LA6bDXT$E3b:R6i+RibEIWbp%ej1"),
                    contentType: Nullable<String>.value("image/png"),
                    createdAt: "2026-01-01T12:00:00.000Z",
                    durationSeconds: Nullable<Double>.value(1.1),
                    filename: Nullable<String>.value("coating-manual.pdf"),
                    height: Nullable<Int>.value(100),
                    id: "file_xxxxxxxxxxxxxx",
                    multipartChunkSize: Optional(Nullable<Int>.value(5242880)),
                    multipartUploadId: Optional(Nullable<String>.value("upload-id")),
                    multipartUploadUrls: Optional(Nullable<[FileMultipartUrl]>.value([
                        FileMultipartUrl(
                            partNumber: 1,
                            url: "https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf"
                        )
                    ])),
                    object: "file",
                    optimizedUrl: Nullable<String>.value("optimized_url"),
                    removedByModeration: false,
                    size: Nullable<Int>.value(76),
                    uploadHeaders: Optional([
                        "key": JSONValue.string("value")
                    ]),
                    uploadStatus: FileUploadStatus.pending,
                    uploadUrl: Optional(Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf")),
                    url: Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"),
                    visibility: FileVisibility.public,
                    waveformUrl: Nullable<String>.value("waveform_url"),
                    width: Nullable<Int>.value(100)
                )
            ],
            resultEvent: Nullable<AdResultEvent>.value(AdResultEvent.purchase),
            resultEventName: Nullable<String>.value("booked_detail"),
            results: Nullable<Double>.value(38),
            returnOnAdSpend: 19.62419113987058,
            scheduleValue: 640,
            schedules: 46,
            shares: 0,
            spend: 482.16,
            spendCurrency: Nullable<String>.value("usd"),
            status: AdStatus.active,
            submittedApplicationValue: 300,
            submittedApplications: 12,
            title: Nullable<String>.value("Hero video (Copy 1)"),
            uniqueClickThroughRate: Nullable<Double>.value(1.1),
            uniqueClicks: 1012,
            updatedAt: "2026-01-01T12:00:00.000Z",
            url: Nullable<String>.value("https://shinetime.example/ceramic-coating"),
            urlParameters: [
                "key": JSONValue.string("value")
            ],
            viewedContentValue: 0,
            viewedContents: 2140
        )
        let response = try await client.ads.appeal(
            id: "id",
            request: .init(type: .website),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func appeal2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "ad_campaign": {
                    "id": "id"
                  },
                  "ad_group": {
                    "id": "id"
                  },
                  "added_to_cart_value": 1.1,
                  "added_to_carts": 1.1,
                  "appeal_available_at": "appeal_available_at",
                  "call_to_action": "learn_more",
                  "click_through_rate": 1.1,
                  "clicks": 1.1,
                  "comments": 1.1,
                  "completed_registration_value": 1.1,
                  "completed_registrations": 1.1,
                  "contact_value": 1.1,
                  "contacts": 1.1,
                  "content_review": {
                    "blocked_by_website": true,
                    "status": "reviewed",
                    "tags": [
                      {
                        "blocking": true,
                        "locations": [
                          "creative",
                          "creative"
                        ],
                        "message": "message",
                        "title": "title"
                      },
                      {
                        "blocking": true,
                        "locations": [
                          "creative",
                          "creative"
                        ],
                        "message": "message",
                        "title": "title"
                      }
                    ]
                  },
                  "cost_per_added_to_cart": 1.1,
                  "cost_per_click": 1.1,
                  "cost_per_completed_registration": 1.1,
                  "cost_per_contact": 1.1,
                  "cost_per_lead": 1.1,
                  "cost_per_mille": 1.1,
                  "cost_per_purchase": 1.1,
                  "cost_per_result": 1.1,
                  "cost_per_schedule": 1.1,
                  "cost_per_submitted_application": 1.1,
                  "cost_per_unique_click": 1.1,
                  "cost_per_viewed_content": 1.1,
                  "created_at": "created_at",
                  "creatives": [
                    {
                      "crop": {
                        "height": 1.1,
                        "width": 1.1,
                        "x": 1.1,
                        "y": 1.1
                      },
                      "format": "square",
                      "id": "id",
                      "language": "language",
                      "media_type": "media_type",
                      "source_id": "source_id",
                      "url": "url"
                    },
                    {
                      "crop": {
                        "height": 1.1,
                        "width": 1.1,
                        "x": 1.1,
                        "y": 1.1
                      },
                      "format": "square",
                      "id": "id",
                      "language": "language",
                      "media_type": "media_type",
                      "source_id": "source_id",
                      "url": "url"
                    }
                  ],
                  "custom_conversions": 1.1,
                  "custom_event_counts": {
                    "custom_event_counts": {
                      "key": "value"
                    }
                  },
                  "custom_event_values": {
                    "custom_event_values": {
                      "key": "value"
                    }
                  },
                  "decline_note": "decline_note",
                  "decline_reason": "off_brand",
                  "delivery_status": "rejected",
                  "descriptions": [
                    {
                      "language": "language",
                      "text": "text"
                    },
                    {
                      "language": "language",
                      "text": "text"
                    }
                  ],
                  "frequency": 1.1,
                  "headlines": [
                    {
                      "language": "language",
                      "text": "text"
                    },
                    {
                      "language": "language",
                      "text": "text"
                    }
                  ],
                  "id": "id",
                  "impressions": 1.1,
                  "issues": [
                    {
                      "category": "information",
                      "id": "id",
                      "message": "message",
                      "resource_id": "resource_id",
                      "resource_type": "ad_campaign",
                      "title": "title"
                    },
                    {
                      "category": "information",
                      "id": "id",
                      "message": "message",
                      "resource_id": "resource_id",
                      "resource_type": "ad_campaign",
                      "title": "title"
                    }
                  ],
                  "lead_value": 1.1,
                  "leads": 1.1,
                  "likes": 1.1,
                  "link_clicks": 1.1,
                  "post_url": "post_url",
                  "primary_texts": [
                    {
                      "language": "language",
                      "text": "text"
                    },
                    {
                      "language": "language",
                      "text": "text"
                    }
                  ],
                  "purchase_value": 1.1,
                  "purchases": 1.1,
                  "reach": 1.1,
                  "reference_files": [
                    {
                      "blurhash": "blurhash",
                      "content_type": "content_type",
                      "created_at": "created_at",
                      "duration_seconds": 1.1,
                      "filename": "filename",
                      "height": 1,
                      "id": "id",
                      "multipart_chunk_size": 1,
                      "multipart_upload_id": "multipart_upload_id",
                      "multipart_upload_urls": [
                        {
                          "part_number": 1,
                          "url": "url"
                        },
                        {
                          "part_number": 1,
                          "url": "url"
                        }
                      ],
                      "object": "object",
                      "optimized_url": "optimized_url",
                      "removed_by_moderation": true,
                      "size": 1,
                      "upload_headers": {
                        "upload_headers": {
                          "key": "value"
                        }
                      },
                      "upload_status": "pending",
                      "upload_url": "upload_url",
                      "url": "url",
                      "visibility": "public",
                      "waveform_url": "waveform_url",
                      "width": 1
                    },
                    {
                      "blurhash": "blurhash",
                      "content_type": "content_type",
                      "created_at": "created_at",
                      "duration_seconds": 1.1,
                      "filename": "filename",
                      "height": 1,
                      "id": "id",
                      "multipart_chunk_size": 1,
                      "multipart_upload_id": "multipart_upload_id",
                      "multipart_upload_urls": [
                        {
                          "part_number": 1,
                          "url": "url"
                        },
                        {
                          "part_number": 1,
                          "url": "url"
                        }
                      ],
                      "object": "object",
                      "optimized_url": "optimized_url",
                      "removed_by_moderation": true,
                      "size": 1,
                      "upload_headers": {
                        "upload_headers": {
                          "key": "value"
                        }
                      },
                      "upload_status": "pending",
                      "upload_url": "upload_url",
                      "url": "url",
                      "visibility": "public",
                      "waveform_url": "waveform_url",
                      "width": 1
                    }
                  ],
                  "result_event": "purchase",
                  "result_event_name": "result_event_name",
                  "results": 1.1,
                  "return_on_ad_spend": 1.1,
                  "schedule_value": 1.1,
                  "schedules": 1.1,
                  "shares": 1.1,
                  "spend": 1.1,
                  "spend_currency": "spend_currency",
                  "status": "active",
                  "submitted_application_value": 1.1,
                  "submitted_applications": 1.1,
                  "title": "title",
                  "unique_click_through_rate": 1.1,
                  "unique_clicks": 1.1,
                  "updated_at": "updated_at",
                  "url": "url",
                  "url_parameters": {
                    "url_parameters": {
                      "key": "value"
                    }
                  },
                  "viewed_content_value": 1.1,
                  "viewed_contents": 1.1
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = Ad(
            adCampaign: AdEntityReference(
                id: "id"
            ),
            adGroup: AdEntityReference(
                id: "id"
            ),
            addedToCartValue: 1.1,
            addedToCarts: 1.1,
            appealAvailableAt: Nullable<String>.value("appeal_available_at"),
            callToAction: Nullable<AdCallToAction>.value(AdCallToAction.learnMore),
            clickThroughRate: 1.1,
            clicks: 1.1,
            comments: 1.1,
            completedRegistrationValue: 1.1,
            completedRegistrations: 1.1,
            contactValue: 1.1,
            contacts: 1.1,
            contentReview: AdContentReview(
                blockedByWebsite: true,
                status: AdContentReviewStatus.reviewed,
                tags: [
                    AdContentReviewTag(
                        blocking: true,
                        locations: [
                            AdContentReviewTagLocationsItem.creative,
                            AdContentReviewTagLocationsItem.creative
                        ],
                        message: "message",
                        title: "title"
                    ),
                    AdContentReviewTag(
                        blocking: true,
                        locations: [
                            AdContentReviewTagLocationsItem.creative,
                            AdContentReviewTagLocationsItem.creative
                        ],
                        message: "message",
                        title: "title"
                    )
                ]
            ),
            costPerAddedToCart: Nullable<Double>.value(1.1),
            costPerClick: 1.1,
            costPerCompletedRegistration: Nullable<Double>.value(1.1),
            costPerContact: Nullable<Double>.value(1.1),
            costPerLead: Nullable<Double>.value(1.1),
            costPerMille: 1.1,
            costPerPurchase: Nullable<Double>.value(1.1),
            costPerResult: Nullable<Double>.value(1.1),
            costPerSchedule: Nullable<Double>.value(1.1),
            costPerSubmittedApplication: Nullable<Double>.value(1.1),
            costPerUniqueClick: Nullable<Double>.value(1.1),
            costPerViewedContent: Nullable<Double>.value(1.1),
            createdAt: "created_at",
            creatives: [
                AdCreative(
                    crop: Nullable<AdCreativeCrop>.value(AdCreativeCrop(
                        height: 1.1,
                        width: 1.1,
                        x: 1.1,
                        y: 1.1
                    )),
                    format: Nullable<AdCreativeFormat>.value(AdCreativeFormat.square),
                    id: "id",
                    language: Nullable<String>.value("language"),
                    mediaType: Nullable<String>.value("media_type"),
                    sourceId: Nullable<String>.value("source_id"),
                    url: Nullable<String>.value("url")
                ),
                AdCreative(
                    crop: Nullable<AdCreativeCrop>.value(AdCreativeCrop(
                        height: 1.1,
                        width: 1.1,
                        x: 1.1,
                        y: 1.1
                    )),
                    format: Nullable<AdCreativeFormat>.value(AdCreativeFormat.square),
                    id: "id",
                    language: Nullable<String>.value("language"),
                    mediaType: Nullable<String>.value("media_type"),
                    sourceId: Nullable<String>.value("source_id"),
                    url: Nullable<String>.value("url")
                )
            ],
            customConversions: 1.1,
            customEventCounts: [
                "custom_event_counts": JSONValue.object(
                    [
                        "key": JSONValue.string("value")
                    ]
                )
            ],
            customEventValues: [
                "custom_event_values": JSONValue.object(
                    [
                        "key": JSONValue.string("value")
                    ]
                )
            ],
            declineNote: Nullable<String>.value("decline_note"),
            declineReason: Nullable<AdDeclineReason>.value(AdDeclineReason.offBrand),
            deliveryStatus: AdDeliveryStatus.rejected,
            descriptions: [
                AdText(
                    language: Nullable<String>.value("language"),
                    text: "text"
                ),
                AdText(
                    language: Nullable<String>.value("language"),
                    text: "text"
                )
            ],
            frequency: Nullable<Double>.value(1.1),
            headlines: [
                AdText(
                    language: Nullable<String>.value("language"),
                    text: "text"
                ),
                AdText(
                    language: Nullable<String>.value("language"),
                    text: "text"
                )
            ],
            id: "id",
            impressions: 1.1,
            issues: [
                AdPlatformIssue(
                    category: AdPlatformIssueCategory.information,
                    id: "id",
                    message: "message",
                    resourceId: Nullable<String>.value("resource_id"),
                    resourceType: AdPlatformIssueResourceType.adCampaign,
                    title: "title"
                ),
                AdPlatformIssue(
                    category: AdPlatformIssueCategory.information,
                    id: "id",
                    message: "message",
                    resourceId: Nullable<String>.value("resource_id"),
                    resourceType: AdPlatformIssueResourceType.adCampaign,
                    title: "title"
                )
            ],
            leadValue: 1.1,
            leads: 1.1,
            likes: 1.1,
            linkClicks: 1.1,
            postUrl: Nullable<String>.value("post_url"),
            primaryTexts: [
                AdText(
                    language: Nullable<String>.value("language"),
                    text: "text"
                ),
                AdText(
                    language: Nullable<String>.value("language"),
                    text: "text"
                )
            ],
            purchaseValue: 1.1,
            purchases: 1.1,
            reach: 1.1,
            referenceFiles: [
                File(
                    blurhash: Nullable<String>.value("blurhash"),
                    contentType: Nullable<String>.value("content_type"),
                    createdAt: "created_at",
                    durationSeconds: Nullable<Double>.value(1.1),
                    filename: Nullable<String>.value("filename"),
                    height: Nullable<Int>.value(1),
                    id: "id",
                    multipartChunkSize: Optional(Nullable<Int>.value(1)),
                    multipartUploadId: Optional(Nullable<String>.value("multipart_upload_id")),
                    multipartUploadUrls: Optional(Nullable<[FileMultipartUrl]>.value([
                        FileMultipartUrl(
                            partNumber: 1,
                            url: "url"
                        ),
                        FileMultipartUrl(
                            partNumber: 1,
                            url: "url"
                        )
                    ])),
                    object: "object",
                    optimizedUrl: Nullable<String>.value("optimized_url"),
                    removedByModeration: true,
                    size: Nullable<Int>.value(1),
                    uploadHeaders: Optional([
                        "upload_headers": JSONValue.object(
                            [
                                "key": JSONValue.string("value")
                            ]
                        )
                    ]),
                    uploadStatus: FileUploadStatus.pending,
                    uploadUrl: Optional(Nullable<String>.value("upload_url")),
                    url: Nullable<String>.value("url"),
                    visibility: FileVisibility.public,
                    waveformUrl: Nullable<String>.value("waveform_url"),
                    width: Nullable<Int>.value(1)
                ),
                File(
                    blurhash: Nullable<String>.value("blurhash"),
                    contentType: Nullable<String>.value("content_type"),
                    createdAt: "created_at",
                    durationSeconds: Nullable<Double>.value(1.1),
                    filename: Nullable<String>.value("filename"),
                    height: Nullable<Int>.value(1),
                    id: "id",
                    multipartChunkSize: Optional(Nullable<Int>.value(1)),
                    multipartUploadId: Optional(Nullable<String>.value("multipart_upload_id")),
                    multipartUploadUrls: Optional(Nullable<[FileMultipartUrl]>.value([
                        FileMultipartUrl(
                            partNumber: 1,
                            url: "url"
                        ),
                        FileMultipartUrl(
                            partNumber: 1,
                            url: "url"
                        )
                    ])),
                    object: "object",
                    optimizedUrl: Nullable<String>.value("optimized_url"),
                    removedByModeration: true,
                    size: Nullable<Int>.value(1),
                    uploadHeaders: Optional([
                        "upload_headers": JSONValue.object(
                            [
                                "key": JSONValue.string("value")
                            ]
                        )
                    ]),
                    uploadStatus: FileUploadStatus.pending,
                    uploadUrl: Optional(Nullable<String>.value("upload_url")),
                    url: Nullable<String>.value("url"),
                    visibility: FileVisibility.public,
                    waveformUrl: Nullable<String>.value("waveform_url"),
                    width: Nullable<Int>.value(1)
                )
            ],
            resultEvent: Nullable<AdResultEvent>.value(AdResultEvent.purchase),
            resultEventName: Nullable<String>.value("result_event_name"),
            results: Nullable<Double>.value(1.1),
            returnOnAdSpend: 1.1,
            scheduleValue: 1.1,
            schedules: 1.1,
            shares: 1.1,
            spend: 1.1,
            spendCurrency: Nullable<String>.value("spend_currency"),
            status: AdStatus.active,
            submittedApplicationValue: 1.1,
            submittedApplications: 1.1,
            title: Nullable<String>.value("title"),
            uniqueClickThroughRate: Nullable<Double>.value(1.1),
            uniqueClicks: 1.1,
            updatedAt: "updated_at",
            url: Nullable<String>.value("url"),
            urlParameters: [
                "url_parameters": JSONValue.object(
                    [
                        "key": JSONValue.string("value")
                    ]
                )
            ],
            viewedContentValue: 1.1,
            viewedContents: 1.1
        )
        let response = try await client.ads.appeal(
            id: "id",
            request: .init(type: .website),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func approve1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "ad_campaign": {
                    "id": "adcamp_xxxxxxxxxxxxxx"
                  },
                  "ad_group": {
                    "id": "adcamp_xxxxxxxxxxxxxx"
                  },
                  "added_to_cart_value": 1850,
                  "added_to_carts": 74,
                  "appeal_available_at": "2026-01-01T12:00:00.000Z",
                  "call_to_action": "learn_more",
                  "click_through_rate": 0.0209,
                  "clicks": 1337,
                  "comments": 0,
                  "completed_registration_value": 95,
                  "completed_registrations": 19,
                  "contact_value": 175,
                  "contacts": 27,
                  "content_review": {
                    "blocked_by_website": false,
                    "status": "reviewed",
                    "tags": [
                      {
                        "blocking": true,
                        "locations": [
                          "creative"
                        ],
                        "message": "message",
                        "title": "title"
                      }
                    ]
                  },
                  "cost_per_added_to_cart": 6.515675675675676,
                  "cost_per_click": 0.45,
                  "cost_per_completed_registration": 25.37684210526316,
                  "cost_per_contact": 17.85777777777778,
                  "cost_per_lead": 3.984793388429752,
                  "cost_per_mille": 9.42,
                  "cost_per_purchase": 12.68842105263158,
                  "cost_per_result": 12.68842105263158,
                  "cost_per_schedule": 10.48173913043478,
                  "cost_per_submitted_application": 40.18,
                  "cost_per_unique_click": 0.48,
                  "cost_per_viewed_content": 0.2253084112149533,
                  "created_at": "2026-01-01T12:00:00.000Z",
                  "creatives": [
                    {
                      "crop": {
                        "height": 1000,
                        "width": 1000,
                        "x": 40,
                        "y": 0
                      },
                      "format": "square",
                      "id": "file_xxxxxxxxxxxxxx",
                      "language": "language",
                      "media_type": "image",
                      "source_id": "file_xxxxxxxxxxxxxx",
                      "url": "https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"
                    }
                  ],
                  "custom_conversions": 63,
                  "custom_event_counts": {
                    "booked_detail": 63
                  },
                  "custom_event_values": {
                    "booked_detail": 4820
                  },
                  "decline_note": "This promotes last year's cohort.",
                  "decline_reason": "off_brand",
                  "delivery_status": "rejected",
                  "descriptions": [
                    {
                      "language": "language",
                      "text": "Austin's mobile detailers"
                    }
                  ],
                  "frequency": 1.1,
                  "headlines": [
                    {
                      "language": "language",
                      "text": "Austin's mobile detailers"
                    }
                  ],
                  "id": "ad_xxxxxxxxxxxxxx",
                  "impressions": 51204,
                  "issues": [
                    {
                      "category": "information",
                      "id": "adiss_xxxxxxxxxxxxxx",
                      "message": "Your ad didn't pass our content review. Update it to follow our ad guidelines and resubmit.",
                      "resource_id": "ad_xxxxxxxxxxxxxx",
                      "resource_type": "ad_campaign",
                      "title": "Content review"
                    }
                  ],
                  "lead_value": 1180,
                  "leads": 121,
                  "likes": 0,
                  "link_clicks": 1071,
                  "post_url": "post_url",
                  "primary_texts": [
                    {
                      "language": "language",
                      "text": "Austin's mobile detailers"
                    }
                  ],
                  "purchase_value": 9462,
                  "purchases": 38,
                  "reach": 0,
                  "reference_files": [
                    {
                      "blurhash": "LA6bDXT$E3b:R6i+RibEIWbp%ej1",
                      "content_type": "image/png",
                      "created_at": "2026-01-01T12:00:00.000Z",
                      "duration_seconds": 1.1,
                      "filename": "coating-manual.pdf",
                      "height": 100,
                      "id": "file_xxxxxxxxxxxxxx",
                      "multipart_chunk_size": 5242880,
                      "multipart_upload_id": "upload-id",
                      "multipart_upload_urls": [
                        {
                          "part_number": 1,
                          "url": "https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf"
                        }
                      ],
                      "object": "file",
                      "optimized_url": "optimized_url",
                      "removed_by_moderation": false,
                      "size": 76,
                      "upload_headers": {
                        "key": "value"
                      },
                      "upload_status": "pending",
                      "upload_url": "https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf",
                      "url": "https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx",
                      "visibility": "public",
                      "waveform_url": "waveform_url",
                      "width": 100
                    }
                  ],
                  "result_event": "purchase",
                  "result_event_name": "booked_detail",
                  "results": 38,
                  "return_on_ad_spend": 19.62419113987058,
                  "schedule_value": 640,
                  "schedules": 46,
                  "shares": 0,
                  "spend": 482.16,
                  "spend_currency": "usd",
                  "status": "active",
                  "submitted_application_value": 300,
                  "submitted_applications": 12,
                  "title": "Hero video (Copy 1)",
                  "unique_click_through_rate": 1.1,
                  "unique_clicks": 1012,
                  "updated_at": "2026-01-01T12:00:00.000Z",
                  "url": "https://shinetime.example/ceramic-coating",
                  "url_parameters": {
                    "key": "value"
                  },
                  "viewed_content_value": 0,
                  "viewed_contents": 2140
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = Ad(
            adCampaign: AdEntityReference(
                id: "adcamp_xxxxxxxxxxxxxx"
            ),
            adGroup: AdEntityReference(
                id: "adcamp_xxxxxxxxxxxxxx"
            ),
            addedToCartValue: 1850,
            addedToCarts: 74,
            appealAvailableAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            callToAction: Nullable<AdCallToAction>.value(AdCallToAction.learnMore),
            clickThroughRate: 0.0209,
            clicks: 1337,
            comments: 0,
            completedRegistrationValue: 95,
            completedRegistrations: 19,
            contactValue: 175,
            contacts: 27,
            contentReview: AdContentReview(
                blockedByWebsite: false,
                status: AdContentReviewStatus.reviewed,
                tags: [
                    AdContentReviewTag(
                        blocking: true,
                        locations: [
                            AdContentReviewTagLocationsItem.creative
                        ],
                        message: "message",
                        title: "title"
                    )
                ]
            ),
            costPerAddedToCart: Nullable<Double>.value(6.515675675675676),
            costPerClick: 0.45,
            costPerCompletedRegistration: Nullable<Double>.value(25.37684210526316),
            costPerContact: Nullable<Double>.value(17.85777777777778),
            costPerLead: Nullable<Double>.value(3.984793388429752),
            costPerMille: 9.42,
            costPerPurchase: Nullable<Double>.value(12.68842105263158),
            costPerResult: Nullable<Double>.value(12.68842105263158),
            costPerSchedule: Nullable<Double>.value(10.48173913043478),
            costPerSubmittedApplication: Nullable<Double>.value(40.18),
            costPerUniqueClick: Nullable<Double>.value(0.48),
            costPerViewedContent: Nullable<Double>.value(0.2253084112149533),
            createdAt: "2026-01-01T12:00:00.000Z",
            creatives: [
                AdCreative(
                    crop: Nullable<AdCreativeCrop>.value(AdCreativeCrop(
                        height: 1000,
                        width: 1000,
                        x: 40,
                        y: 0
                    )),
                    format: Nullable<AdCreativeFormat>.value(AdCreativeFormat.square),
                    id: "file_xxxxxxxxxxxxxx",
                    language: Nullable<String>.value("language"),
                    mediaType: Nullable<String>.value("image"),
                    sourceId: Nullable<String>.value("file_xxxxxxxxxxxxxx"),
                    url: Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx")
                )
            ],
            customConversions: 63,
            customEventCounts: [
                "booked_detail": JSONValue.number(63)
            ],
            customEventValues: [
                "booked_detail": JSONValue.number(4820)
            ],
            declineNote: Nullable<String>.value("This promotes last year's cohort."),
            declineReason: Nullable<AdDeclineReason>.value(AdDeclineReason.offBrand),
            deliveryStatus: AdDeliveryStatus.rejected,
            descriptions: [
                AdText(
                    language: Nullable<String>.value("language"),
                    text: "Austin's mobile detailers"
                )
            ],
            frequency: Nullable<Double>.value(1.1),
            headlines: [
                AdText(
                    language: Nullable<String>.value("language"),
                    text: "Austin's mobile detailers"
                )
            ],
            id: "ad_xxxxxxxxxxxxxx",
            impressions: 51204,
            issues: [
                AdPlatformIssue(
                    category: AdPlatformIssueCategory.information,
                    id: "adiss_xxxxxxxxxxxxxx",
                    message: "Your ad didn't pass our content review. Update it to follow our ad guidelines and resubmit.",
                    resourceId: Nullable<String>.value("ad_xxxxxxxxxxxxxx"),
                    resourceType: AdPlatformIssueResourceType.adCampaign,
                    title: "Content review"
                )
            ],
            leadValue: 1180,
            leads: 121,
            likes: 0,
            linkClicks: 1071,
            postUrl: Nullable<String>.value("post_url"),
            primaryTexts: [
                AdText(
                    language: Nullable<String>.value("language"),
                    text: "Austin's mobile detailers"
                )
            ],
            purchaseValue: 9462,
            purchases: 38,
            reach: 0,
            referenceFiles: [
                File(
                    blurhash: Nullable<String>.value("LA6bDXT$E3b:R6i+RibEIWbp%ej1"),
                    contentType: Nullable<String>.value("image/png"),
                    createdAt: "2026-01-01T12:00:00.000Z",
                    durationSeconds: Nullable<Double>.value(1.1),
                    filename: Nullable<String>.value("coating-manual.pdf"),
                    height: Nullable<Int>.value(100),
                    id: "file_xxxxxxxxxxxxxx",
                    multipartChunkSize: Optional(Nullable<Int>.value(5242880)),
                    multipartUploadId: Optional(Nullable<String>.value("upload-id")),
                    multipartUploadUrls: Optional(Nullable<[FileMultipartUrl]>.value([
                        FileMultipartUrl(
                            partNumber: 1,
                            url: "https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf"
                        )
                    ])),
                    object: "file",
                    optimizedUrl: Nullable<String>.value("optimized_url"),
                    removedByModeration: false,
                    size: Nullable<Int>.value(76),
                    uploadHeaders: Optional([
                        "key": JSONValue.string("value")
                    ]),
                    uploadStatus: FileUploadStatus.pending,
                    uploadUrl: Optional(Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf")),
                    url: Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"),
                    visibility: FileVisibility.public,
                    waveformUrl: Nullable<String>.value("waveform_url"),
                    width: Nullable<Int>.value(100)
                )
            ],
            resultEvent: Nullable<AdResultEvent>.value(AdResultEvent.purchase),
            resultEventName: Nullable<String>.value("booked_detail"),
            results: Nullable<Double>.value(38),
            returnOnAdSpend: 19.62419113987058,
            scheduleValue: 640,
            schedules: 46,
            shares: 0,
            spend: 482.16,
            spendCurrency: Nullable<String>.value("usd"),
            status: AdStatus.active,
            submittedApplicationValue: 300,
            submittedApplications: 12,
            title: Nullable<String>.value("Hero video (Copy 1)"),
            uniqueClickThroughRate: Nullable<Double>.value(1.1),
            uniqueClicks: 1012,
            updatedAt: "2026-01-01T12:00:00.000Z",
            url: Nullable<String>.value("https://shinetime.example/ceramic-coating"),
            urlParameters: [
                "key": JSONValue.string("value")
            ],
            viewedContentValue: 0,
            viewedContents: 2140
        )
        let response = try await client.ads.approve(
            id: "id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func approve2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "ad_campaign": {
                    "id": "id"
                  },
                  "ad_group": {
                    "id": "id"
                  },
                  "added_to_cart_value": 1.1,
                  "added_to_carts": 1.1,
                  "appeal_available_at": "appeal_available_at",
                  "call_to_action": "learn_more",
                  "click_through_rate": 1.1,
                  "clicks": 1.1,
                  "comments": 1.1,
                  "completed_registration_value": 1.1,
                  "completed_registrations": 1.1,
                  "contact_value": 1.1,
                  "contacts": 1.1,
                  "content_review": {
                    "blocked_by_website": true,
                    "status": "reviewed",
                    "tags": [
                      {
                        "blocking": true,
                        "locations": [
                          "creative",
                          "creative"
                        ],
                        "message": "message",
                        "title": "title"
                      },
                      {
                        "blocking": true,
                        "locations": [
                          "creative",
                          "creative"
                        ],
                        "message": "message",
                        "title": "title"
                      }
                    ]
                  },
                  "cost_per_added_to_cart": 1.1,
                  "cost_per_click": 1.1,
                  "cost_per_completed_registration": 1.1,
                  "cost_per_contact": 1.1,
                  "cost_per_lead": 1.1,
                  "cost_per_mille": 1.1,
                  "cost_per_purchase": 1.1,
                  "cost_per_result": 1.1,
                  "cost_per_schedule": 1.1,
                  "cost_per_submitted_application": 1.1,
                  "cost_per_unique_click": 1.1,
                  "cost_per_viewed_content": 1.1,
                  "created_at": "created_at",
                  "creatives": [
                    {
                      "crop": {
                        "height": 1.1,
                        "width": 1.1,
                        "x": 1.1,
                        "y": 1.1
                      },
                      "format": "square",
                      "id": "id",
                      "language": "language",
                      "media_type": "media_type",
                      "source_id": "source_id",
                      "url": "url"
                    },
                    {
                      "crop": {
                        "height": 1.1,
                        "width": 1.1,
                        "x": 1.1,
                        "y": 1.1
                      },
                      "format": "square",
                      "id": "id",
                      "language": "language",
                      "media_type": "media_type",
                      "source_id": "source_id",
                      "url": "url"
                    }
                  ],
                  "custom_conversions": 1.1,
                  "custom_event_counts": {
                    "custom_event_counts": {
                      "key": "value"
                    }
                  },
                  "custom_event_values": {
                    "custom_event_values": {
                      "key": "value"
                    }
                  },
                  "decline_note": "decline_note",
                  "decline_reason": "off_brand",
                  "delivery_status": "rejected",
                  "descriptions": [
                    {
                      "language": "language",
                      "text": "text"
                    },
                    {
                      "language": "language",
                      "text": "text"
                    }
                  ],
                  "frequency": 1.1,
                  "headlines": [
                    {
                      "language": "language",
                      "text": "text"
                    },
                    {
                      "language": "language",
                      "text": "text"
                    }
                  ],
                  "id": "id",
                  "impressions": 1.1,
                  "issues": [
                    {
                      "category": "information",
                      "id": "id",
                      "message": "message",
                      "resource_id": "resource_id",
                      "resource_type": "ad_campaign",
                      "title": "title"
                    },
                    {
                      "category": "information",
                      "id": "id",
                      "message": "message",
                      "resource_id": "resource_id",
                      "resource_type": "ad_campaign",
                      "title": "title"
                    }
                  ],
                  "lead_value": 1.1,
                  "leads": 1.1,
                  "likes": 1.1,
                  "link_clicks": 1.1,
                  "post_url": "post_url",
                  "primary_texts": [
                    {
                      "language": "language",
                      "text": "text"
                    },
                    {
                      "language": "language",
                      "text": "text"
                    }
                  ],
                  "purchase_value": 1.1,
                  "purchases": 1.1,
                  "reach": 1.1,
                  "reference_files": [
                    {
                      "blurhash": "blurhash",
                      "content_type": "content_type",
                      "created_at": "created_at",
                      "duration_seconds": 1.1,
                      "filename": "filename",
                      "height": 1,
                      "id": "id",
                      "multipart_chunk_size": 1,
                      "multipart_upload_id": "multipart_upload_id",
                      "multipart_upload_urls": [
                        {
                          "part_number": 1,
                          "url": "url"
                        },
                        {
                          "part_number": 1,
                          "url": "url"
                        }
                      ],
                      "object": "object",
                      "optimized_url": "optimized_url",
                      "removed_by_moderation": true,
                      "size": 1,
                      "upload_headers": {
                        "upload_headers": {
                          "key": "value"
                        }
                      },
                      "upload_status": "pending",
                      "upload_url": "upload_url",
                      "url": "url",
                      "visibility": "public",
                      "waveform_url": "waveform_url",
                      "width": 1
                    },
                    {
                      "blurhash": "blurhash",
                      "content_type": "content_type",
                      "created_at": "created_at",
                      "duration_seconds": 1.1,
                      "filename": "filename",
                      "height": 1,
                      "id": "id",
                      "multipart_chunk_size": 1,
                      "multipart_upload_id": "multipart_upload_id",
                      "multipart_upload_urls": [
                        {
                          "part_number": 1,
                          "url": "url"
                        },
                        {
                          "part_number": 1,
                          "url": "url"
                        }
                      ],
                      "object": "object",
                      "optimized_url": "optimized_url",
                      "removed_by_moderation": true,
                      "size": 1,
                      "upload_headers": {
                        "upload_headers": {
                          "key": "value"
                        }
                      },
                      "upload_status": "pending",
                      "upload_url": "upload_url",
                      "url": "url",
                      "visibility": "public",
                      "waveform_url": "waveform_url",
                      "width": 1
                    }
                  ],
                  "result_event": "purchase",
                  "result_event_name": "result_event_name",
                  "results": 1.1,
                  "return_on_ad_spend": 1.1,
                  "schedule_value": 1.1,
                  "schedules": 1.1,
                  "shares": 1.1,
                  "spend": 1.1,
                  "spend_currency": "spend_currency",
                  "status": "active",
                  "submitted_application_value": 1.1,
                  "submitted_applications": 1.1,
                  "title": "title",
                  "unique_click_through_rate": 1.1,
                  "unique_clicks": 1.1,
                  "updated_at": "updated_at",
                  "url": "url",
                  "url_parameters": {
                    "url_parameters": {
                      "key": "value"
                    }
                  },
                  "viewed_content_value": 1.1,
                  "viewed_contents": 1.1
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = Ad(
            adCampaign: AdEntityReference(
                id: "id"
            ),
            adGroup: AdEntityReference(
                id: "id"
            ),
            addedToCartValue: 1.1,
            addedToCarts: 1.1,
            appealAvailableAt: Nullable<String>.value("appeal_available_at"),
            callToAction: Nullable<AdCallToAction>.value(AdCallToAction.learnMore),
            clickThroughRate: 1.1,
            clicks: 1.1,
            comments: 1.1,
            completedRegistrationValue: 1.1,
            completedRegistrations: 1.1,
            contactValue: 1.1,
            contacts: 1.1,
            contentReview: AdContentReview(
                blockedByWebsite: true,
                status: AdContentReviewStatus.reviewed,
                tags: [
                    AdContentReviewTag(
                        blocking: true,
                        locations: [
                            AdContentReviewTagLocationsItem.creative,
                            AdContentReviewTagLocationsItem.creative
                        ],
                        message: "message",
                        title: "title"
                    ),
                    AdContentReviewTag(
                        blocking: true,
                        locations: [
                            AdContentReviewTagLocationsItem.creative,
                            AdContentReviewTagLocationsItem.creative
                        ],
                        message: "message",
                        title: "title"
                    )
                ]
            ),
            costPerAddedToCart: Nullable<Double>.value(1.1),
            costPerClick: 1.1,
            costPerCompletedRegistration: Nullable<Double>.value(1.1),
            costPerContact: Nullable<Double>.value(1.1),
            costPerLead: Nullable<Double>.value(1.1),
            costPerMille: 1.1,
            costPerPurchase: Nullable<Double>.value(1.1),
            costPerResult: Nullable<Double>.value(1.1),
            costPerSchedule: Nullable<Double>.value(1.1),
            costPerSubmittedApplication: Nullable<Double>.value(1.1),
            costPerUniqueClick: Nullable<Double>.value(1.1),
            costPerViewedContent: Nullable<Double>.value(1.1),
            createdAt: "created_at",
            creatives: [
                AdCreative(
                    crop: Nullable<AdCreativeCrop>.value(AdCreativeCrop(
                        height: 1.1,
                        width: 1.1,
                        x: 1.1,
                        y: 1.1
                    )),
                    format: Nullable<AdCreativeFormat>.value(AdCreativeFormat.square),
                    id: "id",
                    language: Nullable<String>.value("language"),
                    mediaType: Nullable<String>.value("media_type"),
                    sourceId: Nullable<String>.value("source_id"),
                    url: Nullable<String>.value("url")
                ),
                AdCreative(
                    crop: Nullable<AdCreativeCrop>.value(AdCreativeCrop(
                        height: 1.1,
                        width: 1.1,
                        x: 1.1,
                        y: 1.1
                    )),
                    format: Nullable<AdCreativeFormat>.value(AdCreativeFormat.square),
                    id: "id",
                    language: Nullable<String>.value("language"),
                    mediaType: Nullable<String>.value("media_type"),
                    sourceId: Nullable<String>.value("source_id"),
                    url: Nullable<String>.value("url")
                )
            ],
            customConversions: 1.1,
            customEventCounts: [
                "custom_event_counts": JSONValue.object(
                    [
                        "key": JSONValue.string("value")
                    ]
                )
            ],
            customEventValues: [
                "custom_event_values": JSONValue.object(
                    [
                        "key": JSONValue.string("value")
                    ]
                )
            ],
            declineNote: Nullable<String>.value("decline_note"),
            declineReason: Nullable<AdDeclineReason>.value(AdDeclineReason.offBrand),
            deliveryStatus: AdDeliveryStatus.rejected,
            descriptions: [
                AdText(
                    language: Nullable<String>.value("language"),
                    text: "text"
                ),
                AdText(
                    language: Nullable<String>.value("language"),
                    text: "text"
                )
            ],
            frequency: Nullable<Double>.value(1.1),
            headlines: [
                AdText(
                    language: Nullable<String>.value("language"),
                    text: "text"
                ),
                AdText(
                    language: Nullable<String>.value("language"),
                    text: "text"
                )
            ],
            id: "id",
            impressions: 1.1,
            issues: [
                AdPlatformIssue(
                    category: AdPlatformIssueCategory.information,
                    id: "id",
                    message: "message",
                    resourceId: Nullable<String>.value("resource_id"),
                    resourceType: AdPlatformIssueResourceType.adCampaign,
                    title: "title"
                ),
                AdPlatformIssue(
                    category: AdPlatformIssueCategory.information,
                    id: "id",
                    message: "message",
                    resourceId: Nullable<String>.value("resource_id"),
                    resourceType: AdPlatformIssueResourceType.adCampaign,
                    title: "title"
                )
            ],
            leadValue: 1.1,
            leads: 1.1,
            likes: 1.1,
            linkClicks: 1.1,
            postUrl: Nullable<String>.value("post_url"),
            primaryTexts: [
                AdText(
                    language: Nullable<String>.value("language"),
                    text: "text"
                ),
                AdText(
                    language: Nullable<String>.value("language"),
                    text: "text"
                )
            ],
            purchaseValue: 1.1,
            purchases: 1.1,
            reach: 1.1,
            referenceFiles: [
                File(
                    blurhash: Nullable<String>.value("blurhash"),
                    contentType: Nullable<String>.value("content_type"),
                    createdAt: "created_at",
                    durationSeconds: Nullable<Double>.value(1.1),
                    filename: Nullable<String>.value("filename"),
                    height: Nullable<Int>.value(1),
                    id: "id",
                    multipartChunkSize: Optional(Nullable<Int>.value(1)),
                    multipartUploadId: Optional(Nullable<String>.value("multipart_upload_id")),
                    multipartUploadUrls: Optional(Nullable<[FileMultipartUrl]>.value([
                        FileMultipartUrl(
                            partNumber: 1,
                            url: "url"
                        ),
                        FileMultipartUrl(
                            partNumber: 1,
                            url: "url"
                        )
                    ])),
                    object: "object",
                    optimizedUrl: Nullable<String>.value("optimized_url"),
                    removedByModeration: true,
                    size: Nullable<Int>.value(1),
                    uploadHeaders: Optional([
                        "upload_headers": JSONValue.object(
                            [
                                "key": JSONValue.string("value")
                            ]
                        )
                    ]),
                    uploadStatus: FileUploadStatus.pending,
                    uploadUrl: Optional(Nullable<String>.value("upload_url")),
                    url: Nullable<String>.value("url"),
                    visibility: FileVisibility.public,
                    waveformUrl: Nullable<String>.value("waveform_url"),
                    width: Nullable<Int>.value(1)
                ),
                File(
                    blurhash: Nullable<String>.value("blurhash"),
                    contentType: Nullable<String>.value("content_type"),
                    createdAt: "created_at",
                    durationSeconds: Nullable<Double>.value(1.1),
                    filename: Nullable<String>.value("filename"),
                    height: Nullable<Int>.value(1),
                    id: "id",
                    multipartChunkSize: Optional(Nullable<Int>.value(1)),
                    multipartUploadId: Optional(Nullable<String>.value("multipart_upload_id")),
                    multipartUploadUrls: Optional(Nullable<[FileMultipartUrl]>.value([
                        FileMultipartUrl(
                            partNumber: 1,
                            url: "url"
                        ),
                        FileMultipartUrl(
                            partNumber: 1,
                            url: "url"
                        )
                    ])),
                    object: "object",
                    optimizedUrl: Nullable<String>.value("optimized_url"),
                    removedByModeration: true,
                    size: Nullable<Int>.value(1),
                    uploadHeaders: Optional([
                        "upload_headers": JSONValue.object(
                            [
                                "key": JSONValue.string("value")
                            ]
                        )
                    ]),
                    uploadStatus: FileUploadStatus.pending,
                    uploadUrl: Optional(Nullable<String>.value("upload_url")),
                    url: Nullable<String>.value("url"),
                    visibility: FileVisibility.public,
                    waveformUrl: Nullable<String>.value("waveform_url"),
                    width: Nullable<Int>.value(1)
                )
            ],
            resultEvent: Nullable<AdResultEvent>.value(AdResultEvent.purchase),
            resultEventName: Nullable<String>.value("result_event_name"),
            results: Nullable<Double>.value(1.1),
            returnOnAdSpend: 1.1,
            scheduleValue: 1.1,
            schedules: 1.1,
            shares: 1.1,
            spend: 1.1,
            spendCurrency: Nullable<String>.value("spend_currency"),
            status: AdStatus.active,
            submittedApplicationValue: 1.1,
            submittedApplications: 1.1,
            title: Nullable<String>.value("title"),
            uniqueClickThroughRate: Nullable<Double>.value(1.1),
            uniqueClicks: 1.1,
            updatedAt: "updated_at",
            url: Nullable<String>.value("url"),
            urlParameters: [
                "url_parameters": JSONValue.object(
                    [
                        "key": JSONValue.string("value")
                    ]
                )
            ],
            viewedContentValue: 1.1,
            viewedContents: 1.1
        )
        let response = try await client.ads.approve(
            id: "id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func decline1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "ad_campaign": {
                    "id": "adcamp_xxxxxxxxxxxxxx"
                  },
                  "ad_group": {
                    "id": "adcamp_xxxxxxxxxxxxxx"
                  },
                  "added_to_cart_value": 1850,
                  "added_to_carts": 74,
                  "appeal_available_at": "2026-01-01T12:00:00.000Z",
                  "call_to_action": "learn_more",
                  "click_through_rate": 0.0209,
                  "clicks": 1337,
                  "comments": 0,
                  "completed_registration_value": 95,
                  "completed_registrations": 19,
                  "contact_value": 175,
                  "contacts": 27,
                  "content_review": {
                    "blocked_by_website": false,
                    "status": "reviewed",
                    "tags": [
                      {
                        "blocking": true,
                        "locations": [
                          "creative"
                        ],
                        "message": "message",
                        "title": "title"
                      }
                    ]
                  },
                  "cost_per_added_to_cart": 6.515675675675676,
                  "cost_per_click": 0.45,
                  "cost_per_completed_registration": 25.37684210526316,
                  "cost_per_contact": 17.85777777777778,
                  "cost_per_lead": 3.984793388429752,
                  "cost_per_mille": 9.42,
                  "cost_per_purchase": 12.68842105263158,
                  "cost_per_result": 12.68842105263158,
                  "cost_per_schedule": 10.48173913043478,
                  "cost_per_submitted_application": 40.18,
                  "cost_per_unique_click": 0.48,
                  "cost_per_viewed_content": 0.2253084112149533,
                  "created_at": "2026-01-01T12:00:00.000Z",
                  "creatives": [
                    {
                      "crop": {
                        "height": 1000,
                        "width": 1000,
                        "x": 40,
                        "y": 0
                      },
                      "format": "square",
                      "id": "file_xxxxxxxxxxxxxx",
                      "language": "language",
                      "media_type": "image",
                      "source_id": "file_xxxxxxxxxxxxxx",
                      "url": "https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"
                    }
                  ],
                  "custom_conversions": 63,
                  "custom_event_counts": {
                    "booked_detail": 63
                  },
                  "custom_event_values": {
                    "booked_detail": 4820
                  },
                  "decline_note": "This promotes last year's cohort.",
                  "decline_reason": "off_brand",
                  "delivery_status": "rejected",
                  "descriptions": [
                    {
                      "language": "language",
                      "text": "Austin's mobile detailers"
                    }
                  ],
                  "frequency": 1.1,
                  "headlines": [
                    {
                      "language": "language",
                      "text": "Austin's mobile detailers"
                    }
                  ],
                  "id": "ad_xxxxxxxxxxxxxx",
                  "impressions": 51204,
                  "issues": [
                    {
                      "category": "information",
                      "id": "adiss_xxxxxxxxxxxxxx",
                      "message": "Your ad didn't pass our content review. Update it to follow our ad guidelines and resubmit.",
                      "resource_id": "ad_xxxxxxxxxxxxxx",
                      "resource_type": "ad_campaign",
                      "title": "Content review"
                    }
                  ],
                  "lead_value": 1180,
                  "leads": 121,
                  "likes": 0,
                  "link_clicks": 1071,
                  "post_url": "post_url",
                  "primary_texts": [
                    {
                      "language": "language",
                      "text": "Austin's mobile detailers"
                    }
                  ],
                  "purchase_value": 9462,
                  "purchases": 38,
                  "reach": 0,
                  "reference_files": [
                    {
                      "blurhash": "LA6bDXT$E3b:R6i+RibEIWbp%ej1",
                      "content_type": "image/png",
                      "created_at": "2026-01-01T12:00:00.000Z",
                      "duration_seconds": 1.1,
                      "filename": "coating-manual.pdf",
                      "height": 100,
                      "id": "file_xxxxxxxxxxxxxx",
                      "multipart_chunk_size": 5242880,
                      "multipart_upload_id": "upload-id",
                      "multipart_upload_urls": [
                        {
                          "part_number": 1,
                          "url": "https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf"
                        }
                      ],
                      "object": "file",
                      "optimized_url": "optimized_url",
                      "removed_by_moderation": false,
                      "size": 76,
                      "upload_headers": {
                        "key": "value"
                      },
                      "upload_status": "pending",
                      "upload_url": "https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf",
                      "url": "https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx",
                      "visibility": "public",
                      "waveform_url": "waveform_url",
                      "width": 100
                    }
                  ],
                  "result_event": "purchase",
                  "result_event_name": "booked_detail",
                  "results": 38,
                  "return_on_ad_spend": 19.62419113987058,
                  "schedule_value": 640,
                  "schedules": 46,
                  "shares": 0,
                  "spend": 482.16,
                  "spend_currency": "usd",
                  "status": "active",
                  "submitted_application_value": 300,
                  "submitted_applications": 12,
                  "title": "Hero video (Copy 1)",
                  "unique_click_through_rate": 1.1,
                  "unique_clicks": 1012,
                  "updated_at": "2026-01-01T12:00:00.000Z",
                  "url": "https://shinetime.example/ceramic-coating",
                  "url_parameters": {
                    "key": "value"
                  },
                  "viewed_content_value": 0,
                  "viewed_contents": 2140
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = Ad(
            adCampaign: AdEntityReference(
                id: "adcamp_xxxxxxxxxxxxxx"
            ),
            adGroup: AdEntityReference(
                id: "adcamp_xxxxxxxxxxxxxx"
            ),
            addedToCartValue: 1850,
            addedToCarts: 74,
            appealAvailableAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            callToAction: Nullable<AdCallToAction>.value(AdCallToAction.learnMore),
            clickThroughRate: 0.0209,
            clicks: 1337,
            comments: 0,
            completedRegistrationValue: 95,
            completedRegistrations: 19,
            contactValue: 175,
            contacts: 27,
            contentReview: AdContentReview(
                blockedByWebsite: false,
                status: AdContentReviewStatus.reviewed,
                tags: [
                    AdContentReviewTag(
                        blocking: true,
                        locations: [
                            AdContentReviewTagLocationsItem.creative
                        ],
                        message: "message",
                        title: "title"
                    )
                ]
            ),
            costPerAddedToCart: Nullable<Double>.value(6.515675675675676),
            costPerClick: 0.45,
            costPerCompletedRegistration: Nullable<Double>.value(25.37684210526316),
            costPerContact: Nullable<Double>.value(17.85777777777778),
            costPerLead: Nullable<Double>.value(3.984793388429752),
            costPerMille: 9.42,
            costPerPurchase: Nullable<Double>.value(12.68842105263158),
            costPerResult: Nullable<Double>.value(12.68842105263158),
            costPerSchedule: Nullable<Double>.value(10.48173913043478),
            costPerSubmittedApplication: Nullable<Double>.value(40.18),
            costPerUniqueClick: Nullable<Double>.value(0.48),
            costPerViewedContent: Nullable<Double>.value(0.2253084112149533),
            createdAt: "2026-01-01T12:00:00.000Z",
            creatives: [
                AdCreative(
                    crop: Nullable<AdCreativeCrop>.value(AdCreativeCrop(
                        height: 1000,
                        width: 1000,
                        x: 40,
                        y: 0
                    )),
                    format: Nullable<AdCreativeFormat>.value(AdCreativeFormat.square),
                    id: "file_xxxxxxxxxxxxxx",
                    language: Nullable<String>.value("language"),
                    mediaType: Nullable<String>.value("image"),
                    sourceId: Nullable<String>.value("file_xxxxxxxxxxxxxx"),
                    url: Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx")
                )
            ],
            customConversions: 63,
            customEventCounts: [
                "booked_detail": JSONValue.number(63)
            ],
            customEventValues: [
                "booked_detail": JSONValue.number(4820)
            ],
            declineNote: Nullable<String>.value("This promotes last year's cohort."),
            declineReason: Nullable<AdDeclineReason>.value(AdDeclineReason.offBrand),
            deliveryStatus: AdDeliveryStatus.rejected,
            descriptions: [
                AdText(
                    language: Nullable<String>.value("language"),
                    text: "Austin's mobile detailers"
                )
            ],
            frequency: Nullable<Double>.value(1.1),
            headlines: [
                AdText(
                    language: Nullable<String>.value("language"),
                    text: "Austin's mobile detailers"
                )
            ],
            id: "ad_xxxxxxxxxxxxxx",
            impressions: 51204,
            issues: [
                AdPlatformIssue(
                    category: AdPlatformIssueCategory.information,
                    id: "adiss_xxxxxxxxxxxxxx",
                    message: "Your ad didn't pass our content review. Update it to follow our ad guidelines and resubmit.",
                    resourceId: Nullable<String>.value("ad_xxxxxxxxxxxxxx"),
                    resourceType: AdPlatformIssueResourceType.adCampaign,
                    title: "Content review"
                )
            ],
            leadValue: 1180,
            leads: 121,
            likes: 0,
            linkClicks: 1071,
            postUrl: Nullable<String>.value("post_url"),
            primaryTexts: [
                AdText(
                    language: Nullable<String>.value("language"),
                    text: "Austin's mobile detailers"
                )
            ],
            purchaseValue: 9462,
            purchases: 38,
            reach: 0,
            referenceFiles: [
                File(
                    blurhash: Nullable<String>.value("LA6bDXT$E3b:R6i+RibEIWbp%ej1"),
                    contentType: Nullable<String>.value("image/png"),
                    createdAt: "2026-01-01T12:00:00.000Z",
                    durationSeconds: Nullable<Double>.value(1.1),
                    filename: Nullable<String>.value("coating-manual.pdf"),
                    height: Nullable<Int>.value(100),
                    id: "file_xxxxxxxxxxxxxx",
                    multipartChunkSize: Optional(Nullable<Int>.value(5242880)),
                    multipartUploadId: Optional(Nullable<String>.value("upload-id")),
                    multipartUploadUrls: Optional(Nullable<[FileMultipartUrl]>.value([
                        FileMultipartUrl(
                            partNumber: 1,
                            url: "https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf"
                        )
                    ])),
                    object: "file",
                    optimizedUrl: Nullable<String>.value("optimized_url"),
                    removedByModeration: false,
                    size: Nullable<Int>.value(76),
                    uploadHeaders: Optional([
                        "key": JSONValue.string("value")
                    ]),
                    uploadStatus: FileUploadStatus.pending,
                    uploadUrl: Optional(Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf")),
                    url: Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"),
                    visibility: FileVisibility.public,
                    waveformUrl: Nullable<String>.value("waveform_url"),
                    width: Nullable<Int>.value(100)
                )
            ],
            resultEvent: Nullable<AdResultEvent>.value(AdResultEvent.purchase),
            resultEventName: Nullable<String>.value("booked_detail"),
            results: Nullable<Double>.value(38),
            returnOnAdSpend: 19.62419113987058,
            scheduleValue: 640,
            schedules: 46,
            shares: 0,
            spend: 482.16,
            spendCurrency: Nullable<String>.value("usd"),
            status: AdStatus.active,
            submittedApplicationValue: 300,
            submittedApplications: 12,
            title: Nullable<String>.value("Hero video (Copy 1)"),
            uniqueClickThroughRate: Nullable<Double>.value(1.1),
            uniqueClicks: 1012,
            updatedAt: "2026-01-01T12:00:00.000Z",
            url: Nullable<String>.value("https://shinetime.example/ceramic-coating"),
            urlParameters: [
                "key": JSONValue.string("value")
            ],
            viewedContentValue: 0,
            viewedContents: 2140
        )
        let response = try await client.ads.decline(
            id: "id",
            request: .init(
                note: "This promotes last year's cohort.",
                reason: .offBrand
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func decline2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "ad_campaign": {
                    "id": "id"
                  },
                  "ad_group": {
                    "id": "id"
                  },
                  "added_to_cart_value": 1.1,
                  "added_to_carts": 1.1,
                  "appeal_available_at": "appeal_available_at",
                  "call_to_action": "learn_more",
                  "click_through_rate": 1.1,
                  "clicks": 1.1,
                  "comments": 1.1,
                  "completed_registration_value": 1.1,
                  "completed_registrations": 1.1,
                  "contact_value": 1.1,
                  "contacts": 1.1,
                  "content_review": {
                    "blocked_by_website": true,
                    "status": "reviewed",
                    "tags": [
                      {
                        "blocking": true,
                        "locations": [
                          "creative",
                          "creative"
                        ],
                        "message": "message",
                        "title": "title"
                      },
                      {
                        "blocking": true,
                        "locations": [
                          "creative",
                          "creative"
                        ],
                        "message": "message",
                        "title": "title"
                      }
                    ]
                  },
                  "cost_per_added_to_cart": 1.1,
                  "cost_per_click": 1.1,
                  "cost_per_completed_registration": 1.1,
                  "cost_per_contact": 1.1,
                  "cost_per_lead": 1.1,
                  "cost_per_mille": 1.1,
                  "cost_per_purchase": 1.1,
                  "cost_per_result": 1.1,
                  "cost_per_schedule": 1.1,
                  "cost_per_submitted_application": 1.1,
                  "cost_per_unique_click": 1.1,
                  "cost_per_viewed_content": 1.1,
                  "created_at": "created_at",
                  "creatives": [
                    {
                      "crop": {
                        "height": 1.1,
                        "width": 1.1,
                        "x": 1.1,
                        "y": 1.1
                      },
                      "format": "square",
                      "id": "id",
                      "language": "language",
                      "media_type": "media_type",
                      "source_id": "source_id",
                      "url": "url"
                    },
                    {
                      "crop": {
                        "height": 1.1,
                        "width": 1.1,
                        "x": 1.1,
                        "y": 1.1
                      },
                      "format": "square",
                      "id": "id",
                      "language": "language",
                      "media_type": "media_type",
                      "source_id": "source_id",
                      "url": "url"
                    }
                  ],
                  "custom_conversions": 1.1,
                  "custom_event_counts": {
                    "custom_event_counts": {
                      "key": "value"
                    }
                  },
                  "custom_event_values": {
                    "custom_event_values": {
                      "key": "value"
                    }
                  },
                  "decline_note": "decline_note",
                  "decline_reason": "off_brand",
                  "delivery_status": "rejected",
                  "descriptions": [
                    {
                      "language": "language",
                      "text": "text"
                    },
                    {
                      "language": "language",
                      "text": "text"
                    }
                  ],
                  "frequency": 1.1,
                  "headlines": [
                    {
                      "language": "language",
                      "text": "text"
                    },
                    {
                      "language": "language",
                      "text": "text"
                    }
                  ],
                  "id": "id",
                  "impressions": 1.1,
                  "issues": [
                    {
                      "category": "information",
                      "id": "id",
                      "message": "message",
                      "resource_id": "resource_id",
                      "resource_type": "ad_campaign",
                      "title": "title"
                    },
                    {
                      "category": "information",
                      "id": "id",
                      "message": "message",
                      "resource_id": "resource_id",
                      "resource_type": "ad_campaign",
                      "title": "title"
                    }
                  ],
                  "lead_value": 1.1,
                  "leads": 1.1,
                  "likes": 1.1,
                  "link_clicks": 1.1,
                  "post_url": "post_url",
                  "primary_texts": [
                    {
                      "language": "language",
                      "text": "text"
                    },
                    {
                      "language": "language",
                      "text": "text"
                    }
                  ],
                  "purchase_value": 1.1,
                  "purchases": 1.1,
                  "reach": 1.1,
                  "reference_files": [
                    {
                      "blurhash": "blurhash",
                      "content_type": "content_type",
                      "created_at": "created_at",
                      "duration_seconds": 1.1,
                      "filename": "filename",
                      "height": 1,
                      "id": "id",
                      "multipart_chunk_size": 1,
                      "multipart_upload_id": "multipart_upload_id",
                      "multipart_upload_urls": [
                        {
                          "part_number": 1,
                          "url": "url"
                        },
                        {
                          "part_number": 1,
                          "url": "url"
                        }
                      ],
                      "object": "object",
                      "optimized_url": "optimized_url",
                      "removed_by_moderation": true,
                      "size": 1,
                      "upload_headers": {
                        "upload_headers": {
                          "key": "value"
                        }
                      },
                      "upload_status": "pending",
                      "upload_url": "upload_url",
                      "url": "url",
                      "visibility": "public",
                      "waveform_url": "waveform_url",
                      "width": 1
                    },
                    {
                      "blurhash": "blurhash",
                      "content_type": "content_type",
                      "created_at": "created_at",
                      "duration_seconds": 1.1,
                      "filename": "filename",
                      "height": 1,
                      "id": "id",
                      "multipart_chunk_size": 1,
                      "multipart_upload_id": "multipart_upload_id",
                      "multipart_upload_urls": [
                        {
                          "part_number": 1,
                          "url": "url"
                        },
                        {
                          "part_number": 1,
                          "url": "url"
                        }
                      ],
                      "object": "object",
                      "optimized_url": "optimized_url",
                      "removed_by_moderation": true,
                      "size": 1,
                      "upload_headers": {
                        "upload_headers": {
                          "key": "value"
                        }
                      },
                      "upload_status": "pending",
                      "upload_url": "upload_url",
                      "url": "url",
                      "visibility": "public",
                      "waveform_url": "waveform_url",
                      "width": 1
                    }
                  ],
                  "result_event": "purchase",
                  "result_event_name": "result_event_name",
                  "results": 1.1,
                  "return_on_ad_spend": 1.1,
                  "schedule_value": 1.1,
                  "schedules": 1.1,
                  "shares": 1.1,
                  "spend": 1.1,
                  "spend_currency": "spend_currency",
                  "status": "active",
                  "submitted_application_value": 1.1,
                  "submitted_applications": 1.1,
                  "title": "title",
                  "unique_click_through_rate": 1.1,
                  "unique_clicks": 1.1,
                  "updated_at": "updated_at",
                  "url": "url",
                  "url_parameters": {
                    "url_parameters": {
                      "key": "value"
                    }
                  },
                  "viewed_content_value": 1.1,
                  "viewed_contents": 1.1
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = Ad(
            adCampaign: AdEntityReference(
                id: "id"
            ),
            adGroup: AdEntityReference(
                id: "id"
            ),
            addedToCartValue: 1.1,
            addedToCarts: 1.1,
            appealAvailableAt: Nullable<String>.value("appeal_available_at"),
            callToAction: Nullable<AdCallToAction>.value(AdCallToAction.learnMore),
            clickThroughRate: 1.1,
            clicks: 1.1,
            comments: 1.1,
            completedRegistrationValue: 1.1,
            completedRegistrations: 1.1,
            contactValue: 1.1,
            contacts: 1.1,
            contentReview: AdContentReview(
                blockedByWebsite: true,
                status: AdContentReviewStatus.reviewed,
                tags: [
                    AdContentReviewTag(
                        blocking: true,
                        locations: [
                            AdContentReviewTagLocationsItem.creative,
                            AdContentReviewTagLocationsItem.creative
                        ],
                        message: "message",
                        title: "title"
                    ),
                    AdContentReviewTag(
                        blocking: true,
                        locations: [
                            AdContentReviewTagLocationsItem.creative,
                            AdContentReviewTagLocationsItem.creative
                        ],
                        message: "message",
                        title: "title"
                    )
                ]
            ),
            costPerAddedToCart: Nullable<Double>.value(1.1),
            costPerClick: 1.1,
            costPerCompletedRegistration: Nullable<Double>.value(1.1),
            costPerContact: Nullable<Double>.value(1.1),
            costPerLead: Nullable<Double>.value(1.1),
            costPerMille: 1.1,
            costPerPurchase: Nullable<Double>.value(1.1),
            costPerResult: Nullable<Double>.value(1.1),
            costPerSchedule: Nullable<Double>.value(1.1),
            costPerSubmittedApplication: Nullable<Double>.value(1.1),
            costPerUniqueClick: Nullable<Double>.value(1.1),
            costPerViewedContent: Nullable<Double>.value(1.1),
            createdAt: "created_at",
            creatives: [
                AdCreative(
                    crop: Nullable<AdCreativeCrop>.value(AdCreativeCrop(
                        height: 1.1,
                        width: 1.1,
                        x: 1.1,
                        y: 1.1
                    )),
                    format: Nullable<AdCreativeFormat>.value(AdCreativeFormat.square),
                    id: "id",
                    language: Nullable<String>.value("language"),
                    mediaType: Nullable<String>.value("media_type"),
                    sourceId: Nullable<String>.value("source_id"),
                    url: Nullable<String>.value("url")
                ),
                AdCreative(
                    crop: Nullable<AdCreativeCrop>.value(AdCreativeCrop(
                        height: 1.1,
                        width: 1.1,
                        x: 1.1,
                        y: 1.1
                    )),
                    format: Nullable<AdCreativeFormat>.value(AdCreativeFormat.square),
                    id: "id",
                    language: Nullable<String>.value("language"),
                    mediaType: Nullable<String>.value("media_type"),
                    sourceId: Nullable<String>.value("source_id"),
                    url: Nullable<String>.value("url")
                )
            ],
            customConversions: 1.1,
            customEventCounts: [
                "custom_event_counts": JSONValue.object(
                    [
                        "key": JSONValue.string("value")
                    ]
                )
            ],
            customEventValues: [
                "custom_event_values": JSONValue.object(
                    [
                        "key": JSONValue.string("value")
                    ]
                )
            ],
            declineNote: Nullable<String>.value("decline_note"),
            declineReason: Nullable<AdDeclineReason>.value(AdDeclineReason.offBrand),
            deliveryStatus: AdDeliveryStatus.rejected,
            descriptions: [
                AdText(
                    language: Nullable<String>.value("language"),
                    text: "text"
                ),
                AdText(
                    language: Nullable<String>.value("language"),
                    text: "text"
                )
            ],
            frequency: Nullable<Double>.value(1.1),
            headlines: [
                AdText(
                    language: Nullable<String>.value("language"),
                    text: "text"
                ),
                AdText(
                    language: Nullable<String>.value("language"),
                    text: "text"
                )
            ],
            id: "id",
            impressions: 1.1,
            issues: [
                AdPlatformIssue(
                    category: AdPlatformIssueCategory.information,
                    id: "id",
                    message: "message",
                    resourceId: Nullable<String>.value("resource_id"),
                    resourceType: AdPlatformIssueResourceType.adCampaign,
                    title: "title"
                ),
                AdPlatformIssue(
                    category: AdPlatformIssueCategory.information,
                    id: "id",
                    message: "message",
                    resourceId: Nullable<String>.value("resource_id"),
                    resourceType: AdPlatformIssueResourceType.adCampaign,
                    title: "title"
                )
            ],
            leadValue: 1.1,
            leads: 1.1,
            likes: 1.1,
            linkClicks: 1.1,
            postUrl: Nullable<String>.value("post_url"),
            primaryTexts: [
                AdText(
                    language: Nullable<String>.value("language"),
                    text: "text"
                ),
                AdText(
                    language: Nullable<String>.value("language"),
                    text: "text"
                )
            ],
            purchaseValue: 1.1,
            purchases: 1.1,
            reach: 1.1,
            referenceFiles: [
                File(
                    blurhash: Nullable<String>.value("blurhash"),
                    contentType: Nullable<String>.value("content_type"),
                    createdAt: "created_at",
                    durationSeconds: Nullable<Double>.value(1.1),
                    filename: Nullable<String>.value("filename"),
                    height: Nullable<Int>.value(1),
                    id: "id",
                    multipartChunkSize: Optional(Nullable<Int>.value(1)),
                    multipartUploadId: Optional(Nullable<String>.value("multipart_upload_id")),
                    multipartUploadUrls: Optional(Nullable<[FileMultipartUrl]>.value([
                        FileMultipartUrl(
                            partNumber: 1,
                            url: "url"
                        ),
                        FileMultipartUrl(
                            partNumber: 1,
                            url: "url"
                        )
                    ])),
                    object: "object",
                    optimizedUrl: Nullable<String>.value("optimized_url"),
                    removedByModeration: true,
                    size: Nullable<Int>.value(1),
                    uploadHeaders: Optional([
                        "upload_headers": JSONValue.object(
                            [
                                "key": JSONValue.string("value")
                            ]
                        )
                    ]),
                    uploadStatus: FileUploadStatus.pending,
                    uploadUrl: Optional(Nullable<String>.value("upload_url")),
                    url: Nullable<String>.value("url"),
                    visibility: FileVisibility.public,
                    waveformUrl: Nullable<String>.value("waveform_url"),
                    width: Nullable<Int>.value(1)
                ),
                File(
                    blurhash: Nullable<String>.value("blurhash"),
                    contentType: Nullable<String>.value("content_type"),
                    createdAt: "created_at",
                    durationSeconds: Nullable<Double>.value(1.1),
                    filename: Nullable<String>.value("filename"),
                    height: Nullable<Int>.value(1),
                    id: "id",
                    multipartChunkSize: Optional(Nullable<Int>.value(1)),
                    multipartUploadId: Optional(Nullable<String>.value("multipart_upload_id")),
                    multipartUploadUrls: Optional(Nullable<[FileMultipartUrl]>.value([
                        FileMultipartUrl(
                            partNumber: 1,
                            url: "url"
                        ),
                        FileMultipartUrl(
                            partNumber: 1,
                            url: "url"
                        )
                    ])),
                    object: "object",
                    optimizedUrl: Nullable<String>.value("optimized_url"),
                    removedByModeration: true,
                    size: Nullable<Int>.value(1),
                    uploadHeaders: Optional([
                        "upload_headers": JSONValue.object(
                            [
                                "key": JSONValue.string("value")
                            ]
                        )
                    ]),
                    uploadStatus: FileUploadStatus.pending,
                    uploadUrl: Optional(Nullable<String>.value("upload_url")),
                    url: Nullable<String>.value("url"),
                    visibility: FileVisibility.public,
                    waveformUrl: Nullable<String>.value("waveform_url"),
                    width: Nullable<Int>.value(1)
                )
            ],
            resultEvent: Nullable<AdResultEvent>.value(AdResultEvent.purchase),
            resultEventName: Nullable<String>.value("result_event_name"),
            results: Nullable<Double>.value(1.1),
            returnOnAdSpend: 1.1,
            scheduleValue: 1.1,
            schedules: 1.1,
            shares: 1.1,
            spend: 1.1,
            spendCurrency: Nullable<String>.value("spend_currency"),
            status: AdStatus.active,
            submittedApplicationValue: 1.1,
            submittedApplications: 1.1,
            title: Nullable<String>.value("title"),
            uniqueClickThroughRate: Nullable<Double>.value(1.1),
            uniqueClicks: 1.1,
            updatedAt: "updated_at",
            url: Nullable<String>.value("url"),
            urlParameters: [
                "url_parameters": JSONValue.object(
                    [
                        "key": JSONValue.string("value")
                    ]
                )
            ],
            viewedContentValue: 1.1,
            viewedContents: 1.1
        )
        let response = try await client.ads.decline(
            id: "id",
            request: .init(
                note: "x",
                reason: .offBrand
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func duplicate1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "data": [
                    {
                      "ad_campaign": {
                        "id": "adcamp_xxxxxxxxxxxxxx"
                      },
                      "ad_group": {
                        "id": "adcamp_xxxxxxxxxxxxxx"
                      },
                      "added_to_cart_value": 1850,
                      "added_to_carts": 74,
                      "appeal_available_at": "2026-01-01T12:00:00.000Z",
                      "call_to_action": "learn_more",
                      "click_through_rate": 0.0209,
                      "clicks": 1337,
                      "comments": 0,
                      "completed_registration_value": 95,
                      "completed_registrations": 19,
                      "contact_value": 175,
                      "contacts": 27,
                      "content_review": {
                        "blocked_by_website": false,
                        "status": "reviewed",
                        "tags": [
                          {
                            "blocking": true,
                            "locations": [
                              "creative"
                            ],
                            "message": "message",
                            "title": "title"
                          }
                        ]
                      },
                      "cost_per_added_to_cart": 6.515675675675676,
                      "cost_per_click": 0.45,
                      "cost_per_completed_registration": 25.37684210526316,
                      "cost_per_contact": 17.85777777777778,
                      "cost_per_lead": 3.984793388429752,
                      "cost_per_mille": 9.42,
                      "cost_per_purchase": 12.68842105263158,
                      "cost_per_result": 12.68842105263158,
                      "cost_per_schedule": 10.48173913043478,
                      "cost_per_submitted_application": 40.18,
                      "cost_per_unique_click": 0.48,
                      "cost_per_viewed_content": 0.2253084112149533,
                      "created_at": "2026-01-01T12:00:00.000Z",
                      "creatives": [
                        {
                          "crop": {
                            "height": 1000,
                            "width": 1000,
                            "x": 40,
                            "y": 0
                          },
                          "format": null,
                          "id": "file_xxxxxxxxxxxxxx",
                          "language": null,
                          "media_type": "image",
                          "source_id": "file_xxxxxxxxxxxxxx",
                          "url": "https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"
                        }
                      ],
                      "custom_conversions": 63,
                      "custom_event_counts": {
                        "booked_detail": 63
                      },
                      "custom_event_values": {
                        "booked_detail": 4820
                      },
                      "decline_note": "This promotes last year's cohort.",
                      "decline_reason": "off_brand",
                      "delivery_status": "rejected",
                      "descriptions": [
                        {
                          "language": null,
                          "text": "Austin's mobile detailers"
                        }
                      ],
                      "frequency": 1.1,
                      "headlines": [
                        {
                          "language": null,
                          "text": "Austin's mobile detailers"
                        }
                      ],
                      "id": "ad_xxxxxxxxxxxxxx",
                      "impressions": 51204,
                      "issues": [
                        {
                          "category": "information",
                          "id": "adiss_xxxxxxxxxxxxxx",
                          "message": "Your ad didn't pass our content review. Update it to follow our ad guidelines and resubmit.",
                          "resource_id": "ad_xxxxxxxxxxxxxx",
                          "resource_type": "ad_campaign",
                          "title": "Content review"
                        }
                      ],
                      "lead_value": 1180,
                      "leads": 121,
                      "likes": 0,
                      "link_clicks": 1071,
                      "post_url": "post_url",
                      "primary_texts": [
                        {
                          "language": null,
                          "text": "Austin's mobile detailers"
                        }
                      ],
                      "purchase_value": 9462,
                      "purchases": 38,
                      "reach": 0,
                      "reference_files": [
                        {
                          "blurhash": "LA6bDXT$E3b:R6i+RibEIWbp%ej1",
                          "content_type": "image/png",
                          "created_at": "2026-01-01T12:00:00.000Z",
                          "duration_seconds": null,
                          "filename": "coating-manual.pdf",
                          "height": 100,
                          "id": "file_xxxxxxxxxxxxxx",
                          "multipart_chunk_size": 5242880,
                          "multipart_upload_id": "upload-id",
                          "multipart_upload_urls": [
                            {
                              "part_number": 1,
                              "url": "https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf"
                            }
                          ],
                          "object": "file",
                          "optimized_url": null,
                          "removed_by_moderation": false,
                          "size": 76,
                          "upload_headers": {
                            "key": "value"
                          },
                          "upload_status": "pending",
                          "upload_url": "https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf",
                          "url": "https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx",
                          "visibility": "public",
                          "waveform_url": null,
                          "width": 100
                        }
                      ],
                      "result_event": "purchase",
                      "result_event_name": "booked_detail",
                      "results": 38,
                      "return_on_ad_spend": 19.62419113987058,
                      "schedule_value": 640,
                      "schedules": 46,
                      "shares": 0,
                      "spend": 482.16,
                      "spend_currency": "usd",
                      "status": "active",
                      "submitted_application_value": 300,
                      "submitted_applications": 12,
                      "title": "Hero video (Copy 1)",
                      "unique_click_through_rate": 1.1,
                      "unique_clicks": 1012,
                      "updated_at": "2026-01-01T12:00:00.000Z",
                      "url": "https://shinetime.example/ceramic-coating",
                      "url_parameters": {
                        "key": "value"
                      },
                      "viewed_content_value": 0,
                      "viewed_contents": 2140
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
        let expectedResponse = DuplicateAdsResponse(
            data: [
                Ad(
                    adCampaign: AdEntityReference(
                        id: "adcamp_xxxxxxxxxxxxxx"
                    ),
                    adGroup: AdEntityReference(
                        id: "adcamp_xxxxxxxxxxxxxx"
                    ),
                    addedToCartValue: 1850,
                    addedToCarts: 74,
                    appealAvailableAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
                    callToAction: Nullable<AdCallToAction>.value(AdCallToAction.learnMore),
                    clickThroughRate: 0.0209,
                    clicks: 1337,
                    comments: 0,
                    completedRegistrationValue: 95,
                    completedRegistrations: 19,
                    contactValue: 175,
                    contacts: 27,
                    contentReview: AdContentReview(
                        blockedByWebsite: false,
                        status: AdContentReviewStatus.reviewed,
                        tags: [
                            AdContentReviewTag(
                                blocking: true,
                                locations: [
                                    AdContentReviewTagLocationsItem.creative
                                ],
                                message: "message",
                                title: "title"
                            )
                        ]
                    ),
                    costPerAddedToCart: Nullable<Double>.value(6.515675675675676),
                    costPerClick: 0.45,
                    costPerCompletedRegistration: Nullable<Double>.value(25.37684210526316),
                    costPerContact: Nullable<Double>.value(17.85777777777778),
                    costPerLead: Nullable<Double>.value(3.984793388429752),
                    costPerMille: 9.42,
                    costPerPurchase: Nullable<Double>.value(12.68842105263158),
                    costPerResult: Nullable<Double>.value(12.68842105263158),
                    costPerSchedule: Nullable<Double>.value(10.48173913043478),
                    costPerSubmittedApplication: Nullable<Double>.value(40.18),
                    costPerUniqueClick: Nullable<Double>.value(0.48),
                    costPerViewedContent: Nullable<Double>.value(0.2253084112149533),
                    createdAt: "2026-01-01T12:00:00.000Z",
                    creatives: [
                        AdCreative(
                            crop: Nullable<AdCreativeCrop>.value(AdCreativeCrop(
                                height: 1000,
                                width: 1000,
                                x: 40,
                                y: 0
                            )),
                            format: .null,
                            id: "file_xxxxxxxxxxxxxx",
                            language: .null,
                            mediaType: Nullable<String>.value("image"),
                            sourceId: Nullable<String>.value("file_xxxxxxxxxxxxxx"),
                            url: Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx")
                        )
                    ],
                    customConversions: 63,
                    customEventCounts: [
                        "booked_detail": JSONValue.number(63)
                    ],
                    customEventValues: [
                        "booked_detail": JSONValue.number(4820)
                    ],
                    declineNote: Nullable<String>.value("This promotes last year's cohort."),
                    declineReason: Nullable<AdDeclineReason>.value(AdDeclineReason.offBrand),
                    deliveryStatus: AdDeliveryStatus.rejected,
                    descriptions: [
                        AdText(
                            language: .null,
                            text: "Austin's mobile detailers"
                        )
                    ],
                    frequency: Nullable<Double>.value(1.1),
                    headlines: [
                        AdText(
                            language: .null,
                            text: "Austin's mobile detailers"
                        )
                    ],
                    id: "ad_xxxxxxxxxxxxxx",
                    impressions: 51204,
                    issues: [
                        AdPlatformIssue(
                            category: AdPlatformIssueCategory.information,
                            id: "adiss_xxxxxxxxxxxxxx",
                            message: "Your ad didn't pass our content review. Update it to follow our ad guidelines and resubmit.",
                            resourceId: Nullable<String>.value("ad_xxxxxxxxxxxxxx"),
                            resourceType: AdPlatformIssueResourceType.adCampaign,
                            title: "Content review"
                        )
                    ],
                    leadValue: 1180,
                    leads: 121,
                    likes: 0,
                    linkClicks: 1071,
                    postUrl: Nullable<String>.value("post_url"),
                    primaryTexts: [
                        AdText(
                            language: .null,
                            text: "Austin's mobile detailers"
                        )
                    ],
                    purchaseValue: 9462,
                    purchases: 38,
                    reach: 0,
                    referenceFiles: [
                        File(
                            blurhash: Nullable<String>.value("LA6bDXT$E3b:R6i+RibEIWbp%ej1"),
                            contentType: Nullable<String>.value("image/png"),
                            createdAt: "2026-01-01T12:00:00.000Z",
                            durationSeconds: .null,
                            filename: Nullable<String>.value("coating-manual.pdf"),
                            height: Nullable<Int>.value(100),
                            id: "file_xxxxxxxxxxxxxx",
                            multipartChunkSize: Optional(Nullable<Int>.value(5242880)),
                            multipartUploadId: Optional(Nullable<String>.value("upload-id")),
                            multipartUploadUrls: Optional(Nullable<[FileMultipartUrl]>.value([
                                FileMultipartUrl(
                                    partNumber: 1,
                                    url: "https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf"
                                )
                            ])),
                            object: "file",
                            optimizedUrl: .null,
                            removedByModeration: false,
                            size: Nullable<Int>.value(76),
                            uploadHeaders: Optional([
                                "key": JSONValue.string("value")
                            ]),
                            uploadStatus: FileUploadStatus.pending,
                            uploadUrl: Optional(Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf")),
                            url: Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"),
                            visibility: FileVisibility.public,
                            waveformUrl: .null,
                            width: Nullable<Int>.value(100)
                        )
                    ],
                    resultEvent: Nullable<AdResultEvent>.value(AdResultEvent.purchase),
                    resultEventName: Nullable<String>.value("booked_detail"),
                    results: Nullable<Double>.value(38),
                    returnOnAdSpend: 19.62419113987058,
                    scheduleValue: 640,
                    schedules: 46,
                    shares: 0,
                    spend: 482.16,
                    spendCurrency: Nullable<String>.value("usd"),
                    status: AdStatus.active,
                    submittedApplicationValue: 300,
                    submittedApplications: 12,
                    title: Nullable<String>.value("Hero video (Copy 1)"),
                    uniqueClickThroughRate: Nullable<Double>.value(1.1),
                    uniqueClicks: 1012,
                    updatedAt: "2026-01-01T12:00:00.000Z",
                    url: Nullable<String>.value("https://shinetime.example/ceramic-coating"),
                    urlParameters: [
                        "key": JSONValue.string("value")
                    ],
                    viewedContentValue: 0,
                    viewedContents: 2140
                )
            ]
        )
        let response = try await client.ads.duplicate(
            id: "id",
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func duplicate2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "data": [
                    {
                      "ad_campaign": {
                        "id": "id"
                      },
                      "ad_group": {
                        "id": "id"
                      },
                      "added_to_cart_value": 1.1,
                      "added_to_carts": 1.1,
                      "appeal_available_at": "appeal_available_at",
                      "call_to_action": "learn_more",
                      "click_through_rate": 1.1,
                      "clicks": 1.1,
                      "comments": 1.1,
                      "completed_registration_value": 1.1,
                      "completed_registrations": 1.1,
                      "contact_value": 1.1,
                      "contacts": 1.1,
                      "content_review": {
                        "blocked_by_website": true,
                        "status": "reviewed",
                        "tags": [
                          {
                            "blocking": true,
                            "locations": [
                              "creative",
                              "creative"
                            ],
                            "message": "message",
                            "title": "title"
                          },
                          {
                            "blocking": true,
                            "locations": [
                              "creative",
                              "creative"
                            ],
                            "message": "message",
                            "title": "title"
                          }
                        ]
                      },
                      "cost_per_added_to_cart": 1.1,
                      "cost_per_click": 1.1,
                      "cost_per_completed_registration": 1.1,
                      "cost_per_contact": 1.1,
                      "cost_per_lead": 1.1,
                      "cost_per_mille": 1.1,
                      "cost_per_purchase": 1.1,
                      "cost_per_result": 1.1,
                      "cost_per_schedule": 1.1,
                      "cost_per_submitted_application": 1.1,
                      "cost_per_unique_click": 1.1,
                      "cost_per_viewed_content": 1.1,
                      "created_at": "created_at",
                      "creatives": [
                        {
                          "crop": {
                            "height": 1.1,
                            "width": 1.1,
                            "x": 1.1,
                            "y": 1.1
                          },
                          "format": "square",
                          "id": "id",
                          "language": "language",
                          "media_type": "media_type",
                          "source_id": "source_id",
                          "url": "url"
                        },
                        {
                          "crop": {
                            "height": 1.1,
                            "width": 1.1,
                            "x": 1.1,
                            "y": 1.1
                          },
                          "format": "square",
                          "id": "id",
                          "language": "language",
                          "media_type": "media_type",
                          "source_id": "source_id",
                          "url": "url"
                        }
                      ],
                      "custom_conversions": 1.1,
                      "custom_event_counts": {
                        "custom_event_counts": {
                          "key": "value"
                        }
                      },
                      "custom_event_values": {
                        "custom_event_values": {
                          "key": "value"
                        }
                      },
                      "decline_note": "decline_note",
                      "decline_reason": "off_brand",
                      "delivery_status": "rejected",
                      "descriptions": [
                        {
                          "language": "language",
                          "text": "text"
                        },
                        {
                          "language": "language",
                          "text": "text"
                        }
                      ],
                      "frequency": 1.1,
                      "headlines": [
                        {
                          "language": "language",
                          "text": "text"
                        },
                        {
                          "language": "language",
                          "text": "text"
                        }
                      ],
                      "id": "id",
                      "impressions": 1.1,
                      "issues": [
                        {
                          "category": "information",
                          "id": "id",
                          "message": "message",
                          "resource_id": "resource_id",
                          "resource_type": "ad_campaign",
                          "title": "title"
                        },
                        {
                          "category": "information",
                          "id": "id",
                          "message": "message",
                          "resource_id": "resource_id",
                          "resource_type": "ad_campaign",
                          "title": "title"
                        }
                      ],
                      "lead_value": 1.1,
                      "leads": 1.1,
                      "likes": 1.1,
                      "link_clicks": 1.1,
                      "post_url": "post_url",
                      "primary_texts": [
                        {
                          "language": "language",
                          "text": "text"
                        },
                        {
                          "language": "language",
                          "text": "text"
                        }
                      ],
                      "purchase_value": 1.1,
                      "purchases": 1.1,
                      "reach": 1.1,
                      "reference_files": [
                        {
                          "blurhash": "blurhash",
                          "content_type": "content_type",
                          "created_at": "created_at",
                          "duration_seconds": 1.1,
                          "filename": "filename",
                          "height": 1,
                          "id": "id",
                          "multipart_chunk_size": 1,
                          "multipart_upload_id": "multipart_upload_id",
                          "multipart_upload_urls": [
                            {
                              "part_number": 1,
                              "url": "url"
                            },
                            {
                              "part_number": 1,
                              "url": "url"
                            }
                          ],
                          "object": "object",
                          "optimized_url": "optimized_url",
                          "removed_by_moderation": true,
                          "size": 1,
                          "upload_headers": {
                            "upload_headers": {
                              "key": "value"
                            }
                          },
                          "upload_status": "pending",
                          "upload_url": "upload_url",
                          "url": "url",
                          "visibility": "public",
                          "waveform_url": "waveform_url",
                          "width": 1
                        },
                        {
                          "blurhash": "blurhash",
                          "content_type": "content_type",
                          "created_at": "created_at",
                          "duration_seconds": 1.1,
                          "filename": "filename",
                          "height": 1,
                          "id": "id",
                          "multipart_chunk_size": 1,
                          "multipart_upload_id": "multipart_upload_id",
                          "multipart_upload_urls": [
                            {
                              "part_number": 1,
                              "url": "url"
                            },
                            {
                              "part_number": 1,
                              "url": "url"
                            }
                          ],
                          "object": "object",
                          "optimized_url": "optimized_url",
                          "removed_by_moderation": true,
                          "size": 1,
                          "upload_headers": {
                            "upload_headers": {
                              "key": "value"
                            }
                          },
                          "upload_status": "pending",
                          "upload_url": "upload_url",
                          "url": "url",
                          "visibility": "public",
                          "waveform_url": "waveform_url",
                          "width": 1
                        }
                      ],
                      "result_event": "purchase",
                      "result_event_name": "result_event_name",
                      "results": 1.1,
                      "return_on_ad_spend": 1.1,
                      "schedule_value": 1.1,
                      "schedules": 1.1,
                      "shares": 1.1,
                      "spend": 1.1,
                      "spend_currency": "spend_currency",
                      "status": "active",
                      "submitted_application_value": 1.1,
                      "submitted_applications": 1.1,
                      "title": "title",
                      "unique_click_through_rate": 1.1,
                      "unique_clicks": 1.1,
                      "updated_at": "updated_at",
                      "url": "url",
                      "url_parameters": {
                        "url_parameters": {
                          "key": "value"
                        }
                      },
                      "viewed_content_value": 1.1,
                      "viewed_contents": 1.1
                    },
                    {
                      "ad_campaign": {
                        "id": "id"
                      },
                      "ad_group": {
                        "id": "id"
                      },
                      "added_to_cart_value": 1.1,
                      "added_to_carts": 1.1,
                      "appeal_available_at": "appeal_available_at",
                      "call_to_action": "learn_more",
                      "click_through_rate": 1.1,
                      "clicks": 1.1,
                      "comments": 1.1,
                      "completed_registration_value": 1.1,
                      "completed_registrations": 1.1,
                      "contact_value": 1.1,
                      "contacts": 1.1,
                      "content_review": {
                        "blocked_by_website": true,
                        "status": "reviewed",
                        "tags": [
                          {
                            "blocking": true,
                            "locations": [
                              "creative",
                              "creative"
                            ],
                            "message": "message",
                            "title": "title"
                          },
                          {
                            "blocking": true,
                            "locations": [
                              "creative",
                              "creative"
                            ],
                            "message": "message",
                            "title": "title"
                          }
                        ]
                      },
                      "cost_per_added_to_cart": 1.1,
                      "cost_per_click": 1.1,
                      "cost_per_completed_registration": 1.1,
                      "cost_per_contact": 1.1,
                      "cost_per_lead": 1.1,
                      "cost_per_mille": 1.1,
                      "cost_per_purchase": 1.1,
                      "cost_per_result": 1.1,
                      "cost_per_schedule": 1.1,
                      "cost_per_submitted_application": 1.1,
                      "cost_per_unique_click": 1.1,
                      "cost_per_viewed_content": 1.1,
                      "created_at": "created_at",
                      "creatives": [
                        {
                          "crop": {
                            "height": 1.1,
                            "width": 1.1,
                            "x": 1.1,
                            "y": 1.1
                          },
                          "format": "square",
                          "id": "id",
                          "language": "language",
                          "media_type": "media_type",
                          "source_id": "source_id",
                          "url": "url"
                        },
                        {
                          "crop": {
                            "height": 1.1,
                            "width": 1.1,
                            "x": 1.1,
                            "y": 1.1
                          },
                          "format": "square",
                          "id": "id",
                          "language": "language",
                          "media_type": "media_type",
                          "source_id": "source_id",
                          "url": "url"
                        }
                      ],
                      "custom_conversions": 1.1,
                      "custom_event_counts": {
                        "custom_event_counts": {
                          "key": "value"
                        }
                      },
                      "custom_event_values": {
                        "custom_event_values": {
                          "key": "value"
                        }
                      },
                      "decline_note": "decline_note",
                      "decline_reason": "off_brand",
                      "delivery_status": "rejected",
                      "descriptions": [
                        {
                          "language": "language",
                          "text": "text"
                        },
                        {
                          "language": "language",
                          "text": "text"
                        }
                      ],
                      "frequency": 1.1,
                      "headlines": [
                        {
                          "language": "language",
                          "text": "text"
                        },
                        {
                          "language": "language",
                          "text": "text"
                        }
                      ],
                      "id": "id",
                      "impressions": 1.1,
                      "issues": [
                        {
                          "category": "information",
                          "id": "id",
                          "message": "message",
                          "resource_id": "resource_id",
                          "resource_type": "ad_campaign",
                          "title": "title"
                        },
                        {
                          "category": "information",
                          "id": "id",
                          "message": "message",
                          "resource_id": "resource_id",
                          "resource_type": "ad_campaign",
                          "title": "title"
                        }
                      ],
                      "lead_value": 1.1,
                      "leads": 1.1,
                      "likes": 1.1,
                      "link_clicks": 1.1,
                      "post_url": "post_url",
                      "primary_texts": [
                        {
                          "language": "language",
                          "text": "text"
                        },
                        {
                          "language": "language",
                          "text": "text"
                        }
                      ],
                      "purchase_value": 1.1,
                      "purchases": 1.1,
                      "reach": 1.1,
                      "reference_files": [
                        {
                          "blurhash": "blurhash",
                          "content_type": "content_type",
                          "created_at": "created_at",
                          "duration_seconds": 1.1,
                          "filename": "filename",
                          "height": 1,
                          "id": "id",
                          "multipart_chunk_size": 1,
                          "multipart_upload_id": "multipart_upload_id",
                          "multipart_upload_urls": [
                            {
                              "part_number": 1,
                              "url": "url"
                            },
                            {
                              "part_number": 1,
                              "url": "url"
                            }
                          ],
                          "object": "object",
                          "optimized_url": "optimized_url",
                          "removed_by_moderation": true,
                          "size": 1,
                          "upload_headers": {
                            "upload_headers": {
                              "key": "value"
                            }
                          },
                          "upload_status": "pending",
                          "upload_url": "upload_url",
                          "url": "url",
                          "visibility": "public",
                          "waveform_url": "waveform_url",
                          "width": 1
                        },
                        {
                          "blurhash": "blurhash",
                          "content_type": "content_type",
                          "created_at": "created_at",
                          "duration_seconds": 1.1,
                          "filename": "filename",
                          "height": 1,
                          "id": "id",
                          "multipart_chunk_size": 1,
                          "multipart_upload_id": "multipart_upload_id",
                          "multipart_upload_urls": [
                            {
                              "part_number": 1,
                              "url": "url"
                            },
                            {
                              "part_number": 1,
                              "url": "url"
                            }
                          ],
                          "object": "object",
                          "optimized_url": "optimized_url",
                          "removed_by_moderation": true,
                          "size": 1,
                          "upload_headers": {
                            "upload_headers": {
                              "key": "value"
                            }
                          },
                          "upload_status": "pending",
                          "upload_url": "upload_url",
                          "url": "url",
                          "visibility": "public",
                          "waveform_url": "waveform_url",
                          "width": 1
                        }
                      ],
                      "result_event": "purchase",
                      "result_event_name": "result_event_name",
                      "results": 1.1,
                      "return_on_ad_spend": 1.1,
                      "schedule_value": 1.1,
                      "schedules": 1.1,
                      "shares": 1.1,
                      "spend": 1.1,
                      "spend_currency": "spend_currency",
                      "status": "active",
                      "submitted_application_value": 1.1,
                      "submitted_applications": 1.1,
                      "title": "title",
                      "unique_click_through_rate": 1.1,
                      "unique_clicks": 1.1,
                      "updated_at": "updated_at",
                      "url": "url",
                      "url_parameters": {
                        "url_parameters": {
                          "key": "value"
                        }
                      },
                      "viewed_content_value": 1.1,
                      "viewed_contents": 1.1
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
        let expectedResponse = DuplicateAdsResponse(
            data: [
                Ad(
                    adCampaign: AdEntityReference(
                        id: "id"
                    ),
                    adGroup: AdEntityReference(
                        id: "id"
                    ),
                    addedToCartValue: 1.1,
                    addedToCarts: 1.1,
                    appealAvailableAt: Nullable<String>.value("appeal_available_at"),
                    callToAction: Nullable<AdCallToAction>.value(AdCallToAction.learnMore),
                    clickThroughRate: 1.1,
                    clicks: 1.1,
                    comments: 1.1,
                    completedRegistrationValue: 1.1,
                    completedRegistrations: 1.1,
                    contactValue: 1.1,
                    contacts: 1.1,
                    contentReview: AdContentReview(
                        blockedByWebsite: true,
                        status: AdContentReviewStatus.reviewed,
                        tags: [
                            AdContentReviewTag(
                                blocking: true,
                                locations: [
                                    AdContentReviewTagLocationsItem.creative,
                                    AdContentReviewTagLocationsItem.creative
                                ],
                                message: "message",
                                title: "title"
                            ),
                            AdContentReviewTag(
                                blocking: true,
                                locations: [
                                    AdContentReviewTagLocationsItem.creative,
                                    AdContentReviewTagLocationsItem.creative
                                ],
                                message: "message",
                                title: "title"
                            )
                        ]
                    ),
                    costPerAddedToCart: Nullable<Double>.value(1.1),
                    costPerClick: 1.1,
                    costPerCompletedRegistration: Nullable<Double>.value(1.1),
                    costPerContact: Nullable<Double>.value(1.1),
                    costPerLead: Nullable<Double>.value(1.1),
                    costPerMille: 1.1,
                    costPerPurchase: Nullable<Double>.value(1.1),
                    costPerResult: Nullable<Double>.value(1.1),
                    costPerSchedule: Nullable<Double>.value(1.1),
                    costPerSubmittedApplication: Nullable<Double>.value(1.1),
                    costPerUniqueClick: Nullable<Double>.value(1.1),
                    costPerViewedContent: Nullable<Double>.value(1.1),
                    createdAt: "created_at",
                    creatives: [
                        AdCreative(
                            crop: Nullable<AdCreativeCrop>.value(AdCreativeCrop(
                                height: 1.1,
                                width: 1.1,
                                x: 1.1,
                                y: 1.1
                            )),
                            format: Nullable<AdCreativeFormat>.value(AdCreativeFormat.square),
                            id: "id",
                            language: Nullable<String>.value("language"),
                            mediaType: Nullable<String>.value("media_type"),
                            sourceId: Nullable<String>.value("source_id"),
                            url: Nullable<String>.value("url")
                        ),
                        AdCreative(
                            crop: Nullable<AdCreativeCrop>.value(AdCreativeCrop(
                                height: 1.1,
                                width: 1.1,
                                x: 1.1,
                                y: 1.1
                            )),
                            format: Nullable<AdCreativeFormat>.value(AdCreativeFormat.square),
                            id: "id",
                            language: Nullable<String>.value("language"),
                            mediaType: Nullable<String>.value("media_type"),
                            sourceId: Nullable<String>.value("source_id"),
                            url: Nullable<String>.value("url")
                        )
                    ],
                    customConversions: 1.1,
                    customEventCounts: [
                        "custom_event_counts": JSONValue.object(
                            [
                                "key": JSONValue.string("value")
                            ]
                        )
                    ],
                    customEventValues: [
                        "custom_event_values": JSONValue.object(
                            [
                                "key": JSONValue.string("value")
                            ]
                        )
                    ],
                    declineNote: Nullable<String>.value("decline_note"),
                    declineReason: Nullable<AdDeclineReason>.value(AdDeclineReason.offBrand),
                    deliveryStatus: AdDeliveryStatus.rejected,
                    descriptions: [
                        AdText(
                            language: Nullable<String>.value("language"),
                            text: "text"
                        ),
                        AdText(
                            language: Nullable<String>.value("language"),
                            text: "text"
                        )
                    ],
                    frequency: Nullable<Double>.value(1.1),
                    headlines: [
                        AdText(
                            language: Nullable<String>.value("language"),
                            text: "text"
                        ),
                        AdText(
                            language: Nullable<String>.value("language"),
                            text: "text"
                        )
                    ],
                    id: "id",
                    impressions: 1.1,
                    issues: [
                        AdPlatformIssue(
                            category: AdPlatformIssueCategory.information,
                            id: "id",
                            message: "message",
                            resourceId: Nullable<String>.value("resource_id"),
                            resourceType: AdPlatformIssueResourceType.adCampaign,
                            title: "title"
                        ),
                        AdPlatformIssue(
                            category: AdPlatformIssueCategory.information,
                            id: "id",
                            message: "message",
                            resourceId: Nullable<String>.value("resource_id"),
                            resourceType: AdPlatformIssueResourceType.adCampaign,
                            title: "title"
                        )
                    ],
                    leadValue: 1.1,
                    leads: 1.1,
                    likes: 1.1,
                    linkClicks: 1.1,
                    postUrl: Nullable<String>.value("post_url"),
                    primaryTexts: [
                        AdText(
                            language: Nullable<String>.value("language"),
                            text: "text"
                        ),
                        AdText(
                            language: Nullable<String>.value("language"),
                            text: "text"
                        )
                    ],
                    purchaseValue: 1.1,
                    purchases: 1.1,
                    reach: 1.1,
                    referenceFiles: [
                        File(
                            blurhash: Nullable<String>.value("blurhash"),
                            contentType: Nullable<String>.value("content_type"),
                            createdAt: "created_at",
                            durationSeconds: Nullable<Double>.value(1.1),
                            filename: Nullable<String>.value("filename"),
                            height: Nullable<Int>.value(1),
                            id: "id",
                            multipartChunkSize: Optional(Nullable<Int>.value(1)),
                            multipartUploadId: Optional(Nullable<String>.value("multipart_upload_id")),
                            multipartUploadUrls: Optional(Nullable<[FileMultipartUrl]>.value([
                                FileMultipartUrl(
                                    partNumber: 1,
                                    url: "url"
                                ),
                                FileMultipartUrl(
                                    partNumber: 1,
                                    url: "url"
                                )
                            ])),
                            object: "object",
                            optimizedUrl: Nullable<String>.value("optimized_url"),
                            removedByModeration: true,
                            size: Nullable<Int>.value(1),
                            uploadHeaders: Optional([
                                "upload_headers": JSONValue.object(
                                    [
                                        "key": JSONValue.string("value")
                                    ]
                                )
                            ]),
                            uploadStatus: FileUploadStatus.pending,
                            uploadUrl: Optional(Nullable<String>.value("upload_url")),
                            url: Nullable<String>.value("url"),
                            visibility: FileVisibility.public,
                            waveformUrl: Nullable<String>.value("waveform_url"),
                            width: Nullable<Int>.value(1)
                        ),
                        File(
                            blurhash: Nullable<String>.value("blurhash"),
                            contentType: Nullable<String>.value("content_type"),
                            createdAt: "created_at",
                            durationSeconds: Nullable<Double>.value(1.1),
                            filename: Nullable<String>.value("filename"),
                            height: Nullable<Int>.value(1),
                            id: "id",
                            multipartChunkSize: Optional(Nullable<Int>.value(1)),
                            multipartUploadId: Optional(Nullable<String>.value("multipart_upload_id")),
                            multipartUploadUrls: Optional(Nullable<[FileMultipartUrl]>.value([
                                FileMultipartUrl(
                                    partNumber: 1,
                                    url: "url"
                                ),
                                FileMultipartUrl(
                                    partNumber: 1,
                                    url: "url"
                                )
                            ])),
                            object: "object",
                            optimizedUrl: Nullable<String>.value("optimized_url"),
                            removedByModeration: true,
                            size: Nullable<Int>.value(1),
                            uploadHeaders: Optional([
                                "upload_headers": JSONValue.object(
                                    [
                                        "key": JSONValue.string("value")
                                    ]
                                )
                            ]),
                            uploadStatus: FileUploadStatus.pending,
                            uploadUrl: Optional(Nullable<String>.value("upload_url")),
                            url: Nullable<String>.value("url"),
                            visibility: FileVisibility.public,
                            waveformUrl: Nullable<String>.value("waveform_url"),
                            width: Nullable<Int>.value(1)
                        )
                    ],
                    resultEvent: Nullable<AdResultEvent>.value(AdResultEvent.purchase),
                    resultEventName: Nullable<String>.value("result_event_name"),
                    results: Nullable<Double>.value(1.1),
                    returnOnAdSpend: 1.1,
                    scheduleValue: 1.1,
                    schedules: 1.1,
                    shares: 1.1,
                    spend: 1.1,
                    spendCurrency: Nullable<String>.value("spend_currency"),
                    status: AdStatus.active,
                    submittedApplicationValue: 1.1,
                    submittedApplications: 1.1,
                    title: Nullable<String>.value("title"),
                    uniqueClickThroughRate: Nullable<Double>.value(1.1),
                    uniqueClicks: 1.1,
                    updatedAt: "updated_at",
                    url: Nullable<String>.value("url"),
                    urlParameters: [
                        "url_parameters": JSONValue.object(
                            [
                                "key": JSONValue.string("value")
                            ]
                        )
                    ],
                    viewedContentValue: 1.1,
                    viewedContents: 1.1
                ),
                Ad(
                    adCampaign: AdEntityReference(
                        id: "id"
                    ),
                    adGroup: AdEntityReference(
                        id: "id"
                    ),
                    addedToCartValue: 1.1,
                    addedToCarts: 1.1,
                    appealAvailableAt: Nullable<String>.value("appeal_available_at"),
                    callToAction: Nullable<AdCallToAction>.value(AdCallToAction.learnMore),
                    clickThroughRate: 1.1,
                    clicks: 1.1,
                    comments: 1.1,
                    completedRegistrationValue: 1.1,
                    completedRegistrations: 1.1,
                    contactValue: 1.1,
                    contacts: 1.1,
                    contentReview: AdContentReview(
                        blockedByWebsite: true,
                        status: AdContentReviewStatus.reviewed,
                        tags: [
                            AdContentReviewTag(
                                blocking: true,
                                locations: [
                                    AdContentReviewTagLocationsItem.creative,
                                    AdContentReviewTagLocationsItem.creative
                                ],
                                message: "message",
                                title: "title"
                            ),
                            AdContentReviewTag(
                                blocking: true,
                                locations: [
                                    AdContentReviewTagLocationsItem.creative,
                                    AdContentReviewTagLocationsItem.creative
                                ],
                                message: "message",
                                title: "title"
                            )
                        ]
                    ),
                    costPerAddedToCart: Nullable<Double>.value(1.1),
                    costPerClick: 1.1,
                    costPerCompletedRegistration: Nullable<Double>.value(1.1),
                    costPerContact: Nullable<Double>.value(1.1),
                    costPerLead: Nullable<Double>.value(1.1),
                    costPerMille: 1.1,
                    costPerPurchase: Nullable<Double>.value(1.1),
                    costPerResult: Nullable<Double>.value(1.1),
                    costPerSchedule: Nullable<Double>.value(1.1),
                    costPerSubmittedApplication: Nullable<Double>.value(1.1),
                    costPerUniqueClick: Nullable<Double>.value(1.1),
                    costPerViewedContent: Nullable<Double>.value(1.1),
                    createdAt: "created_at",
                    creatives: [
                        AdCreative(
                            crop: Nullable<AdCreativeCrop>.value(AdCreativeCrop(
                                height: 1.1,
                                width: 1.1,
                                x: 1.1,
                                y: 1.1
                            )),
                            format: Nullable<AdCreativeFormat>.value(AdCreativeFormat.square),
                            id: "id",
                            language: Nullable<String>.value("language"),
                            mediaType: Nullable<String>.value("media_type"),
                            sourceId: Nullable<String>.value("source_id"),
                            url: Nullable<String>.value("url")
                        ),
                        AdCreative(
                            crop: Nullable<AdCreativeCrop>.value(AdCreativeCrop(
                                height: 1.1,
                                width: 1.1,
                                x: 1.1,
                                y: 1.1
                            )),
                            format: Nullable<AdCreativeFormat>.value(AdCreativeFormat.square),
                            id: "id",
                            language: Nullable<String>.value("language"),
                            mediaType: Nullable<String>.value("media_type"),
                            sourceId: Nullable<String>.value("source_id"),
                            url: Nullable<String>.value("url")
                        )
                    ],
                    customConversions: 1.1,
                    customEventCounts: [
                        "custom_event_counts": JSONValue.object(
                            [
                                "key": JSONValue.string("value")
                            ]
                        )
                    ],
                    customEventValues: [
                        "custom_event_values": JSONValue.object(
                            [
                                "key": JSONValue.string("value")
                            ]
                        )
                    ],
                    declineNote: Nullable<String>.value("decline_note"),
                    declineReason: Nullable<AdDeclineReason>.value(AdDeclineReason.offBrand),
                    deliveryStatus: AdDeliveryStatus.rejected,
                    descriptions: [
                        AdText(
                            language: Nullable<String>.value("language"),
                            text: "text"
                        ),
                        AdText(
                            language: Nullable<String>.value("language"),
                            text: "text"
                        )
                    ],
                    frequency: Nullable<Double>.value(1.1),
                    headlines: [
                        AdText(
                            language: Nullable<String>.value("language"),
                            text: "text"
                        ),
                        AdText(
                            language: Nullable<String>.value("language"),
                            text: "text"
                        )
                    ],
                    id: "id",
                    impressions: 1.1,
                    issues: [
                        AdPlatformIssue(
                            category: AdPlatformIssueCategory.information,
                            id: "id",
                            message: "message",
                            resourceId: Nullable<String>.value("resource_id"),
                            resourceType: AdPlatformIssueResourceType.adCampaign,
                            title: "title"
                        ),
                        AdPlatformIssue(
                            category: AdPlatformIssueCategory.information,
                            id: "id",
                            message: "message",
                            resourceId: Nullable<String>.value("resource_id"),
                            resourceType: AdPlatformIssueResourceType.adCampaign,
                            title: "title"
                        )
                    ],
                    leadValue: 1.1,
                    leads: 1.1,
                    likes: 1.1,
                    linkClicks: 1.1,
                    postUrl: Nullable<String>.value("post_url"),
                    primaryTexts: [
                        AdText(
                            language: Nullable<String>.value("language"),
                            text: "text"
                        ),
                        AdText(
                            language: Nullable<String>.value("language"),
                            text: "text"
                        )
                    ],
                    purchaseValue: 1.1,
                    purchases: 1.1,
                    reach: 1.1,
                    referenceFiles: [
                        File(
                            blurhash: Nullable<String>.value("blurhash"),
                            contentType: Nullable<String>.value("content_type"),
                            createdAt: "created_at",
                            durationSeconds: Nullable<Double>.value(1.1),
                            filename: Nullable<String>.value("filename"),
                            height: Nullable<Int>.value(1),
                            id: "id",
                            multipartChunkSize: Optional(Nullable<Int>.value(1)),
                            multipartUploadId: Optional(Nullable<String>.value("multipart_upload_id")),
                            multipartUploadUrls: Optional(Nullable<[FileMultipartUrl]>.value([
                                FileMultipartUrl(
                                    partNumber: 1,
                                    url: "url"
                                ),
                                FileMultipartUrl(
                                    partNumber: 1,
                                    url: "url"
                                )
                            ])),
                            object: "object",
                            optimizedUrl: Nullable<String>.value("optimized_url"),
                            removedByModeration: true,
                            size: Nullable<Int>.value(1),
                            uploadHeaders: Optional([
                                "upload_headers": JSONValue.object(
                                    [
                                        "key": JSONValue.string("value")
                                    ]
                                )
                            ]),
                            uploadStatus: FileUploadStatus.pending,
                            uploadUrl: Optional(Nullable<String>.value("upload_url")),
                            url: Nullable<String>.value("url"),
                            visibility: FileVisibility.public,
                            waveformUrl: Nullable<String>.value("waveform_url"),
                            width: Nullable<Int>.value(1)
                        ),
                        File(
                            blurhash: Nullable<String>.value("blurhash"),
                            contentType: Nullable<String>.value("content_type"),
                            createdAt: "created_at",
                            durationSeconds: Nullable<Double>.value(1.1),
                            filename: Nullable<String>.value("filename"),
                            height: Nullable<Int>.value(1),
                            id: "id",
                            multipartChunkSize: Optional(Nullable<Int>.value(1)),
                            multipartUploadId: Optional(Nullable<String>.value("multipart_upload_id")),
                            multipartUploadUrls: Optional(Nullable<[FileMultipartUrl]>.value([
                                FileMultipartUrl(
                                    partNumber: 1,
                                    url: "url"
                                ),
                                FileMultipartUrl(
                                    partNumber: 1,
                                    url: "url"
                                )
                            ])),
                            object: "object",
                            optimizedUrl: Nullable<String>.value("optimized_url"),
                            removedByModeration: true,
                            size: Nullable<Int>.value(1),
                            uploadHeaders: Optional([
                                "upload_headers": JSONValue.object(
                                    [
                                        "key": JSONValue.string("value")
                                    ]
                                )
                            ]),
                            uploadStatus: FileUploadStatus.pending,
                            uploadUrl: Optional(Nullable<String>.value("upload_url")),
                            url: Nullable<String>.value("url"),
                            visibility: FileVisibility.public,
                            waveformUrl: Nullable<String>.value("waveform_url"),
                            width: Nullable<Int>.value(1)
                        )
                    ],
                    resultEvent: Nullable<AdResultEvent>.value(AdResultEvent.purchase),
                    resultEventName: Nullable<String>.value("result_event_name"),
                    results: Nullable<Double>.value(1.1),
                    returnOnAdSpend: 1.1,
                    scheduleValue: 1.1,
                    schedules: 1.1,
                    shares: 1.1,
                    spend: 1.1,
                    spendCurrency: Nullable<String>.value("spend_currency"),
                    status: AdStatus.active,
                    submittedApplicationValue: 1.1,
                    submittedApplications: 1.1,
                    title: Nullable<String>.value("title"),
                    uniqueClickThroughRate: Nullable<Double>.value(1.1),
                    uniqueClicks: 1.1,
                    updatedAt: "updated_at",
                    url: Nullable<String>.value("url"),
                    urlParameters: [
                        "url_parameters": JSONValue.object(
                            [
                                "key": JSONValue.string("value")
                            ]
                        )
                    ],
                    viewedContentValue: 1.1,
                    viewedContents: 1.1
                )
            ]
        )
        let response = try await client.ads.duplicate(
            id: "id",
            request: .init(),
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
                  "ad_campaign": {
                    "id": "adcamp_xxxxxxxxxxxxxx"
                  },
                  "ad_group": {
                    "id": "adcamp_xxxxxxxxxxxxxx"
                  },
                  "added_to_cart_value": 1850,
                  "added_to_carts": 74,
                  "appeal_available_at": "2026-01-01T12:00:00.000Z",
                  "call_to_action": "learn_more",
                  "click_through_rate": 0.0209,
                  "clicks": 1337,
                  "comments": 0,
                  "completed_registration_value": 95,
                  "completed_registrations": 19,
                  "contact_value": 175,
                  "contacts": 27,
                  "content_review": {
                    "blocked_by_website": false,
                    "status": "reviewed",
                    "tags": [
                      {
                        "blocking": true,
                        "locations": [
                          "creative"
                        ],
                        "message": "message",
                        "title": "title"
                      }
                    ]
                  },
                  "cost_per_added_to_cart": 6.515675675675676,
                  "cost_per_click": 0.45,
                  "cost_per_completed_registration": 25.37684210526316,
                  "cost_per_contact": 17.85777777777778,
                  "cost_per_lead": 3.984793388429752,
                  "cost_per_mille": 9.42,
                  "cost_per_purchase": 12.68842105263158,
                  "cost_per_result": 12.68842105263158,
                  "cost_per_schedule": 10.48173913043478,
                  "cost_per_submitted_application": 40.18,
                  "cost_per_unique_click": 0.48,
                  "cost_per_viewed_content": 0.2253084112149533,
                  "created_at": "2026-01-01T12:00:00.000Z",
                  "creatives": [
                    {
                      "crop": {
                        "height": 1000,
                        "width": 1000,
                        "x": 40,
                        "y": 0
                      },
                      "format": "square",
                      "id": "file_xxxxxxxxxxxxxx",
                      "language": "language",
                      "media_type": "image",
                      "source_id": "file_xxxxxxxxxxxxxx",
                      "url": "https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"
                    }
                  ],
                  "custom_conversions": 63,
                  "custom_event_counts": {
                    "booked_detail": 63
                  },
                  "custom_event_values": {
                    "booked_detail": 4820
                  },
                  "decline_note": "This promotes last year's cohort.",
                  "decline_reason": "off_brand",
                  "delivery_status": "rejected",
                  "descriptions": [
                    {
                      "language": "language",
                      "text": "Austin's mobile detailers"
                    }
                  ],
                  "frequency": 1.1,
                  "headlines": [
                    {
                      "language": "language",
                      "text": "Austin's mobile detailers"
                    }
                  ],
                  "id": "ad_xxxxxxxxxxxxxx",
                  "impressions": 51204,
                  "issues": [
                    {
                      "category": "information",
                      "id": "adiss_xxxxxxxxxxxxxx",
                      "message": "Your ad didn't pass our content review. Update it to follow our ad guidelines and resubmit.",
                      "resource_id": "ad_xxxxxxxxxxxxxx",
                      "resource_type": "ad_campaign",
                      "title": "Content review"
                    }
                  ],
                  "lead_value": 1180,
                  "leads": 121,
                  "likes": 0,
                  "link_clicks": 1071,
                  "post_url": "post_url",
                  "primary_texts": [
                    {
                      "language": "language",
                      "text": "Austin's mobile detailers"
                    }
                  ],
                  "purchase_value": 9462,
                  "purchases": 38,
                  "reach": 0,
                  "reference_files": [
                    {
                      "blurhash": "LA6bDXT$E3b:R6i+RibEIWbp%ej1",
                      "content_type": "image/png",
                      "created_at": "2026-01-01T12:00:00.000Z",
                      "duration_seconds": 1.1,
                      "filename": "coating-manual.pdf",
                      "height": 100,
                      "id": "file_xxxxxxxxxxxxxx",
                      "multipart_chunk_size": 5242880,
                      "multipart_upload_id": "upload-id",
                      "multipart_upload_urls": [
                        {
                          "part_number": 1,
                          "url": "https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf"
                        }
                      ],
                      "object": "file",
                      "optimized_url": "optimized_url",
                      "removed_by_moderation": false,
                      "size": 76,
                      "upload_headers": {
                        "key": "value"
                      },
                      "upload_status": "pending",
                      "upload_url": "https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf",
                      "url": "https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx",
                      "visibility": "public",
                      "waveform_url": "waveform_url",
                      "width": 100
                    }
                  ],
                  "result_event": "purchase",
                  "result_event_name": "booked_detail",
                  "results": 38,
                  "return_on_ad_spend": 19.62419113987058,
                  "schedule_value": 640,
                  "schedules": 46,
                  "shares": 0,
                  "spend": 482.16,
                  "spend_currency": "usd",
                  "status": "active",
                  "submitted_application_value": 300,
                  "submitted_applications": 12,
                  "title": "Hero video (Copy 1)",
                  "unique_click_through_rate": 1.1,
                  "unique_clicks": 1012,
                  "updated_at": "2026-01-01T12:00:00.000Z",
                  "url": "https://shinetime.example/ceramic-coating",
                  "url_parameters": {
                    "key": "value"
                  },
                  "viewed_content_value": 0,
                  "viewed_contents": 2140
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = Ad(
            adCampaign: AdEntityReference(
                id: "adcamp_xxxxxxxxxxxxxx"
            ),
            adGroup: AdEntityReference(
                id: "adcamp_xxxxxxxxxxxxxx"
            ),
            addedToCartValue: 1850,
            addedToCarts: 74,
            appealAvailableAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            callToAction: Nullable<AdCallToAction>.value(AdCallToAction.learnMore),
            clickThroughRate: 0.0209,
            clicks: 1337,
            comments: 0,
            completedRegistrationValue: 95,
            completedRegistrations: 19,
            contactValue: 175,
            contacts: 27,
            contentReview: AdContentReview(
                blockedByWebsite: false,
                status: AdContentReviewStatus.reviewed,
                tags: [
                    AdContentReviewTag(
                        blocking: true,
                        locations: [
                            AdContentReviewTagLocationsItem.creative
                        ],
                        message: "message",
                        title: "title"
                    )
                ]
            ),
            costPerAddedToCart: Nullable<Double>.value(6.515675675675676),
            costPerClick: 0.45,
            costPerCompletedRegistration: Nullable<Double>.value(25.37684210526316),
            costPerContact: Nullable<Double>.value(17.85777777777778),
            costPerLead: Nullable<Double>.value(3.984793388429752),
            costPerMille: 9.42,
            costPerPurchase: Nullable<Double>.value(12.68842105263158),
            costPerResult: Nullable<Double>.value(12.68842105263158),
            costPerSchedule: Nullable<Double>.value(10.48173913043478),
            costPerSubmittedApplication: Nullable<Double>.value(40.18),
            costPerUniqueClick: Nullable<Double>.value(0.48),
            costPerViewedContent: Nullable<Double>.value(0.2253084112149533),
            createdAt: "2026-01-01T12:00:00.000Z",
            creatives: [
                AdCreative(
                    crop: Nullable<AdCreativeCrop>.value(AdCreativeCrop(
                        height: 1000,
                        width: 1000,
                        x: 40,
                        y: 0
                    )),
                    format: Nullable<AdCreativeFormat>.value(AdCreativeFormat.square),
                    id: "file_xxxxxxxxxxxxxx",
                    language: Nullable<String>.value("language"),
                    mediaType: Nullable<String>.value("image"),
                    sourceId: Nullable<String>.value("file_xxxxxxxxxxxxxx"),
                    url: Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx")
                )
            ],
            customConversions: 63,
            customEventCounts: [
                "booked_detail": JSONValue.number(63)
            ],
            customEventValues: [
                "booked_detail": JSONValue.number(4820)
            ],
            declineNote: Nullable<String>.value("This promotes last year's cohort."),
            declineReason: Nullable<AdDeclineReason>.value(AdDeclineReason.offBrand),
            deliveryStatus: AdDeliveryStatus.rejected,
            descriptions: [
                AdText(
                    language: Nullable<String>.value("language"),
                    text: "Austin's mobile detailers"
                )
            ],
            frequency: Nullable<Double>.value(1.1),
            headlines: [
                AdText(
                    language: Nullable<String>.value("language"),
                    text: "Austin's mobile detailers"
                )
            ],
            id: "ad_xxxxxxxxxxxxxx",
            impressions: 51204,
            issues: [
                AdPlatformIssue(
                    category: AdPlatformIssueCategory.information,
                    id: "adiss_xxxxxxxxxxxxxx",
                    message: "Your ad didn't pass our content review. Update it to follow our ad guidelines and resubmit.",
                    resourceId: Nullable<String>.value("ad_xxxxxxxxxxxxxx"),
                    resourceType: AdPlatformIssueResourceType.adCampaign,
                    title: "Content review"
                )
            ],
            leadValue: 1180,
            leads: 121,
            likes: 0,
            linkClicks: 1071,
            postUrl: Nullable<String>.value("post_url"),
            primaryTexts: [
                AdText(
                    language: Nullable<String>.value("language"),
                    text: "Austin's mobile detailers"
                )
            ],
            purchaseValue: 9462,
            purchases: 38,
            reach: 0,
            referenceFiles: [
                File(
                    blurhash: Nullable<String>.value("LA6bDXT$E3b:R6i+RibEIWbp%ej1"),
                    contentType: Nullable<String>.value("image/png"),
                    createdAt: "2026-01-01T12:00:00.000Z",
                    durationSeconds: Nullable<Double>.value(1.1),
                    filename: Nullable<String>.value("coating-manual.pdf"),
                    height: Nullable<Int>.value(100),
                    id: "file_xxxxxxxxxxxxxx",
                    multipartChunkSize: Optional(Nullable<Int>.value(5242880)),
                    multipartUploadId: Optional(Nullable<String>.value("upload-id")),
                    multipartUploadUrls: Optional(Nullable<[FileMultipartUrl]>.value([
                        FileMultipartUrl(
                            partNumber: 1,
                            url: "https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf"
                        )
                    ])),
                    object: "file",
                    optimizedUrl: Nullable<String>.value("optimized_url"),
                    removedByModeration: false,
                    size: Nullable<Int>.value(76),
                    uploadHeaders: Optional([
                        "key": JSONValue.string("value")
                    ]),
                    uploadStatus: FileUploadStatus.pending,
                    uploadUrl: Optional(Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf")),
                    url: Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"),
                    visibility: FileVisibility.public,
                    waveformUrl: Nullable<String>.value("waveform_url"),
                    width: Nullable<Int>.value(100)
                )
            ],
            resultEvent: Nullable<AdResultEvent>.value(AdResultEvent.purchase),
            resultEventName: Nullable<String>.value("booked_detail"),
            results: Nullable<Double>.value(38),
            returnOnAdSpend: 19.62419113987058,
            scheduleValue: 640,
            schedules: 46,
            shares: 0,
            spend: 482.16,
            spendCurrency: Nullable<String>.value("usd"),
            status: AdStatus.active,
            submittedApplicationValue: 300,
            submittedApplications: 12,
            title: Nullable<String>.value("Hero video (Copy 1)"),
            uniqueClickThroughRate: Nullable<Double>.value(1.1),
            uniqueClicks: 1012,
            updatedAt: "2026-01-01T12:00:00.000Z",
            url: Nullable<String>.value("https://shinetime.example/ceramic-coating"),
            urlParameters: [
                "key": JSONValue.string("value")
            ],
            viewedContentValue: 0,
            viewedContents: 2140
        )
        let response = try await client.ads.pause(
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
                  "ad_campaign": {
                    "id": "id"
                  },
                  "ad_group": {
                    "id": "id"
                  },
                  "added_to_cart_value": 1.1,
                  "added_to_carts": 1.1,
                  "appeal_available_at": "appeal_available_at",
                  "call_to_action": "learn_more",
                  "click_through_rate": 1.1,
                  "clicks": 1.1,
                  "comments": 1.1,
                  "completed_registration_value": 1.1,
                  "completed_registrations": 1.1,
                  "contact_value": 1.1,
                  "contacts": 1.1,
                  "content_review": {
                    "blocked_by_website": true,
                    "status": "reviewed",
                    "tags": [
                      {
                        "blocking": true,
                        "locations": [
                          "creative",
                          "creative"
                        ],
                        "message": "message",
                        "title": "title"
                      },
                      {
                        "blocking": true,
                        "locations": [
                          "creative",
                          "creative"
                        ],
                        "message": "message",
                        "title": "title"
                      }
                    ]
                  },
                  "cost_per_added_to_cart": 1.1,
                  "cost_per_click": 1.1,
                  "cost_per_completed_registration": 1.1,
                  "cost_per_contact": 1.1,
                  "cost_per_lead": 1.1,
                  "cost_per_mille": 1.1,
                  "cost_per_purchase": 1.1,
                  "cost_per_result": 1.1,
                  "cost_per_schedule": 1.1,
                  "cost_per_submitted_application": 1.1,
                  "cost_per_unique_click": 1.1,
                  "cost_per_viewed_content": 1.1,
                  "created_at": "created_at",
                  "creatives": [
                    {
                      "crop": {
                        "height": 1.1,
                        "width": 1.1,
                        "x": 1.1,
                        "y": 1.1
                      },
                      "format": "square",
                      "id": "id",
                      "language": "language",
                      "media_type": "media_type",
                      "source_id": "source_id",
                      "url": "url"
                    },
                    {
                      "crop": {
                        "height": 1.1,
                        "width": 1.1,
                        "x": 1.1,
                        "y": 1.1
                      },
                      "format": "square",
                      "id": "id",
                      "language": "language",
                      "media_type": "media_type",
                      "source_id": "source_id",
                      "url": "url"
                    }
                  ],
                  "custom_conversions": 1.1,
                  "custom_event_counts": {
                    "custom_event_counts": {
                      "key": "value"
                    }
                  },
                  "custom_event_values": {
                    "custom_event_values": {
                      "key": "value"
                    }
                  },
                  "decline_note": "decline_note",
                  "decline_reason": "off_brand",
                  "delivery_status": "rejected",
                  "descriptions": [
                    {
                      "language": "language",
                      "text": "text"
                    },
                    {
                      "language": "language",
                      "text": "text"
                    }
                  ],
                  "frequency": 1.1,
                  "headlines": [
                    {
                      "language": "language",
                      "text": "text"
                    },
                    {
                      "language": "language",
                      "text": "text"
                    }
                  ],
                  "id": "id",
                  "impressions": 1.1,
                  "issues": [
                    {
                      "category": "information",
                      "id": "id",
                      "message": "message",
                      "resource_id": "resource_id",
                      "resource_type": "ad_campaign",
                      "title": "title"
                    },
                    {
                      "category": "information",
                      "id": "id",
                      "message": "message",
                      "resource_id": "resource_id",
                      "resource_type": "ad_campaign",
                      "title": "title"
                    }
                  ],
                  "lead_value": 1.1,
                  "leads": 1.1,
                  "likes": 1.1,
                  "link_clicks": 1.1,
                  "post_url": "post_url",
                  "primary_texts": [
                    {
                      "language": "language",
                      "text": "text"
                    },
                    {
                      "language": "language",
                      "text": "text"
                    }
                  ],
                  "purchase_value": 1.1,
                  "purchases": 1.1,
                  "reach": 1.1,
                  "reference_files": [
                    {
                      "blurhash": "blurhash",
                      "content_type": "content_type",
                      "created_at": "created_at",
                      "duration_seconds": 1.1,
                      "filename": "filename",
                      "height": 1,
                      "id": "id",
                      "multipart_chunk_size": 1,
                      "multipart_upload_id": "multipart_upload_id",
                      "multipart_upload_urls": [
                        {
                          "part_number": 1,
                          "url": "url"
                        },
                        {
                          "part_number": 1,
                          "url": "url"
                        }
                      ],
                      "object": "object",
                      "optimized_url": "optimized_url",
                      "removed_by_moderation": true,
                      "size": 1,
                      "upload_headers": {
                        "upload_headers": {
                          "key": "value"
                        }
                      },
                      "upload_status": "pending",
                      "upload_url": "upload_url",
                      "url": "url",
                      "visibility": "public",
                      "waveform_url": "waveform_url",
                      "width": 1
                    },
                    {
                      "blurhash": "blurhash",
                      "content_type": "content_type",
                      "created_at": "created_at",
                      "duration_seconds": 1.1,
                      "filename": "filename",
                      "height": 1,
                      "id": "id",
                      "multipart_chunk_size": 1,
                      "multipart_upload_id": "multipart_upload_id",
                      "multipart_upload_urls": [
                        {
                          "part_number": 1,
                          "url": "url"
                        },
                        {
                          "part_number": 1,
                          "url": "url"
                        }
                      ],
                      "object": "object",
                      "optimized_url": "optimized_url",
                      "removed_by_moderation": true,
                      "size": 1,
                      "upload_headers": {
                        "upload_headers": {
                          "key": "value"
                        }
                      },
                      "upload_status": "pending",
                      "upload_url": "upload_url",
                      "url": "url",
                      "visibility": "public",
                      "waveform_url": "waveform_url",
                      "width": 1
                    }
                  ],
                  "result_event": "purchase",
                  "result_event_name": "result_event_name",
                  "results": 1.1,
                  "return_on_ad_spend": 1.1,
                  "schedule_value": 1.1,
                  "schedules": 1.1,
                  "shares": 1.1,
                  "spend": 1.1,
                  "spend_currency": "spend_currency",
                  "status": "active",
                  "submitted_application_value": 1.1,
                  "submitted_applications": 1.1,
                  "title": "title",
                  "unique_click_through_rate": 1.1,
                  "unique_clicks": 1.1,
                  "updated_at": "updated_at",
                  "url": "url",
                  "url_parameters": {
                    "url_parameters": {
                      "key": "value"
                    }
                  },
                  "viewed_content_value": 1.1,
                  "viewed_contents": 1.1
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = Ad(
            adCampaign: AdEntityReference(
                id: "id"
            ),
            adGroup: AdEntityReference(
                id: "id"
            ),
            addedToCartValue: 1.1,
            addedToCarts: 1.1,
            appealAvailableAt: Nullable<String>.value("appeal_available_at"),
            callToAction: Nullable<AdCallToAction>.value(AdCallToAction.learnMore),
            clickThroughRate: 1.1,
            clicks: 1.1,
            comments: 1.1,
            completedRegistrationValue: 1.1,
            completedRegistrations: 1.1,
            contactValue: 1.1,
            contacts: 1.1,
            contentReview: AdContentReview(
                blockedByWebsite: true,
                status: AdContentReviewStatus.reviewed,
                tags: [
                    AdContentReviewTag(
                        blocking: true,
                        locations: [
                            AdContentReviewTagLocationsItem.creative,
                            AdContentReviewTagLocationsItem.creative
                        ],
                        message: "message",
                        title: "title"
                    ),
                    AdContentReviewTag(
                        blocking: true,
                        locations: [
                            AdContentReviewTagLocationsItem.creative,
                            AdContentReviewTagLocationsItem.creative
                        ],
                        message: "message",
                        title: "title"
                    )
                ]
            ),
            costPerAddedToCart: Nullable<Double>.value(1.1),
            costPerClick: 1.1,
            costPerCompletedRegistration: Nullable<Double>.value(1.1),
            costPerContact: Nullable<Double>.value(1.1),
            costPerLead: Nullable<Double>.value(1.1),
            costPerMille: 1.1,
            costPerPurchase: Nullable<Double>.value(1.1),
            costPerResult: Nullable<Double>.value(1.1),
            costPerSchedule: Nullable<Double>.value(1.1),
            costPerSubmittedApplication: Nullable<Double>.value(1.1),
            costPerUniqueClick: Nullable<Double>.value(1.1),
            costPerViewedContent: Nullable<Double>.value(1.1),
            createdAt: "created_at",
            creatives: [
                AdCreative(
                    crop: Nullable<AdCreativeCrop>.value(AdCreativeCrop(
                        height: 1.1,
                        width: 1.1,
                        x: 1.1,
                        y: 1.1
                    )),
                    format: Nullable<AdCreativeFormat>.value(AdCreativeFormat.square),
                    id: "id",
                    language: Nullable<String>.value("language"),
                    mediaType: Nullable<String>.value("media_type"),
                    sourceId: Nullable<String>.value("source_id"),
                    url: Nullable<String>.value("url")
                ),
                AdCreative(
                    crop: Nullable<AdCreativeCrop>.value(AdCreativeCrop(
                        height: 1.1,
                        width: 1.1,
                        x: 1.1,
                        y: 1.1
                    )),
                    format: Nullable<AdCreativeFormat>.value(AdCreativeFormat.square),
                    id: "id",
                    language: Nullable<String>.value("language"),
                    mediaType: Nullable<String>.value("media_type"),
                    sourceId: Nullable<String>.value("source_id"),
                    url: Nullable<String>.value("url")
                )
            ],
            customConversions: 1.1,
            customEventCounts: [
                "custom_event_counts": JSONValue.object(
                    [
                        "key": JSONValue.string("value")
                    ]
                )
            ],
            customEventValues: [
                "custom_event_values": JSONValue.object(
                    [
                        "key": JSONValue.string("value")
                    ]
                )
            ],
            declineNote: Nullable<String>.value("decline_note"),
            declineReason: Nullable<AdDeclineReason>.value(AdDeclineReason.offBrand),
            deliveryStatus: AdDeliveryStatus.rejected,
            descriptions: [
                AdText(
                    language: Nullable<String>.value("language"),
                    text: "text"
                ),
                AdText(
                    language: Nullable<String>.value("language"),
                    text: "text"
                )
            ],
            frequency: Nullable<Double>.value(1.1),
            headlines: [
                AdText(
                    language: Nullable<String>.value("language"),
                    text: "text"
                ),
                AdText(
                    language: Nullable<String>.value("language"),
                    text: "text"
                )
            ],
            id: "id",
            impressions: 1.1,
            issues: [
                AdPlatformIssue(
                    category: AdPlatformIssueCategory.information,
                    id: "id",
                    message: "message",
                    resourceId: Nullable<String>.value("resource_id"),
                    resourceType: AdPlatformIssueResourceType.adCampaign,
                    title: "title"
                ),
                AdPlatformIssue(
                    category: AdPlatformIssueCategory.information,
                    id: "id",
                    message: "message",
                    resourceId: Nullable<String>.value("resource_id"),
                    resourceType: AdPlatformIssueResourceType.adCampaign,
                    title: "title"
                )
            ],
            leadValue: 1.1,
            leads: 1.1,
            likes: 1.1,
            linkClicks: 1.1,
            postUrl: Nullable<String>.value("post_url"),
            primaryTexts: [
                AdText(
                    language: Nullable<String>.value("language"),
                    text: "text"
                ),
                AdText(
                    language: Nullable<String>.value("language"),
                    text: "text"
                )
            ],
            purchaseValue: 1.1,
            purchases: 1.1,
            reach: 1.1,
            referenceFiles: [
                File(
                    blurhash: Nullable<String>.value("blurhash"),
                    contentType: Nullable<String>.value("content_type"),
                    createdAt: "created_at",
                    durationSeconds: Nullable<Double>.value(1.1),
                    filename: Nullable<String>.value("filename"),
                    height: Nullable<Int>.value(1),
                    id: "id",
                    multipartChunkSize: Optional(Nullable<Int>.value(1)),
                    multipartUploadId: Optional(Nullable<String>.value("multipart_upload_id")),
                    multipartUploadUrls: Optional(Nullable<[FileMultipartUrl]>.value([
                        FileMultipartUrl(
                            partNumber: 1,
                            url: "url"
                        ),
                        FileMultipartUrl(
                            partNumber: 1,
                            url: "url"
                        )
                    ])),
                    object: "object",
                    optimizedUrl: Nullable<String>.value("optimized_url"),
                    removedByModeration: true,
                    size: Nullable<Int>.value(1),
                    uploadHeaders: Optional([
                        "upload_headers": JSONValue.object(
                            [
                                "key": JSONValue.string("value")
                            ]
                        )
                    ]),
                    uploadStatus: FileUploadStatus.pending,
                    uploadUrl: Optional(Nullable<String>.value("upload_url")),
                    url: Nullable<String>.value("url"),
                    visibility: FileVisibility.public,
                    waveformUrl: Nullable<String>.value("waveform_url"),
                    width: Nullable<Int>.value(1)
                ),
                File(
                    blurhash: Nullable<String>.value("blurhash"),
                    contentType: Nullable<String>.value("content_type"),
                    createdAt: "created_at",
                    durationSeconds: Nullable<Double>.value(1.1),
                    filename: Nullable<String>.value("filename"),
                    height: Nullable<Int>.value(1),
                    id: "id",
                    multipartChunkSize: Optional(Nullable<Int>.value(1)),
                    multipartUploadId: Optional(Nullable<String>.value("multipart_upload_id")),
                    multipartUploadUrls: Optional(Nullable<[FileMultipartUrl]>.value([
                        FileMultipartUrl(
                            partNumber: 1,
                            url: "url"
                        ),
                        FileMultipartUrl(
                            partNumber: 1,
                            url: "url"
                        )
                    ])),
                    object: "object",
                    optimizedUrl: Nullable<String>.value("optimized_url"),
                    removedByModeration: true,
                    size: Nullable<Int>.value(1),
                    uploadHeaders: Optional([
                        "upload_headers": JSONValue.object(
                            [
                                "key": JSONValue.string("value")
                            ]
                        )
                    ]),
                    uploadStatus: FileUploadStatus.pending,
                    uploadUrl: Optional(Nullable<String>.value("upload_url")),
                    url: Nullable<String>.value("url"),
                    visibility: FileVisibility.public,
                    waveformUrl: Nullable<String>.value("waveform_url"),
                    width: Nullable<Int>.value(1)
                )
            ],
            resultEvent: Nullable<AdResultEvent>.value(AdResultEvent.purchase),
            resultEventName: Nullable<String>.value("result_event_name"),
            results: Nullable<Double>.value(1.1),
            returnOnAdSpend: 1.1,
            scheduleValue: 1.1,
            schedules: 1.1,
            shares: 1.1,
            spend: 1.1,
            spendCurrency: Nullable<String>.value("spend_currency"),
            status: AdStatus.active,
            submittedApplicationValue: 1.1,
            submittedApplications: 1.1,
            title: Nullable<String>.value("title"),
            uniqueClickThroughRate: Nullable<Double>.value(1.1),
            uniqueClicks: 1.1,
            updatedAt: "updated_at",
            url: Nullable<String>.value("url"),
            urlParameters: [
                "url_parameters": JSONValue.object(
                    [
                        "key": JSONValue.string("value")
                    ]
                )
            ],
            viewedContentValue: 1.1,
            viewedContents: 1.1
        )
        let response = try await client.ads.pause(
            id: "id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func unpause1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "ad_campaign": {
                    "id": "adcamp_xxxxxxxxxxxxxx"
                  },
                  "ad_group": {
                    "id": "adcamp_xxxxxxxxxxxxxx"
                  },
                  "added_to_cart_value": 1850,
                  "added_to_carts": 74,
                  "appeal_available_at": "2026-01-01T12:00:00.000Z",
                  "call_to_action": "learn_more",
                  "click_through_rate": 0.0209,
                  "clicks": 1337,
                  "comments": 0,
                  "completed_registration_value": 95,
                  "completed_registrations": 19,
                  "contact_value": 175,
                  "contacts": 27,
                  "content_review": {
                    "blocked_by_website": false,
                    "status": "reviewed",
                    "tags": [
                      {
                        "blocking": true,
                        "locations": [
                          "creative"
                        ],
                        "message": "message",
                        "title": "title"
                      }
                    ]
                  },
                  "cost_per_added_to_cart": 6.515675675675676,
                  "cost_per_click": 0.45,
                  "cost_per_completed_registration": 25.37684210526316,
                  "cost_per_contact": 17.85777777777778,
                  "cost_per_lead": 3.984793388429752,
                  "cost_per_mille": 9.42,
                  "cost_per_purchase": 12.68842105263158,
                  "cost_per_result": 12.68842105263158,
                  "cost_per_schedule": 10.48173913043478,
                  "cost_per_submitted_application": 40.18,
                  "cost_per_unique_click": 0.48,
                  "cost_per_viewed_content": 0.2253084112149533,
                  "created_at": "2026-01-01T12:00:00.000Z",
                  "creatives": [
                    {
                      "crop": {
                        "height": 1000,
                        "width": 1000,
                        "x": 40,
                        "y": 0
                      },
                      "format": "square",
                      "id": "file_xxxxxxxxxxxxxx",
                      "language": "language",
                      "media_type": "image",
                      "source_id": "file_xxxxxxxxxxxxxx",
                      "url": "https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"
                    }
                  ],
                  "custom_conversions": 63,
                  "custom_event_counts": {
                    "booked_detail": 63
                  },
                  "custom_event_values": {
                    "booked_detail": 4820
                  },
                  "decline_note": "This promotes last year's cohort.",
                  "decline_reason": "off_brand",
                  "delivery_status": "rejected",
                  "descriptions": [
                    {
                      "language": "language",
                      "text": "Austin's mobile detailers"
                    }
                  ],
                  "frequency": 1.1,
                  "headlines": [
                    {
                      "language": "language",
                      "text": "Austin's mobile detailers"
                    }
                  ],
                  "id": "ad_xxxxxxxxxxxxxx",
                  "impressions": 51204,
                  "issues": [
                    {
                      "category": "information",
                      "id": "adiss_xxxxxxxxxxxxxx",
                      "message": "Your ad didn't pass our content review. Update it to follow our ad guidelines and resubmit.",
                      "resource_id": "ad_xxxxxxxxxxxxxx",
                      "resource_type": "ad_campaign",
                      "title": "Content review"
                    }
                  ],
                  "lead_value": 1180,
                  "leads": 121,
                  "likes": 0,
                  "link_clicks": 1071,
                  "post_url": "post_url",
                  "primary_texts": [
                    {
                      "language": "language",
                      "text": "Austin's mobile detailers"
                    }
                  ],
                  "purchase_value": 9462,
                  "purchases": 38,
                  "reach": 0,
                  "reference_files": [
                    {
                      "blurhash": "LA6bDXT$E3b:R6i+RibEIWbp%ej1",
                      "content_type": "image/png",
                      "created_at": "2026-01-01T12:00:00.000Z",
                      "duration_seconds": 1.1,
                      "filename": "coating-manual.pdf",
                      "height": 100,
                      "id": "file_xxxxxxxxxxxxxx",
                      "multipart_chunk_size": 5242880,
                      "multipart_upload_id": "upload-id",
                      "multipart_upload_urls": [
                        {
                          "part_number": 1,
                          "url": "https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf"
                        }
                      ],
                      "object": "file",
                      "optimized_url": "optimized_url",
                      "removed_by_moderation": false,
                      "size": 76,
                      "upload_headers": {
                        "key": "value"
                      },
                      "upload_status": "pending",
                      "upload_url": "https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf",
                      "url": "https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx",
                      "visibility": "public",
                      "waveform_url": "waveform_url",
                      "width": 100
                    }
                  ],
                  "result_event": "purchase",
                  "result_event_name": "booked_detail",
                  "results": 38,
                  "return_on_ad_spend": 19.62419113987058,
                  "schedule_value": 640,
                  "schedules": 46,
                  "shares": 0,
                  "spend": 482.16,
                  "spend_currency": "usd",
                  "status": "active",
                  "submitted_application_value": 300,
                  "submitted_applications": 12,
                  "title": "Hero video (Copy 1)",
                  "unique_click_through_rate": 1.1,
                  "unique_clicks": 1012,
                  "updated_at": "2026-01-01T12:00:00.000Z",
                  "url": "https://shinetime.example/ceramic-coating",
                  "url_parameters": {
                    "key": "value"
                  },
                  "viewed_content_value": 0,
                  "viewed_contents": 2140
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = Ad(
            adCampaign: AdEntityReference(
                id: "adcamp_xxxxxxxxxxxxxx"
            ),
            adGroup: AdEntityReference(
                id: "adcamp_xxxxxxxxxxxxxx"
            ),
            addedToCartValue: 1850,
            addedToCarts: 74,
            appealAvailableAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            callToAction: Nullable<AdCallToAction>.value(AdCallToAction.learnMore),
            clickThroughRate: 0.0209,
            clicks: 1337,
            comments: 0,
            completedRegistrationValue: 95,
            completedRegistrations: 19,
            contactValue: 175,
            contacts: 27,
            contentReview: AdContentReview(
                blockedByWebsite: false,
                status: AdContentReviewStatus.reviewed,
                tags: [
                    AdContentReviewTag(
                        blocking: true,
                        locations: [
                            AdContentReviewTagLocationsItem.creative
                        ],
                        message: "message",
                        title: "title"
                    )
                ]
            ),
            costPerAddedToCart: Nullable<Double>.value(6.515675675675676),
            costPerClick: 0.45,
            costPerCompletedRegistration: Nullable<Double>.value(25.37684210526316),
            costPerContact: Nullable<Double>.value(17.85777777777778),
            costPerLead: Nullable<Double>.value(3.984793388429752),
            costPerMille: 9.42,
            costPerPurchase: Nullable<Double>.value(12.68842105263158),
            costPerResult: Nullable<Double>.value(12.68842105263158),
            costPerSchedule: Nullable<Double>.value(10.48173913043478),
            costPerSubmittedApplication: Nullable<Double>.value(40.18),
            costPerUniqueClick: Nullable<Double>.value(0.48),
            costPerViewedContent: Nullable<Double>.value(0.2253084112149533),
            createdAt: "2026-01-01T12:00:00.000Z",
            creatives: [
                AdCreative(
                    crop: Nullable<AdCreativeCrop>.value(AdCreativeCrop(
                        height: 1000,
                        width: 1000,
                        x: 40,
                        y: 0
                    )),
                    format: Nullable<AdCreativeFormat>.value(AdCreativeFormat.square),
                    id: "file_xxxxxxxxxxxxxx",
                    language: Nullable<String>.value("language"),
                    mediaType: Nullable<String>.value("image"),
                    sourceId: Nullable<String>.value("file_xxxxxxxxxxxxxx"),
                    url: Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx")
                )
            ],
            customConversions: 63,
            customEventCounts: [
                "booked_detail": JSONValue.number(63)
            ],
            customEventValues: [
                "booked_detail": JSONValue.number(4820)
            ],
            declineNote: Nullable<String>.value("This promotes last year's cohort."),
            declineReason: Nullable<AdDeclineReason>.value(AdDeclineReason.offBrand),
            deliveryStatus: AdDeliveryStatus.rejected,
            descriptions: [
                AdText(
                    language: Nullable<String>.value("language"),
                    text: "Austin's mobile detailers"
                )
            ],
            frequency: Nullable<Double>.value(1.1),
            headlines: [
                AdText(
                    language: Nullable<String>.value("language"),
                    text: "Austin's mobile detailers"
                )
            ],
            id: "ad_xxxxxxxxxxxxxx",
            impressions: 51204,
            issues: [
                AdPlatformIssue(
                    category: AdPlatformIssueCategory.information,
                    id: "adiss_xxxxxxxxxxxxxx",
                    message: "Your ad didn't pass our content review. Update it to follow our ad guidelines and resubmit.",
                    resourceId: Nullable<String>.value("ad_xxxxxxxxxxxxxx"),
                    resourceType: AdPlatformIssueResourceType.adCampaign,
                    title: "Content review"
                )
            ],
            leadValue: 1180,
            leads: 121,
            likes: 0,
            linkClicks: 1071,
            postUrl: Nullable<String>.value("post_url"),
            primaryTexts: [
                AdText(
                    language: Nullable<String>.value("language"),
                    text: "Austin's mobile detailers"
                )
            ],
            purchaseValue: 9462,
            purchases: 38,
            reach: 0,
            referenceFiles: [
                File(
                    blurhash: Nullable<String>.value("LA6bDXT$E3b:R6i+RibEIWbp%ej1"),
                    contentType: Nullable<String>.value("image/png"),
                    createdAt: "2026-01-01T12:00:00.000Z",
                    durationSeconds: Nullable<Double>.value(1.1),
                    filename: Nullable<String>.value("coating-manual.pdf"),
                    height: Nullable<Int>.value(100),
                    id: "file_xxxxxxxxxxxxxx",
                    multipartChunkSize: Optional(Nullable<Int>.value(5242880)),
                    multipartUploadId: Optional(Nullable<String>.value("upload-id")),
                    multipartUploadUrls: Optional(Nullable<[FileMultipartUrl]>.value([
                        FileMultipartUrl(
                            partNumber: 1,
                            url: "https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf"
                        )
                    ])),
                    object: "file",
                    optimizedUrl: Nullable<String>.value("optimized_url"),
                    removedByModeration: false,
                    size: Nullable<Int>.value(76),
                    uploadHeaders: Optional([
                        "key": JSONValue.string("value")
                    ]),
                    uploadStatus: FileUploadStatus.pending,
                    uploadUrl: Optional(Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/application.pdf")),
                    url: Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"),
                    visibility: FileVisibility.public,
                    waveformUrl: Nullable<String>.value("waveform_url"),
                    width: Nullable<Int>.value(100)
                )
            ],
            resultEvent: Nullable<AdResultEvent>.value(AdResultEvent.purchase),
            resultEventName: Nullable<String>.value("booked_detail"),
            results: Nullable<Double>.value(38),
            returnOnAdSpend: 19.62419113987058,
            scheduleValue: 640,
            schedules: 46,
            shares: 0,
            spend: 482.16,
            spendCurrency: Nullable<String>.value("usd"),
            status: AdStatus.active,
            submittedApplicationValue: 300,
            submittedApplications: 12,
            title: Nullable<String>.value("Hero video (Copy 1)"),
            uniqueClickThroughRate: Nullable<Double>.value(1.1),
            uniqueClicks: 1012,
            updatedAt: "2026-01-01T12:00:00.000Z",
            url: Nullable<String>.value("https://shinetime.example/ceramic-coating"),
            urlParameters: [
                "key": JSONValue.string("value")
            ],
            viewedContentValue: 0,
            viewedContents: 2140
        )
        let response = try await client.ads.unpause(
            id: "id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func unpause2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "ad_campaign": {
                    "id": "id"
                  },
                  "ad_group": {
                    "id": "id"
                  },
                  "added_to_cart_value": 1.1,
                  "added_to_carts": 1.1,
                  "appeal_available_at": "appeal_available_at",
                  "call_to_action": "learn_more",
                  "click_through_rate": 1.1,
                  "clicks": 1.1,
                  "comments": 1.1,
                  "completed_registration_value": 1.1,
                  "completed_registrations": 1.1,
                  "contact_value": 1.1,
                  "contacts": 1.1,
                  "content_review": {
                    "blocked_by_website": true,
                    "status": "reviewed",
                    "tags": [
                      {
                        "blocking": true,
                        "locations": [
                          "creative",
                          "creative"
                        ],
                        "message": "message",
                        "title": "title"
                      },
                      {
                        "blocking": true,
                        "locations": [
                          "creative",
                          "creative"
                        ],
                        "message": "message",
                        "title": "title"
                      }
                    ]
                  },
                  "cost_per_added_to_cart": 1.1,
                  "cost_per_click": 1.1,
                  "cost_per_completed_registration": 1.1,
                  "cost_per_contact": 1.1,
                  "cost_per_lead": 1.1,
                  "cost_per_mille": 1.1,
                  "cost_per_purchase": 1.1,
                  "cost_per_result": 1.1,
                  "cost_per_schedule": 1.1,
                  "cost_per_submitted_application": 1.1,
                  "cost_per_unique_click": 1.1,
                  "cost_per_viewed_content": 1.1,
                  "created_at": "created_at",
                  "creatives": [
                    {
                      "crop": {
                        "height": 1.1,
                        "width": 1.1,
                        "x": 1.1,
                        "y": 1.1
                      },
                      "format": "square",
                      "id": "id",
                      "language": "language",
                      "media_type": "media_type",
                      "source_id": "source_id",
                      "url": "url"
                    },
                    {
                      "crop": {
                        "height": 1.1,
                        "width": 1.1,
                        "x": 1.1,
                        "y": 1.1
                      },
                      "format": "square",
                      "id": "id",
                      "language": "language",
                      "media_type": "media_type",
                      "source_id": "source_id",
                      "url": "url"
                    }
                  ],
                  "custom_conversions": 1.1,
                  "custom_event_counts": {
                    "custom_event_counts": {
                      "key": "value"
                    }
                  },
                  "custom_event_values": {
                    "custom_event_values": {
                      "key": "value"
                    }
                  },
                  "decline_note": "decline_note",
                  "decline_reason": "off_brand",
                  "delivery_status": "rejected",
                  "descriptions": [
                    {
                      "language": "language",
                      "text": "text"
                    },
                    {
                      "language": "language",
                      "text": "text"
                    }
                  ],
                  "frequency": 1.1,
                  "headlines": [
                    {
                      "language": "language",
                      "text": "text"
                    },
                    {
                      "language": "language",
                      "text": "text"
                    }
                  ],
                  "id": "id",
                  "impressions": 1.1,
                  "issues": [
                    {
                      "category": "information",
                      "id": "id",
                      "message": "message",
                      "resource_id": "resource_id",
                      "resource_type": "ad_campaign",
                      "title": "title"
                    },
                    {
                      "category": "information",
                      "id": "id",
                      "message": "message",
                      "resource_id": "resource_id",
                      "resource_type": "ad_campaign",
                      "title": "title"
                    }
                  ],
                  "lead_value": 1.1,
                  "leads": 1.1,
                  "likes": 1.1,
                  "link_clicks": 1.1,
                  "post_url": "post_url",
                  "primary_texts": [
                    {
                      "language": "language",
                      "text": "text"
                    },
                    {
                      "language": "language",
                      "text": "text"
                    }
                  ],
                  "purchase_value": 1.1,
                  "purchases": 1.1,
                  "reach": 1.1,
                  "reference_files": [
                    {
                      "blurhash": "blurhash",
                      "content_type": "content_type",
                      "created_at": "created_at",
                      "duration_seconds": 1.1,
                      "filename": "filename",
                      "height": 1,
                      "id": "id",
                      "multipart_chunk_size": 1,
                      "multipart_upload_id": "multipart_upload_id",
                      "multipart_upload_urls": [
                        {
                          "part_number": 1,
                          "url": "url"
                        },
                        {
                          "part_number": 1,
                          "url": "url"
                        }
                      ],
                      "object": "object",
                      "optimized_url": "optimized_url",
                      "removed_by_moderation": true,
                      "size": 1,
                      "upload_headers": {
                        "upload_headers": {
                          "key": "value"
                        }
                      },
                      "upload_status": "pending",
                      "upload_url": "upload_url",
                      "url": "url",
                      "visibility": "public",
                      "waveform_url": "waveform_url",
                      "width": 1
                    },
                    {
                      "blurhash": "blurhash",
                      "content_type": "content_type",
                      "created_at": "created_at",
                      "duration_seconds": 1.1,
                      "filename": "filename",
                      "height": 1,
                      "id": "id",
                      "multipart_chunk_size": 1,
                      "multipart_upload_id": "multipart_upload_id",
                      "multipart_upload_urls": [
                        {
                          "part_number": 1,
                          "url": "url"
                        },
                        {
                          "part_number": 1,
                          "url": "url"
                        }
                      ],
                      "object": "object",
                      "optimized_url": "optimized_url",
                      "removed_by_moderation": true,
                      "size": 1,
                      "upload_headers": {
                        "upload_headers": {
                          "key": "value"
                        }
                      },
                      "upload_status": "pending",
                      "upload_url": "upload_url",
                      "url": "url",
                      "visibility": "public",
                      "waveform_url": "waveform_url",
                      "width": 1
                    }
                  ],
                  "result_event": "purchase",
                  "result_event_name": "result_event_name",
                  "results": 1.1,
                  "return_on_ad_spend": 1.1,
                  "schedule_value": 1.1,
                  "schedules": 1.1,
                  "shares": 1.1,
                  "spend": 1.1,
                  "spend_currency": "spend_currency",
                  "status": "active",
                  "submitted_application_value": 1.1,
                  "submitted_applications": 1.1,
                  "title": "title",
                  "unique_click_through_rate": 1.1,
                  "unique_clicks": 1.1,
                  "updated_at": "updated_at",
                  "url": "url",
                  "url_parameters": {
                    "url_parameters": {
                      "key": "value"
                    }
                  },
                  "viewed_content_value": 1.1,
                  "viewed_contents": 1.1
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = Ad(
            adCampaign: AdEntityReference(
                id: "id"
            ),
            adGroup: AdEntityReference(
                id: "id"
            ),
            addedToCartValue: 1.1,
            addedToCarts: 1.1,
            appealAvailableAt: Nullable<String>.value("appeal_available_at"),
            callToAction: Nullable<AdCallToAction>.value(AdCallToAction.learnMore),
            clickThroughRate: 1.1,
            clicks: 1.1,
            comments: 1.1,
            completedRegistrationValue: 1.1,
            completedRegistrations: 1.1,
            contactValue: 1.1,
            contacts: 1.1,
            contentReview: AdContentReview(
                blockedByWebsite: true,
                status: AdContentReviewStatus.reviewed,
                tags: [
                    AdContentReviewTag(
                        blocking: true,
                        locations: [
                            AdContentReviewTagLocationsItem.creative,
                            AdContentReviewTagLocationsItem.creative
                        ],
                        message: "message",
                        title: "title"
                    ),
                    AdContentReviewTag(
                        blocking: true,
                        locations: [
                            AdContentReviewTagLocationsItem.creative,
                            AdContentReviewTagLocationsItem.creative
                        ],
                        message: "message",
                        title: "title"
                    )
                ]
            ),
            costPerAddedToCart: Nullable<Double>.value(1.1),
            costPerClick: 1.1,
            costPerCompletedRegistration: Nullable<Double>.value(1.1),
            costPerContact: Nullable<Double>.value(1.1),
            costPerLead: Nullable<Double>.value(1.1),
            costPerMille: 1.1,
            costPerPurchase: Nullable<Double>.value(1.1),
            costPerResult: Nullable<Double>.value(1.1),
            costPerSchedule: Nullable<Double>.value(1.1),
            costPerSubmittedApplication: Nullable<Double>.value(1.1),
            costPerUniqueClick: Nullable<Double>.value(1.1),
            costPerViewedContent: Nullable<Double>.value(1.1),
            createdAt: "created_at",
            creatives: [
                AdCreative(
                    crop: Nullable<AdCreativeCrop>.value(AdCreativeCrop(
                        height: 1.1,
                        width: 1.1,
                        x: 1.1,
                        y: 1.1
                    )),
                    format: Nullable<AdCreativeFormat>.value(AdCreativeFormat.square),
                    id: "id",
                    language: Nullable<String>.value("language"),
                    mediaType: Nullable<String>.value("media_type"),
                    sourceId: Nullable<String>.value("source_id"),
                    url: Nullable<String>.value("url")
                ),
                AdCreative(
                    crop: Nullable<AdCreativeCrop>.value(AdCreativeCrop(
                        height: 1.1,
                        width: 1.1,
                        x: 1.1,
                        y: 1.1
                    )),
                    format: Nullable<AdCreativeFormat>.value(AdCreativeFormat.square),
                    id: "id",
                    language: Nullable<String>.value("language"),
                    mediaType: Nullable<String>.value("media_type"),
                    sourceId: Nullable<String>.value("source_id"),
                    url: Nullable<String>.value("url")
                )
            ],
            customConversions: 1.1,
            customEventCounts: [
                "custom_event_counts": JSONValue.object(
                    [
                        "key": JSONValue.string("value")
                    ]
                )
            ],
            customEventValues: [
                "custom_event_values": JSONValue.object(
                    [
                        "key": JSONValue.string("value")
                    ]
                )
            ],
            declineNote: Nullable<String>.value("decline_note"),
            declineReason: Nullable<AdDeclineReason>.value(AdDeclineReason.offBrand),
            deliveryStatus: AdDeliveryStatus.rejected,
            descriptions: [
                AdText(
                    language: Nullable<String>.value("language"),
                    text: "text"
                ),
                AdText(
                    language: Nullable<String>.value("language"),
                    text: "text"
                )
            ],
            frequency: Nullable<Double>.value(1.1),
            headlines: [
                AdText(
                    language: Nullable<String>.value("language"),
                    text: "text"
                ),
                AdText(
                    language: Nullable<String>.value("language"),
                    text: "text"
                )
            ],
            id: "id",
            impressions: 1.1,
            issues: [
                AdPlatformIssue(
                    category: AdPlatformIssueCategory.information,
                    id: "id",
                    message: "message",
                    resourceId: Nullable<String>.value("resource_id"),
                    resourceType: AdPlatformIssueResourceType.adCampaign,
                    title: "title"
                ),
                AdPlatformIssue(
                    category: AdPlatformIssueCategory.information,
                    id: "id",
                    message: "message",
                    resourceId: Nullable<String>.value("resource_id"),
                    resourceType: AdPlatformIssueResourceType.adCampaign,
                    title: "title"
                )
            ],
            leadValue: 1.1,
            leads: 1.1,
            likes: 1.1,
            linkClicks: 1.1,
            postUrl: Nullable<String>.value("post_url"),
            primaryTexts: [
                AdText(
                    language: Nullable<String>.value("language"),
                    text: "text"
                ),
                AdText(
                    language: Nullable<String>.value("language"),
                    text: "text"
                )
            ],
            purchaseValue: 1.1,
            purchases: 1.1,
            reach: 1.1,
            referenceFiles: [
                File(
                    blurhash: Nullable<String>.value("blurhash"),
                    contentType: Nullable<String>.value("content_type"),
                    createdAt: "created_at",
                    durationSeconds: Nullable<Double>.value(1.1),
                    filename: Nullable<String>.value("filename"),
                    height: Nullable<Int>.value(1),
                    id: "id",
                    multipartChunkSize: Optional(Nullable<Int>.value(1)),
                    multipartUploadId: Optional(Nullable<String>.value("multipart_upload_id")),
                    multipartUploadUrls: Optional(Nullable<[FileMultipartUrl]>.value([
                        FileMultipartUrl(
                            partNumber: 1,
                            url: "url"
                        ),
                        FileMultipartUrl(
                            partNumber: 1,
                            url: "url"
                        )
                    ])),
                    object: "object",
                    optimizedUrl: Nullable<String>.value("optimized_url"),
                    removedByModeration: true,
                    size: Nullable<Int>.value(1),
                    uploadHeaders: Optional([
                        "upload_headers": JSONValue.object(
                            [
                                "key": JSONValue.string("value")
                            ]
                        )
                    ]),
                    uploadStatus: FileUploadStatus.pending,
                    uploadUrl: Optional(Nullable<String>.value("upload_url")),
                    url: Nullable<String>.value("url"),
                    visibility: FileVisibility.public,
                    waveformUrl: Nullable<String>.value("waveform_url"),
                    width: Nullable<Int>.value(1)
                ),
                File(
                    blurhash: Nullable<String>.value("blurhash"),
                    contentType: Nullable<String>.value("content_type"),
                    createdAt: "created_at",
                    durationSeconds: Nullable<Double>.value(1.1),
                    filename: Nullable<String>.value("filename"),
                    height: Nullable<Int>.value(1),
                    id: "id",
                    multipartChunkSize: Optional(Nullable<Int>.value(1)),
                    multipartUploadId: Optional(Nullable<String>.value("multipart_upload_id")),
                    multipartUploadUrls: Optional(Nullable<[FileMultipartUrl]>.value([
                        FileMultipartUrl(
                            partNumber: 1,
                            url: "url"
                        ),
                        FileMultipartUrl(
                            partNumber: 1,
                            url: "url"
                        )
                    ])),
                    object: "object",
                    optimizedUrl: Nullable<String>.value("optimized_url"),
                    removedByModeration: true,
                    size: Nullable<Int>.value(1),
                    uploadHeaders: Optional([
                        "upload_headers": JSONValue.object(
                            [
                                "key": JSONValue.string("value")
                            ]
                        )
                    ]),
                    uploadStatus: FileUploadStatus.pending,
                    uploadUrl: Optional(Nullable<String>.value("upload_url")),
                    url: Nullable<String>.value("url"),
                    visibility: FileVisibility.public,
                    waveformUrl: Nullable<String>.value("waveform_url"),
                    width: Nullable<Int>.value(1)
                )
            ],
            resultEvent: Nullable<AdResultEvent>.value(AdResultEvent.purchase),
            resultEventName: Nullable<String>.value("result_event_name"),
            results: Nullable<Double>.value(1.1),
            returnOnAdSpend: 1.1,
            scheduleValue: 1.1,
            schedules: 1.1,
            shares: 1.1,
            spend: 1.1,
            spendCurrency: Nullable<String>.value("spend_currency"),
            status: AdStatus.active,
            submittedApplicationValue: 1.1,
            submittedApplications: 1.1,
            title: Nullable<String>.value("title"),
            uniqueClickThroughRate: Nullable<Double>.value(1.1),
            uniqueClicks: 1.1,
            updatedAt: "updated_at",
            url: Nullable<String>.value("url"),
            urlParameters: [
                "url_parameters": JSONValue.object(
                    [
                        "key": JSONValue.string("value")
                    ]
                )
            ],
            viewedContentValue: 1.1,
            viewedContents: 1.1
        )
        let response = try await client.ads.unpause(
            id: "id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }
}
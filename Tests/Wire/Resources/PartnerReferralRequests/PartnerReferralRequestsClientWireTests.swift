import Foundation
import Testing
import WhopSDK

@Suite("PartnerReferralRequestsClient Wire Tests") struct PartnerReferralRequestsClientWireTests {
    @Test func list1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "data": [
                    {
                      "account": {
                        "banner_image_url": null,
                        "id": "biz_xxxxxxxxxxxxxx",
                        "logo_url": "https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx",
                        "route": "shine-time-auto-detailing",
                        "title": "Shine Time Auto Detailing"
                      },
                      "authorized_user_id": "authorized_user_id",
                      "code": "named-link",
                      "created_at": "2026-01-01T12:00:00.000Z",
                      "expires_at": "expires_at",
                      "id": "prfr_xxxxxxxxxxxxxx",
                      "lead": {
                        "business_type": null,
                        "country": null,
                        "industry_type": {
                          "business_type": {
                            "id": "education",
                            "name": "Education"
                          },
                          "id": "equity_research",
                          "name": "Equity research"
                        },
                        "last_message": {
                          "attachments": [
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
                          "author": {
                            "badges": [
                              {
                                "type": "whop_team"
                              }
                            ],
                            "id": "user_xxxxxxxxxxxxxx",
                            "name": "Dana Whitfield",
                            "profile_picture": {
                              "url": "https://ui-avatars.com/api/"
                            },
                            "username": "danawhitfield"
                          },
                          "author_is_team_member": false,
                          "author_user_id": "user_xxxxxxxxxxxxxx",
                          "automation": null,
                          "channel_id": "feed_xxxxxxxxxxxxxxxxxxxxxx",
                          "content": "Which detailing service should we demonstrate next?",
                          "created_at": "2026-01-01T12:00:00.000Z",
                          "custom_author": {
                            "display_name": null,
                            "profile_picture": {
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
                          },
                          "deleted_at": null,
                          "edited": false,
                          "embeds": [
                            {
                              "color": null,
                              "description": null,
                              "fields": [
                                {
                                  "inline": true,
                                  "name": "name",
                                  "value": "value"
                                }
                              ],
                              "footer": null,
                              "image": null,
                              "thumbnail": null,
                              "timestamp_at": null,
                              "title": null,
                              "url": null
                            }
                          ],
                          "external_message": null,
                          "gifs": [
                            {
                              "height": 1,
                              "original_url": "original_url",
                              "preview_url": "preview_url",
                              "slug": "slug",
                              "title": "title",
                              "url": "url",
                              "width": 1
                            }
                          ],
                          "id": "post_xxxxxxxxxxxxxxxxxxxxxx",
                          "link_previews": [
                            {
                              "description": null,
                              "favicon_url": null,
                              "footer": null,
                              "image_url": null,
                              "processing": true,
                              "title": null,
                              "url": "url"
                            }
                          ],
                          "mentioned_user_ids": [
                            "mentioned_user_ids"
                          ],
                          "message_type": "regular",
                          "pinned": false,
                          "plain_content": "Which detailing service should we demonstrate next?",
                          "poll": {
                            "options": [
                              {
                                "id": "1",
                                "text": "Ceramic coating",
                                "vote_count": 0,
                                "voted": false
                              }
                            ]
                          },
                          "reaction_counts": [
                            {
                              "kind": "like",
                              "reacted": true,
                              "total_score": 1,
                              "user_count": 1,
                              "value": "❤️"
                            }
                          ],
                          "reply_count": 0,
                          "replying_to_message_id": null,
                          "replying_to_user_id": null,
                          "updated_at": "2026-01-01T12:00:00.000Z",
                          "view_count": 0
                        },
                        "migrating_from": null,
                        "owner": {
                          "badges": [
                            {
                              "type": "whop_team"
                            }
                          ],
                          "id": "user_xxxxxxxxxxxxxx",
                          "name": "Dana Whitfield",
                          "profile_picture": {
                            "url": "https://ui-avatars.com/api/"
                          },
                          "username": "danawhitfield"
                        },
                        "owner_email": null,
                        "owner_phone": null,
                        "revenue_band": null,
                        "setup_steps": [
                          {
                            "action": "kyc",
                            "status": "incomplete"
                          }
                        ],
                        "signed_up_at": "signed_up_at",
                        "website": null
                      },
                      "max_redemptions": 1,
                      "member_id": "member_id",
                      "message": "message",
                      "name": "Prerit's Link 1",
                      "partner": {
                        "badges": [
                          {
                            "type": "whop_team"
                          }
                        ],
                        "id": "user_xxxxxxxxxxxxxx",
                        "name": "Dana Whitfield",
                        "profile_picture": {
                          "url": "https://ui-avatars.com/api/"
                        },
                        "username": "danawhitfield"
                      },
                      "referring_account": {
                        "id": "biz_xxxxxxxxxxxxxx",
                        "title": "Shine Time Auto Detailing"
                      },
                      "request_type": "manual",
                      "rewards": [
                        {
                          "bot_qualification_type": null,
                          "id": "id",
                          "qualification_amount": {
                            "amount": "-1234.56",
                            "currency": "usd",
                            "decimals": 2,
                            "display_decimals": 2
                          },
                          "recipient": null,
                          "recipient_id": null,
                          "reward_amount": {
                            "amount": "-1234.56",
                            "currency": "usd",
                            "decimals": 2,
                            "display_decimals": 2
                          }
                        }
                      ],
                      "status": "not_started",
                      "status_reason": "expired",
                      "updated_at": "2026-01-01T12:00:00.000Z",
                      "user": {
                        "badges": [
                          {
                            "type": "whop_team"
                          }
                        ],
                        "id": "user_xxxxxxxxxxxxxx",
                        "name": "Dana Whitfield",
                        "profile_picture": {
                          "url": "https://ui-avatars.com/api/"
                        },
                        "username": "danawhitfield"
                      }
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
        let expectedResponse = ListPartnerReferralRequestsResponse(
            data: [
                PartnerReferralRequest(
                    account: Nullable<StorefrontAccount>.value(StorefrontAccount(
                        bannerImageUrl: .null,
                        id: "biz_xxxxxxxxxxxxxx",
                        logoUrl: Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"),
                        route: "shine-time-auto-detailing",
                        title: "Shine Time Auto Detailing"
                    )),
                    authorizedUserId: Nullable<String>.value("authorized_user_id"),
                    code: Nullable<String>.value("named-link"),
                    createdAt: "2026-01-01T12:00:00.000Z",
                    expiresAt: Nullable<String>.value("expires_at"),
                    id: "prfr_xxxxxxxxxxxxxx",
                    lead: Nullable<PartnerReferralRequestLead>.value(PartnerReferralRequestLead(
                        businessType: .null,
                        country: .null,
                        industryType: Nullable<IndustryTypeReference>.value(IndustryTypeReference(
                            businessType: BusinessTypeReference(
                                id: "education",
                                name: "Education"
                            ),
                            id: "equity_research",
                            name: "Equity research"
                        )),
                        lastMessage: Optional(Nullable<ChatMessage>.value(ChatMessage(
                            attachments: [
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
                            author: Nullable<UserSummary>.value(UserSummary(
                                badges: [
                                    UserBadge(
                                        type: UserBadgeType.whopTeam
                                    )
                                ],
                                id: "user_xxxxxxxxxxxxxx",
                                name: Nullable<String>.value("Dana Whitfield"),
                                profilePicture: UserProfilePicture(
                                    url: "https://ui-avatars.com/api/"
                                ),
                                username: "danawhitfield"
                            )),
                            authorIsTeamMember: false,
                            authorUserId: Nullable<String>.value("user_xxxxxxxxxxxxxx"),
                            automation: .null,
                            channelId: "feed_xxxxxxxxxxxxxxxxxxxxxx",
                            content: Nullable<String>.value("Which detailing service should we demonstrate next?"),
                            createdAt: "2026-01-01T12:00:00.000Z",
                            customAuthor: Nullable<MessageCustomAuthor>.value(MessageCustomAuthor(
                                displayName: .null,
                                profilePicture: Nullable<File>.value(File(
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
                                ))
                            )),
                            deletedAt: .null,
                            edited: false,
                            embeds: [
                                Embed(
                                    color: .null,
                                    description: .null,
                                    fields: [
                                        EmbedField(
                                            inline: true,
                                            name: "name",
                                            value: "value"
                                        )
                                    ],
                                    footer: .null,
                                    image: .null,
                                    thumbnail: .null,
                                    timestampAt: .null,
                                    title: .null,
                                    url: .null
                                )
                            ],
                            externalMessage: .null,
                            gifs: [
                                Gif(
                                    height: 1,
                                    originalUrl: "original_url",
                                    previewUrl: "preview_url",
                                    slug: "slug",
                                    title: "title",
                                    url: "url",
                                    width: 1
                                )
                            ],
                            id: "post_xxxxxxxxxxxxxxxxxxxxxx",
                            linkPreviews: [
                                MessageLinkPreview(
                                    description: .null,
                                    faviconUrl: .null,
                                    footer: .null,
                                    imageUrl: .null,
                                    processing: true,
                                    title: .null,
                                    url: "url"
                                )
                            ],
                            mentionedUserIds: [
                                "mentioned_user_ids"
                            ],
                            messageType: ChatMessageMessageType.regular,
                            pinned: false,
                            plainContent: Nullable<String>.value("Which detailing service should we demonstrate next?"),
                            poll: Nullable<ChatMessagePoll>.value(ChatMessagePoll(
                                options: [
                                    ChatMessagePollOption(
                                        id: "1",
                                        text: "Ceramic coating",
                                        voteCount: 0,
                                        voted: false
                                    )
                                ]
                            )),
                            reactionCounts: [
                                MessageReactionCount(
                                    kind: MessageReactionCountKind.like,
                                    reacted: true,
                                    totalScore: 1,
                                    userCount: 1,
                                    value: Nullable<String>.value("❤️")
                                )
                            ],
                            replyCount: 0,
                            replyingToMessageId: .null,
                            replyingToUserId: .null,
                            updatedAt: "2026-01-01T12:00:00.000Z",
                            viewCount: Nullable<Int>.value(0)
                        ))),
                        migratingFrom: .null,
                        owner: UserSummary(
                            badges: [
                                UserBadge(
                                    type: UserBadgeType.whopTeam
                                )
                            ],
                            id: "user_xxxxxxxxxxxxxx",
                            name: Nullable<String>.value("Dana Whitfield"),
                            profilePicture: UserProfilePicture(
                                url: "https://ui-avatars.com/api/"
                            ),
                            username: "danawhitfield"
                        ),
                        ownerEmail: .null,
                        ownerPhone: .null,
                        revenueBand: .null,
                        setupSteps: [
                            PartnerReferralRequestLeadSetupStep(
                                action: PartnerReferralRequestLeadSetupStepAction.kyc,
                                status: PartnerReferralRequestLeadSetupStepStatus.incomplete
                            )
                        ],
                        signedUpAt: "signed_up_at",
                        website: .null
                    )),
                    maxRedemptions: Nullable<Int>.value(1),
                    memberId: Nullable<String>.value("member_id"),
                    message: Nullable<String>.value("message"),
                    name: Nullable<String>.value("Prerit's Link 1"),
                    partner: UserSummary(
                        badges: [
                            UserBadge(
                                type: UserBadgeType.whopTeam
                            )
                        ],
                        id: "user_xxxxxxxxxxxxxx",
                        name: Nullable<String>.value("Dana Whitfield"),
                        profilePicture: UserProfilePicture(
                            url: "https://ui-avatars.com/api/"
                        ),
                        username: "danawhitfield"
                    ),
                    referringAccount: Nullable<AccountSummary>.value(AccountSummary(
                        id: "biz_xxxxxxxxxxxxxx",
                        title: "Shine Time Auto Detailing"
                    )),
                    requestType: PartnerReferralRequestRequestType.manual,
                    rewards: [
                        PartnerReferralReward(
                            botQualificationType: .null,
                            id: "id",
                            qualificationAmount: Money(
                                amount: "-1234.56",
                                currency: "usd",
                                decimals: 2,
                                displayDecimals: 2
                            ),
                            recipient: .null,
                            recipientId: .null,
                            rewardAmount: Money(
                                amount: "-1234.56",
                                currency: "usd",
                                decimals: 2,
                                displayDecimals: 2
                            )
                        )
                    ],
                    status: Nullable<PartnerReferralRequestStatus>.value(PartnerReferralRequestStatus.notStarted),
                    statusReason: Nullable<PartnerReferralRequestStatusReason>.value(PartnerReferralRequestStatusReason.expired),
                    updatedAt: "2026-01-01T12:00:00.000Z",
                    user: Nullable<UserSummary>.value(UserSummary(
                        badges: [
                            UserBadge(
                                type: UserBadgeType.whopTeam
                            )
                        ],
                        id: "user_xxxxxxxxxxxxxx",
                        name: Nullable<String>.value("Dana Whitfield"),
                        profilePicture: UserProfilePicture(
                            url: "https://ui-avatars.com/api/"
                        ),
                        username: "danawhitfield"
                    ))
                )
            ],
            pageInfo: ListPartnerReferralRequestsResponsePageInfo(
                endCursor: Nullable<String>.value("end_cursor"),
                hasNextPage: false,
                hasPreviousPage: false,
                startCursor: Nullable<String>.value("WyJjdXJzb3IiLDFd")
            )
        )
        let response = try await client.partnerReferralRequests.list(requestOptions: RequestOptions(additionalHeaders: stub.headers))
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
                        "banner_image_url": "banner_image_url",
                        "id": "id",
                        "logo_url": "logo_url",
                        "route": "route",
                        "title": "title"
                      },
                      "authorized_user_id": "authorized_user_id",
                      "code": "code",
                      "created_at": "created_at",
                      "expires_at": "expires_at",
                      "id": "id",
                      "lead": {
                        "business_type": "business_type",
                        "country": "country",
                        "industry_type": {
                          "business_type": {
                            "id": "id",
                            "name": "name"
                          },
                          "id": "id",
                          "name": "name"
                        },
                        "last_message": {
                          "attachments": [
                            {
                              "blurhash": null,
                              "content_type": null,
                              "created_at": "created_at",
                              "duration_seconds": null,
                              "filename": null,
                              "height": null,
                              "id": "id",
                              "object": "object",
                              "optimized_url": null,
                              "removed_by_moderation": true,
                              "size": null,
                              "upload_status": "pending",
                              "url": null,
                              "visibility": "public",
                              "waveform_url": null,
                              "width": null
                            },
                            {
                              "blurhash": null,
                              "content_type": null,
                              "created_at": "created_at",
                              "duration_seconds": null,
                              "filename": null,
                              "height": null,
                              "id": "id",
                              "object": "object",
                              "optimized_url": null,
                              "removed_by_moderation": true,
                              "size": null,
                              "upload_status": "pending",
                              "url": null,
                              "visibility": "public",
                              "waveform_url": null,
                              "width": null
                            }
                          ],
                          "author": null,
                          "author_is_team_member": true,
                          "author_user_id": "author_user_id",
                          "automation": {
                            "id": "id",
                            "name": "name"
                          },
                          "channel_id": "channel_id",
                          "content": "content",
                          "created_at": "created_at",
                          "custom_author": {
                            "display_name": null,
                            "profile_picture": null
                          },
                          "deleted_at": "deleted_at",
                          "edited": true,
                          "embeds": [
                            {
                              "color": null,
                              "description": null,
                              "fields": [],
                              "footer": null,
                              "image": null,
                              "thumbnail": null,
                              "timestamp_at": null,
                              "title": null,
                              "url": null
                            },
                            {
                              "color": null,
                              "description": null,
                              "fields": [],
                              "footer": null,
                              "image": null,
                              "thumbnail": null,
                              "timestamp_at": null,
                              "title": null,
                              "url": null
                            }
                          ],
                          "external_message": {
                            "object": "email_message",
                            "id": "id",
                            "status": "received"
                          },
                          "gifs": [
                            {
                              "height": 1,
                              "original_url": "original_url",
                              "preview_url": "preview_url",
                              "slug": "slug",
                              "title": "title",
                              "url": "url",
                              "width": 1
                            },
                            {
                              "height": 1,
                              "original_url": "original_url",
                              "preview_url": "preview_url",
                              "slug": "slug",
                              "title": "title",
                              "url": "url",
                              "width": 1
                            }
                          ],
                          "id": "id",
                          "link_previews": [
                            {
                              "description": null,
                              "favicon_url": null,
                              "footer": null,
                              "image_url": null,
                              "processing": true,
                              "title": null,
                              "url": "url"
                            },
                            {
                              "description": null,
                              "favicon_url": null,
                              "footer": null,
                              "image_url": null,
                              "processing": true,
                              "title": null,
                              "url": "url"
                            }
                          ],
                          "mentioned_user_ids": [
                            "mentioned_user_ids",
                            "mentioned_user_ids"
                          ],
                          "message_type": "regular",
                          "pinned": true,
                          "plain_content": "plain_content",
                          "poll": {
                            "options": []
                          },
                          "reaction_counts": [
                            {
                              "kind": "like",
                              "reacted": true,
                              "total_score": 1,
                              "user_count": 1,
                              "value": null
                            },
                            {
                              "kind": "like",
                              "reacted": true,
                              "total_score": 1,
                              "user_count": 1,
                              "value": null
                            }
                          ],
                          "reply_count": 1,
                          "replying_to_message": null,
                          "replying_to_message_id": "replying_to_message_id",
                          "replying_to_user_id": "replying_to_user_id",
                          "updated_at": "updated_at",
                          "view_count": 1
                        },
                        "migrating_from": "migrating_from",
                        "owner": {
                          "badges": [
                            {
                              "type": "whop_team"
                            },
                            {
                              "type": "whop_team"
                            }
                          ],
                          "id": "id",
                          "name": "name",
                          "profile_picture": {
                            "url": "url"
                          },
                          "username": "username"
                        },
                        "owner_email": "owner_email",
                        "owner_phone": "owner_phone",
                        "revenue_band": "revenue_band",
                        "setup_steps": [
                          {
                            "action": "kyc",
                            "status": "incomplete"
                          },
                          {
                            "action": "kyc",
                            "status": "incomplete"
                          }
                        ],
                        "signed_up_at": "signed_up_at",
                        "website": "website"
                      },
                      "max_redemptions": 1,
                      "member_id": "member_id",
                      "message": "message",
                      "name": "name",
                      "partner": {
                        "badges": [
                          {
                            "type": "whop_team"
                          },
                          {
                            "type": "whop_team"
                          }
                        ],
                        "id": "id",
                        "name": "name",
                        "profile_picture": {
                          "url": "url"
                        },
                        "username": "username"
                      },
                      "referring_account": {
                        "id": "id",
                        "title": "title"
                      },
                      "request_type": "manual",
                      "rewards": [
                        {
                          "bot_qualification_type": "sales",
                          "id": "id",
                          "qualification_amount": {
                            "amount": "amount",
                            "currency": "currency",
                            "decimals": 1,
                            "display_decimals": 1
                          },
                          "recipient": "business",
                          "recipient_id": "recipient_id",
                          "reward_amount": {
                            "amount": "amount",
                            "currency": "currency",
                            "decimals": 1,
                            "display_decimals": 1
                          }
                        },
                        {
                          "bot_qualification_type": "sales",
                          "id": "id",
                          "qualification_amount": {
                            "amount": "amount",
                            "currency": "currency",
                            "decimals": 1,
                            "display_decimals": 1
                          },
                          "recipient": "business",
                          "recipient_id": "recipient_id",
                          "reward_amount": {
                            "amount": "amount",
                            "currency": "currency",
                            "decimals": 1,
                            "display_decimals": 1
                          }
                        }
                      ],
                      "status": "not_started",
                      "status_reason": "expired",
                      "updated_at": "updated_at",
                      "user": {
                        "badges": [
                          {
                            "type": "whop_team"
                          },
                          {
                            "type": "whop_team"
                          }
                        ],
                        "id": "id",
                        "name": "name",
                        "profile_picture": {
                          "url": "url"
                        },
                        "username": "username"
                      }
                    },
                    {
                      "account": {
                        "banner_image_url": "banner_image_url",
                        "id": "id",
                        "logo_url": "logo_url",
                        "route": "route",
                        "title": "title"
                      },
                      "authorized_user_id": "authorized_user_id",
                      "code": "code",
                      "created_at": "created_at",
                      "expires_at": "expires_at",
                      "id": "id",
                      "lead": {
                        "business_type": "business_type",
                        "country": "country",
                        "industry_type": {
                          "business_type": {
                            "id": "id",
                            "name": "name"
                          },
                          "id": "id",
                          "name": "name"
                        },
                        "last_message": {
                          "attachments": [
                            {
                              "blurhash": null,
                              "content_type": null,
                              "created_at": "created_at",
                              "duration_seconds": null,
                              "filename": null,
                              "height": null,
                              "id": "id",
                              "object": "object",
                              "optimized_url": null,
                              "removed_by_moderation": true,
                              "size": null,
                              "upload_status": "pending",
                              "url": null,
                              "visibility": "public",
                              "waveform_url": null,
                              "width": null
                            },
                            {
                              "blurhash": null,
                              "content_type": null,
                              "created_at": "created_at",
                              "duration_seconds": null,
                              "filename": null,
                              "height": null,
                              "id": "id",
                              "object": "object",
                              "optimized_url": null,
                              "removed_by_moderation": true,
                              "size": null,
                              "upload_status": "pending",
                              "url": null,
                              "visibility": "public",
                              "waveform_url": null,
                              "width": null
                            }
                          ],
                          "author": null,
                          "author_is_team_member": true,
                          "author_user_id": "author_user_id",
                          "automation": {
                            "id": "id",
                            "name": "name"
                          },
                          "channel_id": "channel_id",
                          "content": "content",
                          "created_at": "created_at",
                          "custom_author": {
                            "display_name": null,
                            "profile_picture": null
                          },
                          "deleted_at": "deleted_at",
                          "edited": true,
                          "embeds": [
                            {
                              "color": null,
                              "description": null,
                              "fields": [],
                              "footer": null,
                              "image": null,
                              "thumbnail": null,
                              "timestamp_at": null,
                              "title": null,
                              "url": null
                            },
                            {
                              "color": null,
                              "description": null,
                              "fields": [],
                              "footer": null,
                              "image": null,
                              "thumbnail": null,
                              "timestamp_at": null,
                              "title": null,
                              "url": null
                            }
                          ],
                          "external_message": {
                            "object": "email_message",
                            "id": "id",
                            "status": "received"
                          },
                          "gifs": [
                            {
                              "height": 1,
                              "original_url": "original_url",
                              "preview_url": "preview_url",
                              "slug": "slug",
                              "title": "title",
                              "url": "url",
                              "width": 1
                            },
                            {
                              "height": 1,
                              "original_url": "original_url",
                              "preview_url": "preview_url",
                              "slug": "slug",
                              "title": "title",
                              "url": "url",
                              "width": 1
                            }
                          ],
                          "id": "id",
                          "link_previews": [
                            {
                              "description": null,
                              "favicon_url": null,
                              "footer": null,
                              "image_url": null,
                              "processing": true,
                              "title": null,
                              "url": "url"
                            },
                            {
                              "description": null,
                              "favicon_url": null,
                              "footer": null,
                              "image_url": null,
                              "processing": true,
                              "title": null,
                              "url": "url"
                            }
                          ],
                          "mentioned_user_ids": [
                            "mentioned_user_ids",
                            "mentioned_user_ids"
                          ],
                          "message_type": "regular",
                          "pinned": true,
                          "plain_content": "plain_content",
                          "poll": {
                            "options": []
                          },
                          "reaction_counts": [
                            {
                              "kind": "like",
                              "reacted": true,
                              "total_score": 1,
                              "user_count": 1,
                              "value": null
                            },
                            {
                              "kind": "like",
                              "reacted": true,
                              "total_score": 1,
                              "user_count": 1,
                              "value": null
                            }
                          ],
                          "reply_count": 1,
                          "replying_to_message": null,
                          "replying_to_message_id": "replying_to_message_id",
                          "replying_to_user_id": "replying_to_user_id",
                          "updated_at": "updated_at",
                          "view_count": 1
                        },
                        "migrating_from": "migrating_from",
                        "owner": {
                          "badges": [
                            {
                              "type": "whop_team"
                            },
                            {
                              "type": "whop_team"
                            }
                          ],
                          "id": "id",
                          "name": "name",
                          "profile_picture": {
                            "url": "url"
                          },
                          "username": "username"
                        },
                        "owner_email": "owner_email",
                        "owner_phone": "owner_phone",
                        "revenue_band": "revenue_band",
                        "setup_steps": [
                          {
                            "action": "kyc",
                            "status": "incomplete"
                          },
                          {
                            "action": "kyc",
                            "status": "incomplete"
                          }
                        ],
                        "signed_up_at": "signed_up_at",
                        "website": "website"
                      },
                      "max_redemptions": 1,
                      "member_id": "member_id",
                      "message": "message",
                      "name": "name",
                      "partner": {
                        "badges": [
                          {
                            "type": "whop_team"
                          },
                          {
                            "type": "whop_team"
                          }
                        ],
                        "id": "id",
                        "name": "name",
                        "profile_picture": {
                          "url": "url"
                        },
                        "username": "username"
                      },
                      "referring_account": {
                        "id": "id",
                        "title": "title"
                      },
                      "request_type": "manual",
                      "rewards": [
                        {
                          "bot_qualification_type": "sales",
                          "id": "id",
                          "qualification_amount": {
                            "amount": "amount",
                            "currency": "currency",
                            "decimals": 1,
                            "display_decimals": 1
                          },
                          "recipient": "business",
                          "recipient_id": "recipient_id",
                          "reward_amount": {
                            "amount": "amount",
                            "currency": "currency",
                            "decimals": 1,
                            "display_decimals": 1
                          }
                        },
                        {
                          "bot_qualification_type": "sales",
                          "id": "id",
                          "qualification_amount": {
                            "amount": "amount",
                            "currency": "currency",
                            "decimals": 1,
                            "display_decimals": 1
                          },
                          "recipient": "business",
                          "recipient_id": "recipient_id",
                          "reward_amount": {
                            "amount": "amount",
                            "currency": "currency",
                            "decimals": 1,
                            "display_decimals": 1
                          }
                        }
                      ],
                      "status": "not_started",
                      "status_reason": "expired",
                      "updated_at": "updated_at",
                      "user": {
                        "badges": [
                          {
                            "type": "whop_team"
                          },
                          {
                            "type": "whop_team"
                          }
                        ],
                        "id": "id",
                        "name": "name",
                        "profile_picture": {
                          "url": "url"
                        },
                        "username": "username"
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
        let expectedResponse = ListPartnerReferralRequestsResponse(
            data: [
                PartnerReferralRequest(
                    account: Nullable<StorefrontAccount>.value(StorefrontAccount(
                        bannerImageUrl: Nullable<String>.value("banner_image_url"),
                        id: "id",
                        logoUrl: Nullable<String>.value("logo_url"),
                        route: "route",
                        title: "title"
                    )),
                    authorizedUserId: Nullable<String>.value("authorized_user_id"),
                    code: Nullable<String>.value("code"),
                    createdAt: "created_at",
                    expiresAt: Nullable<String>.value("expires_at"),
                    id: "id",
                    lead: Nullable<PartnerReferralRequestLead>.value(PartnerReferralRequestLead(
                        businessType: Nullable<String>.value("business_type"),
                        country: Nullable<String>.value("country"),
                        industryType: Nullable<IndustryTypeReference>.value(IndustryTypeReference(
                            businessType: BusinessTypeReference(
                                id: "id",
                                name: "name"
                            ),
                            id: "id",
                            name: "name"
                        )),
                        lastMessage: Optional(Nullable<ChatMessage>.value(ChatMessage(
                            attachments: [
                                File(
                                    blurhash: .null,
                                    contentType: .null,
                                    createdAt: "created_at",
                                    durationSeconds: .null,
                                    filename: .null,
                                    height: .null,
                                    id: "id",
                                    object: "object",
                                    optimizedUrl: .null,
                                    removedByModeration: true,
                                    size: .null,
                                    uploadStatus: FileUploadStatus.pending,
                                    url: .null,
                                    visibility: FileVisibility.public,
                                    waveformUrl: .null,
                                    width: .null
                                ),
                                File(
                                    blurhash: .null,
                                    contentType: .null,
                                    createdAt: "created_at",
                                    durationSeconds: .null,
                                    filename: .null,
                                    height: .null,
                                    id: "id",
                                    object: "object",
                                    optimizedUrl: .null,
                                    removedByModeration: true,
                                    size: .null,
                                    uploadStatus: FileUploadStatus.pending,
                                    url: .null,
                                    visibility: FileVisibility.public,
                                    waveformUrl: .null,
                                    width: .null
                                )
                            ],
                            author: .null,
                            authorIsTeamMember: true,
                            authorUserId: Nullable<String>.value("author_user_id"),
                            automation: Nullable<MessageAutomation>.value(MessageAutomation(
                                id: "id",
                                name: "name"
                            )),
                            channelId: "channel_id",
                            content: Nullable<String>.value("content"),
                            createdAt: "created_at",
                            customAuthor: Nullable<MessageCustomAuthor>.value(MessageCustomAuthor(
                                displayName: .null,
                                profilePicture: .null
                            )),
                            deletedAt: Nullable<String>.value("deleted_at"),
                            edited: true,
                            embeds: [
                                Embed(
                                    color: .null,
                                    description: .null,
                                    fields: [],
                                    footer: .null,
                                    image: .null,
                                    thumbnail: .null,
                                    timestampAt: .null,
                                    title: .null,
                                    url: .null
                                ),
                                Embed(
                                    color: .null,
                                    description: .null,
                                    fields: [],
                                    footer: .null,
                                    image: .null,
                                    thumbnail: .null,
                                    timestampAt: .null,
                                    title: .null,
                                    url: .null
                                )
                            ],
                            externalMessage: Nullable<ExternalMessage>.value(ExternalMessage.emailMessage(
                                .init(
                                    clickedAt: .null,
                                    fromAddress: .null,
                                    id: "id",
                                    openedAt: .null,
                                    status: ExternalMessageEmailStatus.received,
                                    subject: .null,
                                    toAddress: .null,
                                    additionalProperties: [
                                        "object": JSONValue.string("email_message")
                                    ]
                                )
                            )),
                            gifs: [
                                Gif(
                                    height: 1,
                                    originalUrl: "original_url",
                                    previewUrl: "preview_url",
                                    slug: "slug",
                                    title: "title",
                                    url: "url",
                                    width: 1
                                ),
                                Gif(
                                    height: 1,
                                    originalUrl: "original_url",
                                    previewUrl: "preview_url",
                                    slug: "slug",
                                    title: "title",
                                    url: "url",
                                    width: 1
                                )
                            ],
                            id: "id",
                            linkPreviews: [
                                MessageLinkPreview(
                                    description: .null,
                                    faviconUrl: .null,
                                    footer: .null,
                                    imageUrl: .null,
                                    processing: true,
                                    title: .null,
                                    url: "url"
                                ),
                                MessageLinkPreview(
                                    description: .null,
                                    faviconUrl: .null,
                                    footer: .null,
                                    imageUrl: .null,
                                    processing: true,
                                    title: .null,
                                    url: "url"
                                )
                            ],
                            mentionedUserIds: [
                                "mentioned_user_ids",
                                "mentioned_user_ids"
                            ],
                            messageType: ChatMessageMessageType.regular,
                            pinned: true,
                            plainContent: Nullable<String>.value("plain_content"),
                            poll: Nullable<ChatMessagePoll>.value(ChatMessagePoll(
                                options: []
                            )),
                            reactionCounts: [
                                MessageReactionCount(
                                    kind: MessageReactionCountKind.like,
                                    reacted: true,
                                    totalScore: 1,
                                    userCount: 1,
                                    value: .null
                                ),
                                MessageReactionCount(
                                    kind: MessageReactionCountKind.like,
                                    reacted: true,
                                    totalScore: 1,
                                    userCount: 1,
                                    value: .null
                                )
                            ],
                            replyCount: 1,
                            replyingToMessage: Optional(.null),
                            replyingToMessageId: Nullable<String>.value("replying_to_message_id"),
                            replyingToUserId: Nullable<String>.value("replying_to_user_id"),
                            updatedAt: "updated_at",
                            viewCount: Nullable<Int>.value(1)
                        ))),
                        migratingFrom: Nullable<String>.value("migrating_from"),
                        owner: UserSummary(
                            badges: [
                                UserBadge(
                                    type: UserBadgeType.whopTeam
                                ),
                                UserBadge(
                                    type: UserBadgeType.whopTeam
                                )
                            ],
                            id: "id",
                            name: Nullable<String>.value("name"),
                            profilePicture: UserProfilePicture(
                                url: "url"
                            ),
                            username: "username"
                        ),
                        ownerEmail: Nullable<String>.value("owner_email"),
                        ownerPhone: Nullable<String>.value("owner_phone"),
                        revenueBand: Nullable<String>.value("revenue_band"),
                        setupSteps: [
                            PartnerReferralRequestLeadSetupStep(
                                action: PartnerReferralRequestLeadSetupStepAction.kyc,
                                status: PartnerReferralRequestLeadSetupStepStatus.incomplete
                            ),
                            PartnerReferralRequestLeadSetupStep(
                                action: PartnerReferralRequestLeadSetupStepAction.kyc,
                                status: PartnerReferralRequestLeadSetupStepStatus.incomplete
                            )
                        ],
                        signedUpAt: "signed_up_at",
                        website: Nullable<String>.value("website")
                    )),
                    maxRedemptions: Nullable<Int>.value(1),
                    memberId: Nullable<String>.value("member_id"),
                    message: Nullable<String>.value("message"),
                    name: Nullable<String>.value("name"),
                    partner: UserSummary(
                        badges: [
                            UserBadge(
                                type: UserBadgeType.whopTeam
                            ),
                            UserBadge(
                                type: UserBadgeType.whopTeam
                            )
                        ],
                        id: "id",
                        name: Nullable<String>.value("name"),
                        profilePicture: UserProfilePicture(
                            url: "url"
                        ),
                        username: "username"
                    ),
                    referringAccount: Nullable<AccountSummary>.value(AccountSummary(
                        id: "id",
                        title: "title"
                    )),
                    requestType: PartnerReferralRequestRequestType.manual,
                    rewards: [
                        PartnerReferralReward(
                            botQualificationType: Nullable<PartnerReferralRewardBotQualificationType>.value(PartnerReferralRewardBotQualificationType.sales),
                            id: "id",
                            qualificationAmount: Money(
                                amount: "amount",
                                currency: "currency",
                                decimals: 1,
                                displayDecimals: 1
                            ),
                            recipient: Nullable<PartnerReferralRewardRecipient>.value(PartnerReferralRewardRecipient.business),
                            recipientId: Nullable<String>.value("recipient_id"),
                            rewardAmount: Money(
                                amount: "amount",
                                currency: "currency",
                                decimals: 1,
                                displayDecimals: 1
                            )
                        ),
                        PartnerReferralReward(
                            botQualificationType: Nullable<PartnerReferralRewardBotQualificationType>.value(PartnerReferralRewardBotQualificationType.sales),
                            id: "id",
                            qualificationAmount: Money(
                                amount: "amount",
                                currency: "currency",
                                decimals: 1,
                                displayDecimals: 1
                            ),
                            recipient: Nullable<PartnerReferralRewardRecipient>.value(PartnerReferralRewardRecipient.business),
                            recipientId: Nullable<String>.value("recipient_id"),
                            rewardAmount: Money(
                                amount: "amount",
                                currency: "currency",
                                decimals: 1,
                                displayDecimals: 1
                            )
                        )
                    ],
                    status: Nullable<PartnerReferralRequestStatus>.value(PartnerReferralRequestStatus.notStarted),
                    statusReason: Nullable<PartnerReferralRequestStatusReason>.value(PartnerReferralRequestStatusReason.expired),
                    updatedAt: "updated_at",
                    user: Nullable<UserSummary>.value(UserSummary(
                        badges: [
                            UserBadge(
                                type: UserBadgeType.whopTeam
                            ),
                            UserBadge(
                                type: UserBadgeType.whopTeam
                            )
                        ],
                        id: "id",
                        name: Nullable<String>.value("name"),
                        profilePicture: UserProfilePicture(
                            url: "url"
                        ),
                        username: "username"
                    ))
                ),
                PartnerReferralRequest(
                    account: Nullable<StorefrontAccount>.value(StorefrontAccount(
                        bannerImageUrl: Nullable<String>.value("banner_image_url"),
                        id: "id",
                        logoUrl: Nullable<String>.value("logo_url"),
                        route: "route",
                        title: "title"
                    )),
                    authorizedUserId: Nullable<String>.value("authorized_user_id"),
                    code: Nullable<String>.value("code"),
                    createdAt: "created_at",
                    expiresAt: Nullable<String>.value("expires_at"),
                    id: "id",
                    lead: Nullable<PartnerReferralRequestLead>.value(PartnerReferralRequestLead(
                        businessType: Nullable<String>.value("business_type"),
                        country: Nullable<String>.value("country"),
                        industryType: Nullable<IndustryTypeReference>.value(IndustryTypeReference(
                            businessType: BusinessTypeReference(
                                id: "id",
                                name: "name"
                            ),
                            id: "id",
                            name: "name"
                        )),
                        lastMessage: Optional(Nullable<ChatMessage>.value(ChatMessage(
                            attachments: [
                                File(
                                    blurhash: .null,
                                    contentType: .null,
                                    createdAt: "created_at",
                                    durationSeconds: .null,
                                    filename: .null,
                                    height: .null,
                                    id: "id",
                                    object: "object",
                                    optimizedUrl: .null,
                                    removedByModeration: true,
                                    size: .null,
                                    uploadStatus: FileUploadStatus.pending,
                                    url: .null,
                                    visibility: FileVisibility.public,
                                    waveformUrl: .null,
                                    width: .null
                                ),
                                File(
                                    blurhash: .null,
                                    contentType: .null,
                                    createdAt: "created_at",
                                    durationSeconds: .null,
                                    filename: .null,
                                    height: .null,
                                    id: "id",
                                    object: "object",
                                    optimizedUrl: .null,
                                    removedByModeration: true,
                                    size: .null,
                                    uploadStatus: FileUploadStatus.pending,
                                    url: .null,
                                    visibility: FileVisibility.public,
                                    waveformUrl: .null,
                                    width: .null
                                )
                            ],
                            author: .null,
                            authorIsTeamMember: true,
                            authorUserId: Nullable<String>.value("author_user_id"),
                            automation: Nullable<MessageAutomation>.value(MessageAutomation(
                                id: "id",
                                name: "name"
                            )),
                            channelId: "channel_id",
                            content: Nullable<String>.value("content"),
                            createdAt: "created_at",
                            customAuthor: Nullable<MessageCustomAuthor>.value(MessageCustomAuthor(
                                displayName: .null,
                                profilePicture: .null
                            )),
                            deletedAt: Nullable<String>.value("deleted_at"),
                            edited: true,
                            embeds: [
                                Embed(
                                    color: .null,
                                    description: .null,
                                    fields: [],
                                    footer: .null,
                                    image: .null,
                                    thumbnail: .null,
                                    timestampAt: .null,
                                    title: .null,
                                    url: .null
                                ),
                                Embed(
                                    color: .null,
                                    description: .null,
                                    fields: [],
                                    footer: .null,
                                    image: .null,
                                    thumbnail: .null,
                                    timestampAt: .null,
                                    title: .null,
                                    url: .null
                                )
                            ],
                            externalMessage: Nullable<ExternalMessage>.value(ExternalMessage.emailMessage(
                                .init(
                                    clickedAt: .null,
                                    fromAddress: .null,
                                    id: "id",
                                    openedAt: .null,
                                    status: ExternalMessageEmailStatus.received,
                                    subject: .null,
                                    toAddress: .null,
                                    additionalProperties: [
                                        "object": JSONValue.string("email_message")
                                    ]
                                )
                            )),
                            gifs: [
                                Gif(
                                    height: 1,
                                    originalUrl: "original_url",
                                    previewUrl: "preview_url",
                                    slug: "slug",
                                    title: "title",
                                    url: "url",
                                    width: 1
                                ),
                                Gif(
                                    height: 1,
                                    originalUrl: "original_url",
                                    previewUrl: "preview_url",
                                    slug: "slug",
                                    title: "title",
                                    url: "url",
                                    width: 1
                                )
                            ],
                            id: "id",
                            linkPreviews: [
                                MessageLinkPreview(
                                    description: .null,
                                    faviconUrl: .null,
                                    footer: .null,
                                    imageUrl: .null,
                                    processing: true,
                                    title: .null,
                                    url: "url"
                                ),
                                MessageLinkPreview(
                                    description: .null,
                                    faviconUrl: .null,
                                    footer: .null,
                                    imageUrl: .null,
                                    processing: true,
                                    title: .null,
                                    url: "url"
                                )
                            ],
                            mentionedUserIds: [
                                "mentioned_user_ids",
                                "mentioned_user_ids"
                            ],
                            messageType: ChatMessageMessageType.regular,
                            pinned: true,
                            plainContent: Nullable<String>.value("plain_content"),
                            poll: Nullable<ChatMessagePoll>.value(ChatMessagePoll(
                                options: []
                            )),
                            reactionCounts: [
                                MessageReactionCount(
                                    kind: MessageReactionCountKind.like,
                                    reacted: true,
                                    totalScore: 1,
                                    userCount: 1,
                                    value: .null
                                ),
                                MessageReactionCount(
                                    kind: MessageReactionCountKind.like,
                                    reacted: true,
                                    totalScore: 1,
                                    userCount: 1,
                                    value: .null
                                )
                            ],
                            replyCount: 1,
                            replyingToMessage: Optional(.null),
                            replyingToMessageId: Nullable<String>.value("replying_to_message_id"),
                            replyingToUserId: Nullable<String>.value("replying_to_user_id"),
                            updatedAt: "updated_at",
                            viewCount: Nullable<Int>.value(1)
                        ))),
                        migratingFrom: Nullable<String>.value("migrating_from"),
                        owner: UserSummary(
                            badges: [
                                UserBadge(
                                    type: UserBadgeType.whopTeam
                                ),
                                UserBadge(
                                    type: UserBadgeType.whopTeam
                                )
                            ],
                            id: "id",
                            name: Nullable<String>.value("name"),
                            profilePicture: UserProfilePicture(
                                url: "url"
                            ),
                            username: "username"
                        ),
                        ownerEmail: Nullable<String>.value("owner_email"),
                        ownerPhone: Nullable<String>.value("owner_phone"),
                        revenueBand: Nullable<String>.value("revenue_band"),
                        setupSteps: [
                            PartnerReferralRequestLeadSetupStep(
                                action: PartnerReferralRequestLeadSetupStepAction.kyc,
                                status: PartnerReferralRequestLeadSetupStepStatus.incomplete
                            ),
                            PartnerReferralRequestLeadSetupStep(
                                action: PartnerReferralRequestLeadSetupStepAction.kyc,
                                status: PartnerReferralRequestLeadSetupStepStatus.incomplete
                            )
                        ],
                        signedUpAt: "signed_up_at",
                        website: Nullable<String>.value("website")
                    )),
                    maxRedemptions: Nullable<Int>.value(1),
                    memberId: Nullable<String>.value("member_id"),
                    message: Nullable<String>.value("message"),
                    name: Nullable<String>.value("name"),
                    partner: UserSummary(
                        badges: [
                            UserBadge(
                                type: UserBadgeType.whopTeam
                            ),
                            UserBadge(
                                type: UserBadgeType.whopTeam
                            )
                        ],
                        id: "id",
                        name: Nullable<String>.value("name"),
                        profilePicture: UserProfilePicture(
                            url: "url"
                        ),
                        username: "username"
                    ),
                    referringAccount: Nullable<AccountSummary>.value(AccountSummary(
                        id: "id",
                        title: "title"
                    )),
                    requestType: PartnerReferralRequestRequestType.manual,
                    rewards: [
                        PartnerReferralReward(
                            botQualificationType: Nullable<PartnerReferralRewardBotQualificationType>.value(PartnerReferralRewardBotQualificationType.sales),
                            id: "id",
                            qualificationAmount: Money(
                                amount: "amount",
                                currency: "currency",
                                decimals: 1,
                                displayDecimals: 1
                            ),
                            recipient: Nullable<PartnerReferralRewardRecipient>.value(PartnerReferralRewardRecipient.business),
                            recipientId: Nullable<String>.value("recipient_id"),
                            rewardAmount: Money(
                                amount: "amount",
                                currency: "currency",
                                decimals: 1,
                                displayDecimals: 1
                            )
                        ),
                        PartnerReferralReward(
                            botQualificationType: Nullable<PartnerReferralRewardBotQualificationType>.value(PartnerReferralRewardBotQualificationType.sales),
                            id: "id",
                            qualificationAmount: Money(
                                amount: "amount",
                                currency: "currency",
                                decimals: 1,
                                displayDecimals: 1
                            ),
                            recipient: Nullable<PartnerReferralRewardRecipient>.value(PartnerReferralRewardRecipient.business),
                            recipientId: Nullable<String>.value("recipient_id"),
                            rewardAmount: Money(
                                amount: "amount",
                                currency: "currency",
                                decimals: 1,
                                displayDecimals: 1
                            )
                        )
                    ],
                    status: Nullable<PartnerReferralRequestStatus>.value(PartnerReferralRequestStatus.notStarted),
                    statusReason: Nullable<PartnerReferralRequestStatusReason>.value(PartnerReferralRequestStatusReason.expired),
                    updatedAt: "updated_at",
                    user: Nullable<UserSummary>.value(UserSummary(
                        badges: [
                            UserBadge(
                                type: UserBadgeType.whopTeam
                            ),
                            UserBadge(
                                type: UserBadgeType.whopTeam
                            )
                        ],
                        id: "id",
                        name: Nullable<String>.value("name"),
                        profilePicture: UserProfilePicture(
                            url: "url"
                        ),
                        username: "username"
                    ))
                )
            ],
            pageInfo: ListPartnerReferralRequestsResponsePageInfo(
                endCursor: Nullable<String>.value("end_cursor"),
                hasNextPage: true,
                hasPreviousPage: true,
                startCursor: Nullable<String>.value("start_cursor")
            )
        )
        let response = try await client.partnerReferralRequests.list(requestOptions: RequestOptions(additionalHeaders: stub.headers))
        try #require(response == expectedResponse)
    }

    @Test func create1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "account": {
                    "banner_image_url": "banner_image_url",
                    "id": "biz_xxxxxxxxxxxxxx",
                    "logo_url": "https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx",
                    "route": "shine-time-auto-detailing",
                    "title": "Shine Time Auto Detailing"
                  },
                  "authorized_user_id": "authorized_user_id",
                  "code": "named-link",
                  "created_at": "2026-01-01T12:00:00.000Z",
                  "expires_at": "expires_at",
                  "id": "prfr_xxxxxxxxxxxxxx",
                  "lead": {
                    "business_type": "business_type",
                    "country": "country",
                    "industry_type": {
                      "business_type": {
                        "id": "education",
                        "name": "Education"
                      },
                      "id": "equity_research",
                      "name": "Equity research"
                    },
                    "last_message": {
                      "attachments": [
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
                      "author": {
                        "badges": [
                          {
                            "type": "whop_team"
                          }
                        ],
                        "id": "user_xxxxxxxxxxxxxx",
                        "name": "Dana Whitfield",
                        "profile_picture": {
                          "url": "https://ui-avatars.com/api/"
                        },
                        "username": "danawhitfield"
                      },
                      "author_is_team_member": false,
                      "author_user_id": "user_xxxxxxxxxxxxxx",
                      "automation": {
                        "id": "id",
                        "name": "name"
                      },
                      "channel_id": "feed_xxxxxxxxxxxxxxxxxxxxxx",
                      "content": "Which detailing service should we demonstrate next?",
                      "created_at": "2026-01-01T12:00:00.000Z",
                      "custom_author": {
                        "display_name": null,
                        "profile_picture": {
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
                      },
                      "deleted_at": "deleted_at",
                      "edited": false,
                      "embeds": [
                        {
                          "color": null,
                          "description": null,
                          "fields": [
                            {
                              "inline": true,
                              "name": "name",
                              "value": "value"
                            }
                          ],
                          "footer": null,
                          "image": null,
                          "thumbnail": null,
                          "timestamp_at": null,
                          "title": null,
                          "url": null
                        }
                      ],
                      "external_message": {
                        "clicked_at": null,
                        "from_address": null,
                        "id": "id",
                        "opened_at": null,
                        "status": "received",
                        "subject": null,
                        "to_address": null,
                        "object": "email_message"
                      },
                      "gifs": [
                        {
                          "height": 1,
                          "original_url": "original_url",
                          "preview_url": "preview_url",
                          "slug": "slug",
                          "title": "title",
                          "url": "url",
                          "width": 1
                        }
                      ],
                      "id": "post_xxxxxxxxxxxxxxxxxxxxxx",
                      "link_previews": [
                        {
                          "description": null,
                          "favicon_url": null,
                          "footer": null,
                          "image_url": null,
                          "processing": true,
                          "title": null,
                          "url": "url"
                        }
                      ],
                      "mentioned_user_ids": [
                        "mentioned_user_ids"
                      ],
                      "message_type": "regular",
                      "pinned": false,
                      "plain_content": "Which detailing service should we demonstrate next?",
                      "poll": {
                        "options": [
                          {
                            "id": "1",
                            "text": "Ceramic coating",
                            "vote_count": 0,
                            "voted": false
                          }
                        ]
                      },
                      "reaction_counts": [
                        {
                          "kind": "like",
                          "reacted": true,
                          "total_score": 1,
                          "user_count": 1,
                          "value": "❤️"
                        }
                      ],
                      "reply_count": 0,
                      "replying_to_message_id": "replying_to_message_id",
                      "replying_to_user_id": "replying_to_user_id",
                      "updated_at": "2026-01-01T12:00:00.000Z",
                      "view_count": 0
                    },
                    "migrating_from": "migrating_from",
                    "owner": {
                      "badges": [
                        {
                          "type": "whop_team"
                        }
                      ],
                      "id": "user_xxxxxxxxxxxxxx",
                      "name": "Dana Whitfield",
                      "profile_picture": {
                        "url": "https://ui-avatars.com/api/"
                      },
                      "username": "danawhitfield"
                    },
                    "owner_email": "owner_email",
                    "owner_phone": "owner_phone",
                    "revenue_band": "revenue_band",
                    "setup_steps": [
                      {
                        "action": "kyc",
                        "status": "incomplete"
                      }
                    ],
                    "signed_up_at": "signed_up_at",
                    "website": "website"
                  },
                  "max_redemptions": 1,
                  "member_id": "member_id",
                  "message": "message",
                  "name": "Prerit's Link 1",
                  "partner": {
                    "badges": [
                      {
                        "type": "whop_team"
                      }
                    ],
                    "id": "user_xxxxxxxxxxxxxx",
                    "name": "Dana Whitfield",
                    "profile_picture": {
                      "url": "https://ui-avatars.com/api/"
                    },
                    "username": "danawhitfield"
                  },
                  "referring_account": {
                    "id": "biz_xxxxxxxxxxxxxx",
                    "title": "Shine Time Auto Detailing"
                  },
                  "request_type": "manual",
                  "rewards": [
                    {
                      "bot_qualification_type": "sales",
                      "id": "id",
                      "qualification_amount": {
                        "amount": "-1234.56",
                        "currency": "usd",
                        "decimals": 2,
                        "display_decimals": 2
                      },
                      "recipient": "business",
                      "recipient_id": "recipient_id",
                      "reward_amount": {
                        "amount": "-1234.56",
                        "currency": "usd",
                        "decimals": 2,
                        "display_decimals": 2
                      }
                    }
                  ],
                  "status": "not_started",
                  "status_reason": "expired",
                  "updated_at": "2026-01-01T12:00:00.000Z",
                  "user": {
                    "badges": [
                      {
                        "type": "whop_team"
                      }
                    ],
                    "id": "user_xxxxxxxxxxxxxx",
                    "name": "Dana Whitfield",
                    "profile_picture": {
                      "url": "https://ui-avatars.com/api/"
                    },
                    "username": "danawhitfield"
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
        let expectedResponse = PartnerReferralRequest(
            account: Nullable<StorefrontAccount>.value(StorefrontAccount(
                bannerImageUrl: Nullable<String>.value("banner_image_url"),
                id: "biz_xxxxxxxxxxxxxx",
                logoUrl: Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"),
                route: "shine-time-auto-detailing",
                title: "Shine Time Auto Detailing"
            )),
            authorizedUserId: Nullable<String>.value("authorized_user_id"),
            code: Nullable<String>.value("named-link"),
            createdAt: "2026-01-01T12:00:00.000Z",
            expiresAt: Nullable<String>.value("expires_at"),
            id: "prfr_xxxxxxxxxxxxxx",
            lead: Nullable<PartnerReferralRequestLead>.value(PartnerReferralRequestLead(
                businessType: Nullable<String>.value("business_type"),
                country: Nullable<String>.value("country"),
                industryType: Nullable<IndustryTypeReference>.value(IndustryTypeReference(
                    businessType: BusinessTypeReference(
                        id: "education",
                        name: "Education"
                    ),
                    id: "equity_research",
                    name: "Equity research"
                )),
                lastMessage: Optional(Nullable<ChatMessage>.value(ChatMessage(
                    attachments: [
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
                    author: Nullable<UserSummary>.value(UserSummary(
                        badges: [
                            UserBadge(
                                type: UserBadgeType.whopTeam
                            )
                        ],
                        id: "user_xxxxxxxxxxxxxx",
                        name: Nullable<String>.value("Dana Whitfield"),
                        profilePicture: UserProfilePicture(
                            url: "https://ui-avatars.com/api/"
                        ),
                        username: "danawhitfield"
                    )),
                    authorIsTeamMember: false,
                    authorUserId: Nullable<String>.value("user_xxxxxxxxxxxxxx"),
                    automation: Nullable<MessageAutomation>.value(MessageAutomation(
                        id: "id",
                        name: "name"
                    )),
                    channelId: "feed_xxxxxxxxxxxxxxxxxxxxxx",
                    content: Nullable<String>.value("Which detailing service should we demonstrate next?"),
                    createdAt: "2026-01-01T12:00:00.000Z",
                    customAuthor: Nullable<MessageCustomAuthor>.value(MessageCustomAuthor(
                        displayName: .null,
                        profilePicture: Nullable<File>.value(File(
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
                        ))
                    )),
                    deletedAt: Nullable<String>.value("deleted_at"),
                    edited: false,
                    embeds: [
                        Embed(
                            color: .null,
                            description: .null,
                            fields: [
                                EmbedField(
                                    inline: true,
                                    name: "name",
                                    value: "value"
                                )
                            ],
                            footer: .null,
                            image: .null,
                            thumbnail: .null,
                            timestampAt: .null,
                            title: .null,
                            url: .null
                        )
                    ],
                    externalMessage: Nullable<ExternalMessage>.value(ExternalMessage.emailMessage(
                        .init(
                            clickedAt: .null,
                            fromAddress: .null,
                            id: "id",
                            openedAt: .null,
                            status: ExternalMessageEmailStatus.received,
                            subject: .null,
                            toAddress: .null,
                            additionalProperties: [
                                "object": JSONValue.string("email_message")
                            ]
                        )
                    )),
                    gifs: [
                        Gif(
                            height: 1,
                            originalUrl: "original_url",
                            previewUrl: "preview_url",
                            slug: "slug",
                            title: "title",
                            url: "url",
                            width: 1
                        )
                    ],
                    id: "post_xxxxxxxxxxxxxxxxxxxxxx",
                    linkPreviews: [
                        MessageLinkPreview(
                            description: .null,
                            faviconUrl: .null,
                            footer: .null,
                            imageUrl: .null,
                            processing: true,
                            title: .null,
                            url: "url"
                        )
                    ],
                    mentionedUserIds: [
                        "mentioned_user_ids"
                    ],
                    messageType: ChatMessageMessageType.regular,
                    pinned: false,
                    plainContent: Nullable<String>.value("Which detailing service should we demonstrate next?"),
                    poll: Nullable<ChatMessagePoll>.value(ChatMessagePoll(
                        options: [
                            ChatMessagePollOption(
                                id: "1",
                                text: "Ceramic coating",
                                voteCount: 0,
                                voted: false
                            )
                        ]
                    )),
                    reactionCounts: [
                        MessageReactionCount(
                            kind: MessageReactionCountKind.like,
                            reacted: true,
                            totalScore: 1,
                            userCount: 1,
                            value: Nullable<String>.value("❤️")
                        )
                    ],
                    replyCount: 0,
                    replyingToMessageId: Nullable<String>.value("replying_to_message_id"),
                    replyingToUserId: Nullable<String>.value("replying_to_user_id"),
                    updatedAt: "2026-01-01T12:00:00.000Z",
                    viewCount: Nullable<Int>.value(0)
                ))),
                migratingFrom: Nullable<String>.value("migrating_from"),
                owner: UserSummary(
                    badges: [
                        UserBadge(
                            type: UserBadgeType.whopTeam
                        )
                    ],
                    id: "user_xxxxxxxxxxxxxx",
                    name: Nullable<String>.value("Dana Whitfield"),
                    profilePicture: UserProfilePicture(
                        url: "https://ui-avatars.com/api/"
                    ),
                    username: "danawhitfield"
                ),
                ownerEmail: Nullable<String>.value("owner_email"),
                ownerPhone: Nullable<String>.value("owner_phone"),
                revenueBand: Nullable<String>.value("revenue_band"),
                setupSteps: [
                    PartnerReferralRequestLeadSetupStep(
                        action: PartnerReferralRequestLeadSetupStepAction.kyc,
                        status: PartnerReferralRequestLeadSetupStepStatus.incomplete
                    )
                ],
                signedUpAt: "signed_up_at",
                website: Nullable<String>.value("website")
            )),
            maxRedemptions: Nullable<Int>.value(1),
            memberId: Nullable<String>.value("member_id"),
            message: Nullable<String>.value("message"),
            name: Nullable<String>.value("Prerit's Link 1"),
            partner: UserSummary(
                badges: [
                    UserBadge(
                        type: UserBadgeType.whopTeam
                    )
                ],
                id: "user_xxxxxxxxxxxxxx",
                name: Nullable<String>.value("Dana Whitfield"),
                profilePicture: UserProfilePicture(
                    url: "https://ui-avatars.com/api/"
                ),
                username: "danawhitfield"
            ),
            referringAccount: Nullable<AccountSummary>.value(AccountSummary(
                id: "biz_xxxxxxxxxxxxxx",
                title: "Shine Time Auto Detailing"
            )),
            requestType: PartnerReferralRequestRequestType.manual,
            rewards: [
                PartnerReferralReward(
                    botQualificationType: Nullable<PartnerReferralRewardBotQualificationType>.value(PartnerReferralRewardBotQualificationType.sales),
                    id: "id",
                    qualificationAmount: Money(
                        amount: "-1234.56",
                        currency: "usd",
                        decimals: 2,
                        displayDecimals: 2
                    ),
                    recipient: Nullable<PartnerReferralRewardRecipient>.value(PartnerReferralRewardRecipient.business),
                    recipientId: Nullable<String>.value("recipient_id"),
                    rewardAmount: Money(
                        amount: "-1234.56",
                        currency: "usd",
                        decimals: 2,
                        displayDecimals: 2
                    )
                )
            ],
            status: Nullable<PartnerReferralRequestStatus>.value(PartnerReferralRequestStatus.notStarted),
            statusReason: Nullable<PartnerReferralRequestStatusReason>.value(PartnerReferralRequestStatusReason.expired),
            updatedAt: "2026-01-01T12:00:00.000Z",
            user: Nullable<UserSummary>.value(UserSummary(
                badges: [
                    UserBadge(
                        type: UserBadgeType.whopTeam
                    )
                ],
                id: "user_xxxxxxxxxxxxxx",
                name: Nullable<String>.value("Dana Whitfield"),
                profilePicture: UserProfilePicture(
                    url: "https://ui-avatars.com/api/"
                ),
                username: "danawhitfield"
            ))
        )
        let response = try await client.partnerReferralRequests.create(
            request: CreatePartnerReferralRequestsRequestBody.createPartnerReferralRequestsRequestBodyAccountId(
                CreatePartnerReferralRequestsRequestBodyAccountId(
                    accountId: "biz_xxxxxxxxxxxxxx"
                )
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
                    "banner_image_url": "banner_image_url",
                    "id": "id",
                    "logo_url": "logo_url",
                    "route": "route",
                    "title": "title"
                  },
                  "authorized_user_id": "authorized_user_id",
                  "code": "code",
                  "created_at": "created_at",
                  "expires_at": "expires_at",
                  "id": "id",
                  "lead": {
                    "business_type": "business_type",
                    "country": "country",
                    "industry_type": {
                      "business_type": {
                        "id": "id",
                        "name": "name"
                      },
                      "id": "id",
                      "name": "name"
                    },
                    "last_message": {
                      "attachments": [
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
                          "multipart_upload_urls": [],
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
                          "multipart_upload_urls": [],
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
                      "author": {
                        "badges": [
                          {
                            "type": "whop_team"
                          },
                          {
                            "type": "whop_team"
                          }
                        ],
                        "id": "id",
                        "name": "name",
                        "profile_picture": {
                          "url": "url"
                        },
                        "username": "username"
                      },
                      "author_is_team_member": true,
                      "author_user_id": "author_user_id",
                      "automation": {
                        "id": "id",
                        "name": "name"
                      },
                      "channel_id": "channel_id",
                      "content": "content",
                      "created_at": "created_at",
                      "custom_author": {
                        "display_name": "display_name",
                        "profile_picture": {
                          "blurhash": null,
                          "content_type": null,
                          "created_at": "created_at",
                          "duration_seconds": null,
                          "filename": null,
                          "height": null,
                          "id": "id",
                          "object": "object",
                          "optimized_url": null,
                          "removed_by_moderation": true,
                          "size": null,
                          "upload_status": "pending",
                          "url": null,
                          "visibility": "public",
                          "waveform_url": null,
                          "width": null
                        }
                      },
                      "deleted_at": "deleted_at",
                      "edited": true,
                      "embeds": [
                        {
                          "color": 1,
                          "description": "description",
                          "fields": [
                            {
                              "inline": true,
                              "name": "name",
                              "value": "value"
                            },
                            {
                              "inline": true,
                              "name": "name",
                              "value": "value"
                            }
                          ],
                          "footer": {
                            "icon": null,
                            "text": "text"
                          },
                          "image": {
                            "blurhash": null,
                            "height": null,
                            "url": "url",
                            "width": null
                          },
                          "thumbnail": {
                            "blurhash": null,
                            "height": null,
                            "url": "url",
                            "width": null
                          },
                          "timestamp_at": "timestamp_at",
                          "title": "title",
                          "url": "url"
                        },
                        {
                          "color": 1,
                          "description": "description",
                          "fields": [
                            {
                              "inline": true,
                              "name": "name",
                              "value": "value"
                            },
                            {
                              "inline": true,
                              "name": "name",
                              "value": "value"
                            }
                          ],
                          "footer": {
                            "icon": null,
                            "text": "text"
                          },
                          "image": {
                            "blurhash": null,
                            "height": null,
                            "url": "url",
                            "width": null
                          },
                          "thumbnail": {
                            "blurhash": null,
                            "height": null,
                            "url": "url",
                            "width": null
                          },
                          "timestamp_at": "timestamp_at",
                          "title": "title",
                          "url": "url"
                        }
                      ],
                      "external_message": {
                        "object": "email_message",
                        "clicked_at": "clicked_at",
                        "from_address": "from_address",
                        "id": "id",
                        "opened_at": "opened_at",
                        "status": "received",
                        "subject": "subject",
                        "to_address": "to_address"
                      },
                      "gifs": [
                        {
                          "height": 1,
                          "original_url": "original_url",
                          "preview_url": "preview_url",
                          "slug": "slug",
                          "title": "title",
                          "url": "url",
                          "width": 1
                        },
                        {
                          "height": 1,
                          "original_url": "original_url",
                          "preview_url": "preview_url",
                          "slug": "slug",
                          "title": "title",
                          "url": "url",
                          "width": 1
                        }
                      ],
                      "id": "id",
                      "link_previews": [
                        {
                          "description": "description",
                          "favicon_url": "favicon_url",
                          "footer": {
                            "description": null,
                            "icon_url": "icon_url",
                            "title": "title"
                          },
                          "image_url": "image_url",
                          "processing": true,
                          "title": "title",
                          "url": "url"
                        },
                        {
                          "description": "description",
                          "favicon_url": "favicon_url",
                          "footer": {
                            "description": null,
                            "icon_url": "icon_url",
                            "title": "title"
                          },
                          "image_url": "image_url",
                          "processing": true,
                          "title": "title",
                          "url": "url"
                        }
                      ],
                      "mentioned_user_ids": [
                        "mentioned_user_ids",
                        "mentioned_user_ids"
                      ],
                      "message_type": "regular",
                      "pinned": true,
                      "plain_content": "plain_content",
                      "poll": {
                        "options": [
                          {
                            "id": "id",
                            "text": "text",
                            "vote_count": 1,
                            "voted": true
                          },
                          {
                            "id": "id",
                            "text": "text",
                            "vote_count": 1,
                            "voted": true
                          }
                        ]
                      },
                      "reaction_counts": [
                        {
                          "kind": "like",
                          "reacted": true,
                          "total_score": 1,
                          "user_count": 1,
                          "value": "value"
                        },
                        {
                          "kind": "like",
                          "reacted": true,
                          "total_score": 1,
                          "user_count": 1,
                          "value": "value"
                        }
                      ],
                      "reply_count": 1,
                      "replying_to_message": {
                        "attachments": [],
                        "author": null,
                        "author_is_team_member": true,
                        "author_user_id": "author_user_id",
                        "automation": null,
                        "channel_id": "channel_id",
                        "content": "content",
                        "created_at": "created_at",
                        "custom_author": null,
                        "deleted_at": "deleted_at",
                        "edited": true,
                        "embeds": [],
                        "external_message": null,
                        "gifs": [],
                        "id": "id",
                        "link_previews": [],
                        "mentioned_user_ids": [
                          "mentioned_user_ids",
                          "mentioned_user_ids"
                        ],
                        "message_type": "regular",
                        "pinned": true,
                        "plain_content": "plain_content",
                        "poll": null,
                        "reaction_counts": [],
                        "reply_count": 1,
                        "replying_to_message": null,
                        "replying_to_message_id": "replying_to_message_id",
                        "replying_to_user_id": "replying_to_user_id",
                        "updated_at": "updated_at",
                        "view_count": 1
                      },
                      "replying_to_message_id": "replying_to_message_id",
                      "replying_to_user_id": "replying_to_user_id",
                      "updated_at": "updated_at",
                      "view_count": 1
                    },
                    "migrating_from": "migrating_from",
                    "owner": {
                      "badges": [
                        {
                          "type": "whop_team"
                        },
                        {
                          "type": "whop_team"
                        }
                      ],
                      "id": "id",
                      "name": "name",
                      "profile_picture": {
                        "url": "url"
                      },
                      "username": "username"
                    },
                    "owner_email": "owner_email",
                    "owner_phone": "owner_phone",
                    "revenue_band": "revenue_band",
                    "setup_steps": [
                      {
                        "action": "kyc",
                        "status": "incomplete"
                      },
                      {
                        "action": "kyc",
                        "status": "incomplete"
                      }
                    ],
                    "signed_up_at": "signed_up_at",
                    "website": "website"
                  },
                  "max_redemptions": 1,
                  "member_id": "member_id",
                  "message": "message",
                  "name": "name",
                  "partner": {
                    "badges": [
                      {
                        "type": "whop_team"
                      },
                      {
                        "type": "whop_team"
                      }
                    ],
                    "id": "id",
                    "name": "name",
                    "profile_picture": {
                      "url": "url"
                    },
                    "username": "username"
                  },
                  "referring_account": {
                    "id": "id",
                    "title": "title"
                  },
                  "request_type": "manual",
                  "rewards": [
                    {
                      "bot_qualification_type": "sales",
                      "id": "id",
                      "qualification_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "recipient": "business",
                      "recipient_id": "recipient_id",
                      "reward_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      }
                    },
                    {
                      "bot_qualification_type": "sales",
                      "id": "id",
                      "qualification_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "recipient": "business",
                      "recipient_id": "recipient_id",
                      "reward_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      }
                    }
                  ],
                  "status": "not_started",
                  "status_reason": "expired",
                  "updated_at": "updated_at",
                  "user": {
                    "badges": [
                      {
                        "type": "whop_team"
                      },
                      {
                        "type": "whop_team"
                      }
                    ],
                    "id": "id",
                    "name": "name",
                    "profile_picture": {
                      "url": "url"
                    },
                    "username": "username"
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
        let expectedResponse = PartnerReferralRequest(
            account: Nullable<StorefrontAccount>.value(StorefrontAccount(
                bannerImageUrl: Nullable<String>.value("banner_image_url"),
                id: "id",
                logoUrl: Nullable<String>.value("logo_url"),
                route: "route",
                title: "title"
            )),
            authorizedUserId: Nullable<String>.value("authorized_user_id"),
            code: Nullable<String>.value("code"),
            createdAt: "created_at",
            expiresAt: Nullable<String>.value("expires_at"),
            id: "id",
            lead: Nullable<PartnerReferralRequestLead>.value(PartnerReferralRequestLead(
                businessType: Nullable<String>.value("business_type"),
                country: Nullable<String>.value("country"),
                industryType: Nullable<IndustryTypeReference>.value(IndustryTypeReference(
                    businessType: BusinessTypeReference(
                        id: "id",
                        name: "name"
                    ),
                    id: "id",
                    name: "name"
                )),
                lastMessage: Optional(Nullable<ChatMessage>.value(ChatMessage(
                    attachments: [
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
                            multipartUploadUrls: Optional(Nullable<[FileMultipartUrl]>.value([])),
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
                            multipartUploadUrls: Optional(Nullable<[FileMultipartUrl]>.value([])),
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
                    author: Nullable<UserSummary>.value(UserSummary(
                        badges: [
                            UserBadge(
                                type: UserBadgeType.whopTeam
                            ),
                            UserBadge(
                                type: UserBadgeType.whopTeam
                            )
                        ],
                        id: "id",
                        name: Nullable<String>.value("name"),
                        profilePicture: UserProfilePicture(
                            url: "url"
                        ),
                        username: "username"
                    )),
                    authorIsTeamMember: true,
                    authorUserId: Nullable<String>.value("author_user_id"),
                    automation: Nullable<MessageAutomation>.value(MessageAutomation(
                        id: "id",
                        name: "name"
                    )),
                    channelId: "channel_id",
                    content: Nullable<String>.value("content"),
                    createdAt: "created_at",
                    customAuthor: Nullable<MessageCustomAuthor>.value(MessageCustomAuthor(
                        displayName: Nullable<String>.value("display_name"),
                        profilePicture: Nullable<File>.value(File(
                            blurhash: .null,
                            contentType: .null,
                            createdAt: "created_at",
                            durationSeconds: .null,
                            filename: .null,
                            height: .null,
                            id: "id",
                            object: "object",
                            optimizedUrl: .null,
                            removedByModeration: true,
                            size: .null,
                            uploadStatus: FileUploadStatus.pending,
                            url: .null,
                            visibility: FileVisibility.public,
                            waveformUrl: .null,
                            width: .null
                        ))
                    )),
                    deletedAt: Nullable<String>.value("deleted_at"),
                    edited: true,
                    embeds: [
                        Embed(
                            color: Nullable<Int>.value(1),
                            description: Nullable<String>.value("description"),
                            fields: [
                                EmbedField(
                                    inline: true,
                                    name: "name",
                                    value: "value"
                                ),
                                EmbedField(
                                    inline: true,
                                    name: "name",
                                    value: "value"
                                )
                            ],
                            footer: Nullable<EmbedFooter>.value(EmbedFooter(
                                icon: .null,
                                text: "text"
                            )),
                            image: Nullable<EmbedImage>.value(EmbedImage(
                                blurhash: .null,
                                height: .null,
                                url: "url",
                                width: .null
                            )),
                            thumbnail: Nullable<EmbedImage>.value(EmbedImage(
                                blurhash: .null,
                                height: .null,
                                url: "url",
                                width: .null
                            )),
                            timestampAt: Nullable<String>.value("timestamp_at"),
                            title: Nullable<String>.value("title"),
                            url: Nullable<String>.value("url")
                        ),
                        Embed(
                            color: Nullable<Int>.value(1),
                            description: Nullable<String>.value("description"),
                            fields: [
                                EmbedField(
                                    inline: true,
                                    name: "name",
                                    value: "value"
                                ),
                                EmbedField(
                                    inline: true,
                                    name: "name",
                                    value: "value"
                                )
                            ],
                            footer: Nullable<EmbedFooter>.value(EmbedFooter(
                                icon: .null,
                                text: "text"
                            )),
                            image: Nullable<EmbedImage>.value(EmbedImage(
                                blurhash: .null,
                                height: .null,
                                url: "url",
                                width: .null
                            )),
                            thumbnail: Nullable<EmbedImage>.value(EmbedImage(
                                blurhash: .null,
                                height: .null,
                                url: "url",
                                width: .null
                            )),
                            timestampAt: Nullable<String>.value("timestamp_at"),
                            title: Nullable<String>.value("title"),
                            url: Nullable<String>.value("url")
                        )
                    ],
                    externalMessage: Nullable<ExternalMessage>.value(ExternalMessage.emailMessage(
                        .init(
                            clickedAt: Nullable<String>.value("clicked_at"),
                            fromAddress: Nullable<String>.value("from_address"),
                            id: "id",
                            openedAt: Nullable<String>.value("opened_at"),
                            status: ExternalMessageEmailStatus.received,
                            subject: Nullable<String>.value("subject"),
                            toAddress: Nullable<String>.value("to_address"),
                            additionalProperties: [
                                "object": JSONValue.string("email_message")
                            ]
                        )
                    )),
                    gifs: [
                        Gif(
                            height: 1,
                            originalUrl: "original_url",
                            previewUrl: "preview_url",
                            slug: "slug",
                            title: "title",
                            url: "url",
                            width: 1
                        ),
                        Gif(
                            height: 1,
                            originalUrl: "original_url",
                            previewUrl: "preview_url",
                            slug: "slug",
                            title: "title",
                            url: "url",
                            width: 1
                        )
                    ],
                    id: "id",
                    linkPreviews: [
                        MessageLinkPreview(
                            description: Nullable<String>.value("description"),
                            faviconUrl: Nullable<String>.value("favicon_url"),
                            footer: Nullable<MessageLinkFooter>.value(MessageLinkFooter(
                                description: .null,
                                iconUrl: "icon_url",
                                title: "title"
                            )),
                            imageUrl: Nullable<String>.value("image_url"),
                            processing: true,
                            title: Nullable<String>.value("title"),
                            url: "url"
                        ),
                        MessageLinkPreview(
                            description: Nullable<String>.value("description"),
                            faviconUrl: Nullable<String>.value("favicon_url"),
                            footer: Nullable<MessageLinkFooter>.value(MessageLinkFooter(
                                description: .null,
                                iconUrl: "icon_url",
                                title: "title"
                            )),
                            imageUrl: Nullable<String>.value("image_url"),
                            processing: true,
                            title: Nullable<String>.value("title"),
                            url: "url"
                        )
                    ],
                    mentionedUserIds: [
                        "mentioned_user_ids",
                        "mentioned_user_ids"
                    ],
                    messageType: ChatMessageMessageType.regular,
                    pinned: true,
                    plainContent: Nullable<String>.value("plain_content"),
                    poll: Nullable<ChatMessagePoll>.value(ChatMessagePoll(
                        options: [
                            ChatMessagePollOption(
                                id: "id",
                                text: "text",
                                voteCount: 1,
                                voted: true
                            ),
                            ChatMessagePollOption(
                                id: "id",
                                text: "text",
                                voteCount: 1,
                                voted: true
                            )
                        ]
                    )),
                    reactionCounts: [
                        MessageReactionCount(
                            kind: MessageReactionCountKind.like,
                            reacted: true,
                            totalScore: 1,
                            userCount: 1,
                            value: Nullable<String>.value("value")
                        ),
                        MessageReactionCount(
                            kind: MessageReactionCountKind.like,
                            reacted: true,
                            totalScore: 1,
                            userCount: 1,
                            value: Nullable<String>.value("value")
                        )
                    ],
                    replyCount: 1,
                    replyingToMessage: Optional(Nullable<ChatMessage>.value(ChatMessage(
                        attachments: [],
                        author: .null,
                        authorIsTeamMember: true,
                        authorUserId: Nullable<String>.value("author_user_id"),
                        automation: .null,
                        channelId: "channel_id",
                        content: Nullable<String>.value("content"),
                        createdAt: "created_at",
                        customAuthor: .null,
                        deletedAt: Nullable<String>.value("deleted_at"),
                        edited: true,
                        embeds: [],
                        externalMessage: .null,
                        gifs: [],
                        id: "id",
                        linkPreviews: [],
                        mentionedUserIds: [
                            "mentioned_user_ids",
                            "mentioned_user_ids"
                        ],
                        messageType: ChatMessageMessageType.regular,
                        pinned: true,
                        plainContent: Nullable<String>.value("plain_content"),
                        poll: .null,
                        reactionCounts: [],
                        replyCount: 1,
                        replyingToMessage: Optional(.null),
                        replyingToMessageId: Nullable<String>.value("replying_to_message_id"),
                        replyingToUserId: Nullable<String>.value("replying_to_user_id"),
                        updatedAt: "updated_at",
                        viewCount: Nullable<Int>.value(1)
                    ))),
                    replyingToMessageId: Nullable<String>.value("replying_to_message_id"),
                    replyingToUserId: Nullable<String>.value("replying_to_user_id"),
                    updatedAt: "updated_at",
                    viewCount: Nullable<Int>.value(1)
                ))),
                migratingFrom: Nullable<String>.value("migrating_from"),
                owner: UserSummary(
                    badges: [
                        UserBadge(
                            type: UserBadgeType.whopTeam
                        ),
                        UserBadge(
                            type: UserBadgeType.whopTeam
                        )
                    ],
                    id: "id",
                    name: Nullable<String>.value("name"),
                    profilePicture: UserProfilePicture(
                        url: "url"
                    ),
                    username: "username"
                ),
                ownerEmail: Nullable<String>.value("owner_email"),
                ownerPhone: Nullable<String>.value("owner_phone"),
                revenueBand: Nullable<String>.value("revenue_band"),
                setupSteps: [
                    PartnerReferralRequestLeadSetupStep(
                        action: PartnerReferralRequestLeadSetupStepAction.kyc,
                        status: PartnerReferralRequestLeadSetupStepStatus.incomplete
                    ),
                    PartnerReferralRequestLeadSetupStep(
                        action: PartnerReferralRequestLeadSetupStepAction.kyc,
                        status: PartnerReferralRequestLeadSetupStepStatus.incomplete
                    )
                ],
                signedUpAt: "signed_up_at",
                website: Nullable<String>.value("website")
            )),
            maxRedemptions: Nullable<Int>.value(1),
            memberId: Nullable<String>.value("member_id"),
            message: Nullable<String>.value("message"),
            name: Nullable<String>.value("name"),
            partner: UserSummary(
                badges: [
                    UserBadge(
                        type: UserBadgeType.whopTeam
                    ),
                    UserBadge(
                        type: UserBadgeType.whopTeam
                    )
                ],
                id: "id",
                name: Nullable<String>.value("name"),
                profilePicture: UserProfilePicture(
                    url: "url"
                ),
                username: "username"
            ),
            referringAccount: Nullable<AccountSummary>.value(AccountSummary(
                id: "id",
                title: "title"
            )),
            requestType: PartnerReferralRequestRequestType.manual,
            rewards: [
                PartnerReferralReward(
                    botQualificationType: Nullable<PartnerReferralRewardBotQualificationType>.value(PartnerReferralRewardBotQualificationType.sales),
                    id: "id",
                    qualificationAmount: Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    ),
                    recipient: Nullable<PartnerReferralRewardRecipient>.value(PartnerReferralRewardRecipient.business),
                    recipientId: Nullable<String>.value("recipient_id"),
                    rewardAmount: Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    )
                ),
                PartnerReferralReward(
                    botQualificationType: Nullable<PartnerReferralRewardBotQualificationType>.value(PartnerReferralRewardBotQualificationType.sales),
                    id: "id",
                    qualificationAmount: Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    ),
                    recipient: Nullable<PartnerReferralRewardRecipient>.value(PartnerReferralRewardRecipient.business),
                    recipientId: Nullable<String>.value("recipient_id"),
                    rewardAmount: Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    )
                )
            ],
            status: Nullable<PartnerReferralRequestStatus>.value(PartnerReferralRequestStatus.notStarted),
            statusReason: Nullable<PartnerReferralRequestStatusReason>.value(PartnerReferralRequestStatusReason.expired),
            updatedAt: "updated_at",
            user: Nullable<UserSummary>.value(UserSummary(
                badges: [
                    UserBadge(
                        type: UserBadgeType.whopTeam
                    ),
                    UserBadge(
                        type: UserBadgeType.whopTeam
                    )
                ],
                id: "id",
                name: Nullable<String>.value("name"),
                profilePicture: UserProfilePicture(
                    url: "url"
                ),
                username: "username"
            ))
        )
        let response = try await client.partnerReferralRequests.create(
            request: CreatePartnerReferralRequestsRequestBody.createPartnerReferralRequestsRequestBodyAccountId(
                CreatePartnerReferralRequestsRequestBodyAccountId(
                    accountId: "account_id"
                )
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
                    "banner_image_url": "banner_image_url",
                    "id": "biz_xxxxxxxxxxxxxx",
                    "logo_url": "https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx",
                    "route": "shine-time-auto-detailing",
                    "title": "Shine Time Auto Detailing"
                  },
                  "authorized_user_id": "authorized_user_id",
                  "code": "named-link",
                  "created_at": "2026-01-01T12:00:00.000Z",
                  "expires_at": "expires_at",
                  "id": "prfr_xxxxxxxxxxxxxx",
                  "lead": {
                    "business_type": "business_type",
                    "country": "country",
                    "industry_type": {
                      "business_type": {
                        "id": "education",
                        "name": "Education"
                      },
                      "id": "equity_research",
                      "name": "Equity research"
                    },
                    "last_message": {
                      "attachments": [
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
                      "author": {
                        "badges": [
                          {
                            "type": "whop_team"
                          }
                        ],
                        "id": "user_xxxxxxxxxxxxxx",
                        "name": "Dana Whitfield",
                        "profile_picture": {
                          "url": "https://ui-avatars.com/api/"
                        },
                        "username": "danawhitfield"
                      },
                      "author_is_team_member": false,
                      "author_user_id": "user_xxxxxxxxxxxxxx",
                      "automation": {
                        "id": "id",
                        "name": "name"
                      },
                      "channel_id": "feed_xxxxxxxxxxxxxxxxxxxxxx",
                      "content": "Which detailing service should we demonstrate next?",
                      "created_at": "2026-01-01T12:00:00.000Z",
                      "custom_author": {
                        "display_name": null,
                        "profile_picture": {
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
                      },
                      "deleted_at": "deleted_at",
                      "edited": false,
                      "embeds": [
                        {
                          "color": null,
                          "description": null,
                          "fields": [
                            {
                              "inline": true,
                              "name": "name",
                              "value": "value"
                            }
                          ],
                          "footer": null,
                          "image": null,
                          "thumbnail": null,
                          "timestamp_at": null,
                          "title": null,
                          "url": null
                        }
                      ],
                      "external_message": {
                        "clicked_at": null,
                        "from_address": null,
                        "id": "id",
                        "opened_at": null,
                        "status": "received",
                        "subject": null,
                        "to_address": null,
                        "object": "email_message"
                      },
                      "gifs": [
                        {
                          "height": 1,
                          "original_url": "original_url",
                          "preview_url": "preview_url",
                          "slug": "slug",
                          "title": "title",
                          "url": "url",
                          "width": 1
                        }
                      ],
                      "id": "post_xxxxxxxxxxxxxxxxxxxxxx",
                      "link_previews": [
                        {
                          "description": null,
                          "favicon_url": null,
                          "footer": null,
                          "image_url": null,
                          "processing": true,
                          "title": null,
                          "url": "url"
                        }
                      ],
                      "mentioned_user_ids": [
                        "mentioned_user_ids"
                      ],
                      "message_type": "regular",
                      "pinned": false,
                      "plain_content": "Which detailing service should we demonstrate next?",
                      "poll": {
                        "options": [
                          {
                            "id": "1",
                            "text": "Ceramic coating",
                            "vote_count": 0,
                            "voted": false
                          }
                        ]
                      },
                      "reaction_counts": [
                        {
                          "kind": "like",
                          "reacted": true,
                          "total_score": 1,
                          "user_count": 1,
                          "value": "❤️"
                        }
                      ],
                      "reply_count": 0,
                      "replying_to_message_id": "replying_to_message_id",
                      "replying_to_user_id": "replying_to_user_id",
                      "updated_at": "2026-01-01T12:00:00.000Z",
                      "view_count": 0
                    },
                    "migrating_from": "migrating_from",
                    "owner": {
                      "badges": [
                        {
                          "type": "whop_team"
                        }
                      ],
                      "id": "user_xxxxxxxxxxxxxx",
                      "name": "Dana Whitfield",
                      "profile_picture": {
                        "url": "https://ui-avatars.com/api/"
                      },
                      "username": "danawhitfield"
                    },
                    "owner_email": "owner_email",
                    "owner_phone": "owner_phone",
                    "revenue_band": "revenue_band",
                    "setup_steps": [
                      {
                        "action": "kyc",
                        "status": "incomplete"
                      }
                    ],
                    "signed_up_at": "signed_up_at",
                    "website": "website"
                  },
                  "max_redemptions": 1,
                  "member_id": "member_id",
                  "message": "message",
                  "name": "Prerit's Link 1",
                  "partner": {
                    "badges": [
                      {
                        "type": "whop_team"
                      }
                    ],
                    "id": "user_xxxxxxxxxxxxxx",
                    "name": "Dana Whitfield",
                    "profile_picture": {
                      "url": "https://ui-avatars.com/api/"
                    },
                    "username": "danawhitfield"
                  },
                  "referring_account": {
                    "id": "biz_xxxxxxxxxxxxxx",
                    "title": "Shine Time Auto Detailing"
                  },
                  "request_type": "manual",
                  "rewards": [
                    {
                      "bot_qualification_type": "sales",
                      "id": "id",
                      "qualification_amount": {
                        "amount": "-1234.56",
                        "currency": "usd",
                        "decimals": 2,
                        "display_decimals": 2
                      },
                      "recipient": "business",
                      "recipient_id": "recipient_id",
                      "reward_amount": {
                        "amount": "-1234.56",
                        "currency": "usd",
                        "decimals": 2,
                        "display_decimals": 2
                      }
                    }
                  ],
                  "status": "not_started",
                  "status_reason": "expired",
                  "updated_at": "2026-01-01T12:00:00.000Z",
                  "user": {
                    "badges": [
                      {
                        "type": "whop_team"
                      }
                    ],
                    "id": "user_xxxxxxxxxxxxxx",
                    "name": "Dana Whitfield",
                    "profile_picture": {
                      "url": "https://ui-avatars.com/api/"
                    },
                    "username": "danawhitfield"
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
        let expectedResponse = PartnerReferralRequest(
            account: Nullable<StorefrontAccount>.value(StorefrontAccount(
                bannerImageUrl: Nullable<String>.value("banner_image_url"),
                id: "biz_xxxxxxxxxxxxxx",
                logoUrl: Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"),
                route: "shine-time-auto-detailing",
                title: "Shine Time Auto Detailing"
            )),
            authorizedUserId: Nullable<String>.value("authorized_user_id"),
            code: Nullable<String>.value("named-link"),
            createdAt: "2026-01-01T12:00:00.000Z",
            expiresAt: Nullable<String>.value("expires_at"),
            id: "prfr_xxxxxxxxxxxxxx",
            lead: Nullable<PartnerReferralRequestLead>.value(PartnerReferralRequestLead(
                businessType: Nullable<String>.value("business_type"),
                country: Nullable<String>.value("country"),
                industryType: Nullable<IndustryTypeReference>.value(IndustryTypeReference(
                    businessType: BusinessTypeReference(
                        id: "education",
                        name: "Education"
                    ),
                    id: "equity_research",
                    name: "Equity research"
                )),
                lastMessage: Optional(Nullable<ChatMessage>.value(ChatMessage(
                    attachments: [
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
                    author: Nullable<UserSummary>.value(UserSummary(
                        badges: [
                            UserBadge(
                                type: UserBadgeType.whopTeam
                            )
                        ],
                        id: "user_xxxxxxxxxxxxxx",
                        name: Nullable<String>.value("Dana Whitfield"),
                        profilePicture: UserProfilePicture(
                            url: "https://ui-avatars.com/api/"
                        ),
                        username: "danawhitfield"
                    )),
                    authorIsTeamMember: false,
                    authorUserId: Nullable<String>.value("user_xxxxxxxxxxxxxx"),
                    automation: Nullable<MessageAutomation>.value(MessageAutomation(
                        id: "id",
                        name: "name"
                    )),
                    channelId: "feed_xxxxxxxxxxxxxxxxxxxxxx",
                    content: Nullable<String>.value("Which detailing service should we demonstrate next?"),
                    createdAt: "2026-01-01T12:00:00.000Z",
                    customAuthor: Nullable<MessageCustomAuthor>.value(MessageCustomAuthor(
                        displayName: .null,
                        profilePicture: Nullable<File>.value(File(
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
                        ))
                    )),
                    deletedAt: Nullable<String>.value("deleted_at"),
                    edited: false,
                    embeds: [
                        Embed(
                            color: .null,
                            description: .null,
                            fields: [
                                EmbedField(
                                    inline: true,
                                    name: "name",
                                    value: "value"
                                )
                            ],
                            footer: .null,
                            image: .null,
                            thumbnail: .null,
                            timestampAt: .null,
                            title: .null,
                            url: .null
                        )
                    ],
                    externalMessage: Nullable<ExternalMessage>.value(ExternalMessage.emailMessage(
                        .init(
                            clickedAt: .null,
                            fromAddress: .null,
                            id: "id",
                            openedAt: .null,
                            status: ExternalMessageEmailStatus.received,
                            subject: .null,
                            toAddress: .null,
                            additionalProperties: [
                                "object": JSONValue.string("email_message")
                            ]
                        )
                    )),
                    gifs: [
                        Gif(
                            height: 1,
                            originalUrl: "original_url",
                            previewUrl: "preview_url",
                            slug: "slug",
                            title: "title",
                            url: "url",
                            width: 1
                        )
                    ],
                    id: "post_xxxxxxxxxxxxxxxxxxxxxx",
                    linkPreviews: [
                        MessageLinkPreview(
                            description: .null,
                            faviconUrl: .null,
                            footer: .null,
                            imageUrl: .null,
                            processing: true,
                            title: .null,
                            url: "url"
                        )
                    ],
                    mentionedUserIds: [
                        "mentioned_user_ids"
                    ],
                    messageType: ChatMessageMessageType.regular,
                    pinned: false,
                    plainContent: Nullable<String>.value("Which detailing service should we demonstrate next?"),
                    poll: Nullable<ChatMessagePoll>.value(ChatMessagePoll(
                        options: [
                            ChatMessagePollOption(
                                id: "1",
                                text: "Ceramic coating",
                                voteCount: 0,
                                voted: false
                            )
                        ]
                    )),
                    reactionCounts: [
                        MessageReactionCount(
                            kind: MessageReactionCountKind.like,
                            reacted: true,
                            totalScore: 1,
                            userCount: 1,
                            value: Nullable<String>.value("❤️")
                        )
                    ],
                    replyCount: 0,
                    replyingToMessageId: Nullable<String>.value("replying_to_message_id"),
                    replyingToUserId: Nullable<String>.value("replying_to_user_id"),
                    updatedAt: "2026-01-01T12:00:00.000Z",
                    viewCount: Nullable<Int>.value(0)
                ))),
                migratingFrom: Nullable<String>.value("migrating_from"),
                owner: UserSummary(
                    badges: [
                        UserBadge(
                            type: UserBadgeType.whopTeam
                        )
                    ],
                    id: "user_xxxxxxxxxxxxxx",
                    name: Nullable<String>.value("Dana Whitfield"),
                    profilePicture: UserProfilePicture(
                        url: "https://ui-avatars.com/api/"
                    ),
                    username: "danawhitfield"
                ),
                ownerEmail: Nullable<String>.value("owner_email"),
                ownerPhone: Nullable<String>.value("owner_phone"),
                revenueBand: Nullable<String>.value("revenue_band"),
                setupSteps: [
                    PartnerReferralRequestLeadSetupStep(
                        action: PartnerReferralRequestLeadSetupStepAction.kyc,
                        status: PartnerReferralRequestLeadSetupStepStatus.incomplete
                    )
                ],
                signedUpAt: "signed_up_at",
                website: Nullable<String>.value("website")
            )),
            maxRedemptions: Nullable<Int>.value(1),
            memberId: Nullable<String>.value("member_id"),
            message: Nullable<String>.value("message"),
            name: Nullable<String>.value("Prerit's Link 1"),
            partner: UserSummary(
                badges: [
                    UserBadge(
                        type: UserBadgeType.whopTeam
                    )
                ],
                id: "user_xxxxxxxxxxxxxx",
                name: Nullable<String>.value("Dana Whitfield"),
                profilePicture: UserProfilePicture(
                    url: "https://ui-avatars.com/api/"
                ),
                username: "danawhitfield"
            ),
            referringAccount: Nullable<AccountSummary>.value(AccountSummary(
                id: "biz_xxxxxxxxxxxxxx",
                title: "Shine Time Auto Detailing"
            )),
            requestType: PartnerReferralRequestRequestType.manual,
            rewards: [
                PartnerReferralReward(
                    botQualificationType: Nullable<PartnerReferralRewardBotQualificationType>.value(PartnerReferralRewardBotQualificationType.sales),
                    id: "id",
                    qualificationAmount: Money(
                        amount: "-1234.56",
                        currency: "usd",
                        decimals: 2,
                        displayDecimals: 2
                    ),
                    recipient: Nullable<PartnerReferralRewardRecipient>.value(PartnerReferralRewardRecipient.business),
                    recipientId: Nullable<String>.value("recipient_id"),
                    rewardAmount: Money(
                        amount: "-1234.56",
                        currency: "usd",
                        decimals: 2,
                        displayDecimals: 2
                    )
                )
            ],
            status: Nullable<PartnerReferralRequestStatus>.value(PartnerReferralRequestStatus.notStarted),
            statusReason: Nullable<PartnerReferralRequestStatusReason>.value(PartnerReferralRequestStatusReason.expired),
            updatedAt: "2026-01-01T12:00:00.000Z",
            user: Nullable<UserSummary>.value(UserSummary(
                badges: [
                    UserBadge(
                        type: UserBadgeType.whopTeam
                    )
                ],
                id: "user_xxxxxxxxxxxxxx",
                name: Nullable<String>.value("Dana Whitfield"),
                profilePicture: UserProfilePicture(
                    url: "https://ui-avatars.com/api/"
                ),
                username: "danawhitfield"
            ))
        )
        let response = try await client.partnerReferralRequests.retrieve(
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
                    "banner_image_url": "banner_image_url",
                    "id": "id",
                    "logo_url": "logo_url",
                    "route": "route",
                    "title": "title"
                  },
                  "authorized_user_id": "authorized_user_id",
                  "code": "code",
                  "created_at": "created_at",
                  "expires_at": "expires_at",
                  "id": "id",
                  "lead": {
                    "business_type": "business_type",
                    "country": "country",
                    "industry_type": {
                      "business_type": {
                        "id": "id",
                        "name": "name"
                      },
                      "id": "id",
                      "name": "name"
                    },
                    "last_message": {
                      "attachments": [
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
                          "multipart_upload_urls": [],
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
                          "multipart_upload_urls": [],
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
                      "author": {
                        "badges": [
                          {
                            "type": "whop_team"
                          },
                          {
                            "type": "whop_team"
                          }
                        ],
                        "id": "id",
                        "name": "name",
                        "profile_picture": {
                          "url": "url"
                        },
                        "username": "username"
                      },
                      "author_is_team_member": true,
                      "author_user_id": "author_user_id",
                      "automation": {
                        "id": "id",
                        "name": "name"
                      },
                      "channel_id": "channel_id",
                      "content": "content",
                      "created_at": "created_at",
                      "custom_author": {
                        "display_name": "display_name",
                        "profile_picture": {
                          "blurhash": null,
                          "content_type": null,
                          "created_at": "created_at",
                          "duration_seconds": null,
                          "filename": null,
                          "height": null,
                          "id": "id",
                          "object": "object",
                          "optimized_url": null,
                          "removed_by_moderation": true,
                          "size": null,
                          "upload_status": "pending",
                          "url": null,
                          "visibility": "public",
                          "waveform_url": null,
                          "width": null
                        }
                      },
                      "deleted_at": "deleted_at",
                      "edited": true,
                      "embeds": [
                        {
                          "color": 1,
                          "description": "description",
                          "fields": [
                            {
                              "inline": true,
                              "name": "name",
                              "value": "value"
                            },
                            {
                              "inline": true,
                              "name": "name",
                              "value": "value"
                            }
                          ],
                          "footer": {
                            "icon": null,
                            "text": "text"
                          },
                          "image": {
                            "blurhash": null,
                            "height": null,
                            "url": "url",
                            "width": null
                          },
                          "thumbnail": {
                            "blurhash": null,
                            "height": null,
                            "url": "url",
                            "width": null
                          },
                          "timestamp_at": "timestamp_at",
                          "title": "title",
                          "url": "url"
                        },
                        {
                          "color": 1,
                          "description": "description",
                          "fields": [
                            {
                              "inline": true,
                              "name": "name",
                              "value": "value"
                            },
                            {
                              "inline": true,
                              "name": "name",
                              "value": "value"
                            }
                          ],
                          "footer": {
                            "icon": null,
                            "text": "text"
                          },
                          "image": {
                            "blurhash": null,
                            "height": null,
                            "url": "url",
                            "width": null
                          },
                          "thumbnail": {
                            "blurhash": null,
                            "height": null,
                            "url": "url",
                            "width": null
                          },
                          "timestamp_at": "timestamp_at",
                          "title": "title",
                          "url": "url"
                        }
                      ],
                      "external_message": {
                        "object": "email_message",
                        "clicked_at": "clicked_at",
                        "from_address": "from_address",
                        "id": "id",
                        "opened_at": "opened_at",
                        "status": "received",
                        "subject": "subject",
                        "to_address": "to_address"
                      },
                      "gifs": [
                        {
                          "height": 1,
                          "original_url": "original_url",
                          "preview_url": "preview_url",
                          "slug": "slug",
                          "title": "title",
                          "url": "url",
                          "width": 1
                        },
                        {
                          "height": 1,
                          "original_url": "original_url",
                          "preview_url": "preview_url",
                          "slug": "slug",
                          "title": "title",
                          "url": "url",
                          "width": 1
                        }
                      ],
                      "id": "id",
                      "link_previews": [
                        {
                          "description": "description",
                          "favicon_url": "favicon_url",
                          "footer": {
                            "description": null,
                            "icon_url": "icon_url",
                            "title": "title"
                          },
                          "image_url": "image_url",
                          "processing": true,
                          "title": "title",
                          "url": "url"
                        },
                        {
                          "description": "description",
                          "favicon_url": "favicon_url",
                          "footer": {
                            "description": null,
                            "icon_url": "icon_url",
                            "title": "title"
                          },
                          "image_url": "image_url",
                          "processing": true,
                          "title": "title",
                          "url": "url"
                        }
                      ],
                      "mentioned_user_ids": [
                        "mentioned_user_ids",
                        "mentioned_user_ids"
                      ],
                      "message_type": "regular",
                      "pinned": true,
                      "plain_content": "plain_content",
                      "poll": {
                        "options": [
                          {
                            "id": "id",
                            "text": "text",
                            "vote_count": 1,
                            "voted": true
                          },
                          {
                            "id": "id",
                            "text": "text",
                            "vote_count": 1,
                            "voted": true
                          }
                        ]
                      },
                      "reaction_counts": [
                        {
                          "kind": "like",
                          "reacted": true,
                          "total_score": 1,
                          "user_count": 1,
                          "value": "value"
                        },
                        {
                          "kind": "like",
                          "reacted": true,
                          "total_score": 1,
                          "user_count": 1,
                          "value": "value"
                        }
                      ],
                      "reply_count": 1,
                      "replying_to_message": {
                        "attachments": [],
                        "author": null,
                        "author_is_team_member": true,
                        "author_user_id": "author_user_id",
                        "automation": null,
                        "channel_id": "channel_id",
                        "content": "content",
                        "created_at": "created_at",
                        "custom_author": null,
                        "deleted_at": "deleted_at",
                        "edited": true,
                        "embeds": [],
                        "external_message": null,
                        "gifs": [],
                        "id": "id",
                        "link_previews": [],
                        "mentioned_user_ids": [
                          "mentioned_user_ids",
                          "mentioned_user_ids"
                        ],
                        "message_type": "regular",
                        "pinned": true,
                        "plain_content": "plain_content",
                        "poll": null,
                        "reaction_counts": [],
                        "reply_count": 1,
                        "replying_to_message": null,
                        "replying_to_message_id": "replying_to_message_id",
                        "replying_to_user_id": "replying_to_user_id",
                        "updated_at": "updated_at",
                        "view_count": 1
                      },
                      "replying_to_message_id": "replying_to_message_id",
                      "replying_to_user_id": "replying_to_user_id",
                      "updated_at": "updated_at",
                      "view_count": 1
                    },
                    "migrating_from": "migrating_from",
                    "owner": {
                      "badges": [
                        {
                          "type": "whop_team"
                        },
                        {
                          "type": "whop_team"
                        }
                      ],
                      "id": "id",
                      "name": "name",
                      "profile_picture": {
                        "url": "url"
                      },
                      "username": "username"
                    },
                    "owner_email": "owner_email",
                    "owner_phone": "owner_phone",
                    "revenue_band": "revenue_band",
                    "setup_steps": [
                      {
                        "action": "kyc",
                        "status": "incomplete"
                      },
                      {
                        "action": "kyc",
                        "status": "incomplete"
                      }
                    ],
                    "signed_up_at": "signed_up_at",
                    "website": "website"
                  },
                  "max_redemptions": 1,
                  "member_id": "member_id",
                  "message": "message",
                  "name": "name",
                  "partner": {
                    "badges": [
                      {
                        "type": "whop_team"
                      },
                      {
                        "type": "whop_team"
                      }
                    ],
                    "id": "id",
                    "name": "name",
                    "profile_picture": {
                      "url": "url"
                    },
                    "username": "username"
                  },
                  "referring_account": {
                    "id": "id",
                    "title": "title"
                  },
                  "request_type": "manual",
                  "rewards": [
                    {
                      "bot_qualification_type": "sales",
                      "id": "id",
                      "qualification_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "recipient": "business",
                      "recipient_id": "recipient_id",
                      "reward_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      }
                    },
                    {
                      "bot_qualification_type": "sales",
                      "id": "id",
                      "qualification_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "recipient": "business",
                      "recipient_id": "recipient_id",
                      "reward_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      }
                    }
                  ],
                  "status": "not_started",
                  "status_reason": "expired",
                  "updated_at": "updated_at",
                  "user": {
                    "badges": [
                      {
                        "type": "whop_team"
                      },
                      {
                        "type": "whop_team"
                      }
                    ],
                    "id": "id",
                    "name": "name",
                    "profile_picture": {
                      "url": "url"
                    },
                    "username": "username"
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
        let expectedResponse = PartnerReferralRequest(
            account: Nullable<StorefrontAccount>.value(StorefrontAccount(
                bannerImageUrl: Nullable<String>.value("banner_image_url"),
                id: "id",
                logoUrl: Nullable<String>.value("logo_url"),
                route: "route",
                title: "title"
            )),
            authorizedUserId: Nullable<String>.value("authorized_user_id"),
            code: Nullable<String>.value("code"),
            createdAt: "created_at",
            expiresAt: Nullable<String>.value("expires_at"),
            id: "id",
            lead: Nullable<PartnerReferralRequestLead>.value(PartnerReferralRequestLead(
                businessType: Nullable<String>.value("business_type"),
                country: Nullable<String>.value("country"),
                industryType: Nullable<IndustryTypeReference>.value(IndustryTypeReference(
                    businessType: BusinessTypeReference(
                        id: "id",
                        name: "name"
                    ),
                    id: "id",
                    name: "name"
                )),
                lastMessage: Optional(Nullable<ChatMessage>.value(ChatMessage(
                    attachments: [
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
                            multipartUploadUrls: Optional(Nullable<[FileMultipartUrl]>.value([])),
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
                            multipartUploadUrls: Optional(Nullable<[FileMultipartUrl]>.value([])),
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
                    author: Nullable<UserSummary>.value(UserSummary(
                        badges: [
                            UserBadge(
                                type: UserBadgeType.whopTeam
                            ),
                            UserBadge(
                                type: UserBadgeType.whopTeam
                            )
                        ],
                        id: "id",
                        name: Nullable<String>.value("name"),
                        profilePicture: UserProfilePicture(
                            url: "url"
                        ),
                        username: "username"
                    )),
                    authorIsTeamMember: true,
                    authorUserId: Nullable<String>.value("author_user_id"),
                    automation: Nullable<MessageAutomation>.value(MessageAutomation(
                        id: "id",
                        name: "name"
                    )),
                    channelId: "channel_id",
                    content: Nullable<String>.value("content"),
                    createdAt: "created_at",
                    customAuthor: Nullable<MessageCustomAuthor>.value(MessageCustomAuthor(
                        displayName: Nullable<String>.value("display_name"),
                        profilePicture: Nullable<File>.value(File(
                            blurhash: .null,
                            contentType: .null,
                            createdAt: "created_at",
                            durationSeconds: .null,
                            filename: .null,
                            height: .null,
                            id: "id",
                            object: "object",
                            optimizedUrl: .null,
                            removedByModeration: true,
                            size: .null,
                            uploadStatus: FileUploadStatus.pending,
                            url: .null,
                            visibility: FileVisibility.public,
                            waveformUrl: .null,
                            width: .null
                        ))
                    )),
                    deletedAt: Nullable<String>.value("deleted_at"),
                    edited: true,
                    embeds: [
                        Embed(
                            color: Nullable<Int>.value(1),
                            description: Nullable<String>.value("description"),
                            fields: [
                                EmbedField(
                                    inline: true,
                                    name: "name",
                                    value: "value"
                                ),
                                EmbedField(
                                    inline: true,
                                    name: "name",
                                    value: "value"
                                )
                            ],
                            footer: Nullable<EmbedFooter>.value(EmbedFooter(
                                icon: .null,
                                text: "text"
                            )),
                            image: Nullable<EmbedImage>.value(EmbedImage(
                                blurhash: .null,
                                height: .null,
                                url: "url",
                                width: .null
                            )),
                            thumbnail: Nullable<EmbedImage>.value(EmbedImage(
                                blurhash: .null,
                                height: .null,
                                url: "url",
                                width: .null
                            )),
                            timestampAt: Nullable<String>.value("timestamp_at"),
                            title: Nullable<String>.value("title"),
                            url: Nullable<String>.value("url")
                        ),
                        Embed(
                            color: Nullable<Int>.value(1),
                            description: Nullable<String>.value("description"),
                            fields: [
                                EmbedField(
                                    inline: true,
                                    name: "name",
                                    value: "value"
                                ),
                                EmbedField(
                                    inline: true,
                                    name: "name",
                                    value: "value"
                                )
                            ],
                            footer: Nullable<EmbedFooter>.value(EmbedFooter(
                                icon: .null,
                                text: "text"
                            )),
                            image: Nullable<EmbedImage>.value(EmbedImage(
                                blurhash: .null,
                                height: .null,
                                url: "url",
                                width: .null
                            )),
                            thumbnail: Nullable<EmbedImage>.value(EmbedImage(
                                blurhash: .null,
                                height: .null,
                                url: "url",
                                width: .null
                            )),
                            timestampAt: Nullable<String>.value("timestamp_at"),
                            title: Nullable<String>.value("title"),
                            url: Nullable<String>.value("url")
                        )
                    ],
                    externalMessage: Nullable<ExternalMessage>.value(ExternalMessage.emailMessage(
                        .init(
                            clickedAt: Nullable<String>.value("clicked_at"),
                            fromAddress: Nullable<String>.value("from_address"),
                            id: "id",
                            openedAt: Nullable<String>.value("opened_at"),
                            status: ExternalMessageEmailStatus.received,
                            subject: Nullable<String>.value("subject"),
                            toAddress: Nullable<String>.value("to_address"),
                            additionalProperties: [
                                "object": JSONValue.string("email_message")
                            ]
                        )
                    )),
                    gifs: [
                        Gif(
                            height: 1,
                            originalUrl: "original_url",
                            previewUrl: "preview_url",
                            slug: "slug",
                            title: "title",
                            url: "url",
                            width: 1
                        ),
                        Gif(
                            height: 1,
                            originalUrl: "original_url",
                            previewUrl: "preview_url",
                            slug: "slug",
                            title: "title",
                            url: "url",
                            width: 1
                        )
                    ],
                    id: "id",
                    linkPreviews: [
                        MessageLinkPreview(
                            description: Nullable<String>.value("description"),
                            faviconUrl: Nullable<String>.value("favicon_url"),
                            footer: Nullable<MessageLinkFooter>.value(MessageLinkFooter(
                                description: .null,
                                iconUrl: "icon_url",
                                title: "title"
                            )),
                            imageUrl: Nullable<String>.value("image_url"),
                            processing: true,
                            title: Nullable<String>.value("title"),
                            url: "url"
                        ),
                        MessageLinkPreview(
                            description: Nullable<String>.value("description"),
                            faviconUrl: Nullable<String>.value("favicon_url"),
                            footer: Nullable<MessageLinkFooter>.value(MessageLinkFooter(
                                description: .null,
                                iconUrl: "icon_url",
                                title: "title"
                            )),
                            imageUrl: Nullable<String>.value("image_url"),
                            processing: true,
                            title: Nullable<String>.value("title"),
                            url: "url"
                        )
                    ],
                    mentionedUserIds: [
                        "mentioned_user_ids",
                        "mentioned_user_ids"
                    ],
                    messageType: ChatMessageMessageType.regular,
                    pinned: true,
                    plainContent: Nullable<String>.value("plain_content"),
                    poll: Nullable<ChatMessagePoll>.value(ChatMessagePoll(
                        options: [
                            ChatMessagePollOption(
                                id: "id",
                                text: "text",
                                voteCount: 1,
                                voted: true
                            ),
                            ChatMessagePollOption(
                                id: "id",
                                text: "text",
                                voteCount: 1,
                                voted: true
                            )
                        ]
                    )),
                    reactionCounts: [
                        MessageReactionCount(
                            kind: MessageReactionCountKind.like,
                            reacted: true,
                            totalScore: 1,
                            userCount: 1,
                            value: Nullable<String>.value("value")
                        ),
                        MessageReactionCount(
                            kind: MessageReactionCountKind.like,
                            reacted: true,
                            totalScore: 1,
                            userCount: 1,
                            value: Nullable<String>.value("value")
                        )
                    ],
                    replyCount: 1,
                    replyingToMessage: Optional(Nullable<ChatMessage>.value(ChatMessage(
                        attachments: [],
                        author: .null,
                        authorIsTeamMember: true,
                        authorUserId: Nullable<String>.value("author_user_id"),
                        automation: .null,
                        channelId: "channel_id",
                        content: Nullable<String>.value("content"),
                        createdAt: "created_at",
                        customAuthor: .null,
                        deletedAt: Nullable<String>.value("deleted_at"),
                        edited: true,
                        embeds: [],
                        externalMessage: .null,
                        gifs: [],
                        id: "id",
                        linkPreviews: [],
                        mentionedUserIds: [
                            "mentioned_user_ids",
                            "mentioned_user_ids"
                        ],
                        messageType: ChatMessageMessageType.regular,
                        pinned: true,
                        plainContent: Nullable<String>.value("plain_content"),
                        poll: .null,
                        reactionCounts: [],
                        replyCount: 1,
                        replyingToMessage: Optional(.null),
                        replyingToMessageId: Nullable<String>.value("replying_to_message_id"),
                        replyingToUserId: Nullable<String>.value("replying_to_user_id"),
                        updatedAt: "updated_at",
                        viewCount: Nullable<Int>.value(1)
                    ))),
                    replyingToMessageId: Nullable<String>.value("replying_to_message_id"),
                    replyingToUserId: Nullable<String>.value("replying_to_user_id"),
                    updatedAt: "updated_at",
                    viewCount: Nullable<Int>.value(1)
                ))),
                migratingFrom: Nullable<String>.value("migrating_from"),
                owner: UserSummary(
                    badges: [
                        UserBadge(
                            type: UserBadgeType.whopTeam
                        ),
                        UserBadge(
                            type: UserBadgeType.whopTeam
                        )
                    ],
                    id: "id",
                    name: Nullable<String>.value("name"),
                    profilePicture: UserProfilePicture(
                        url: "url"
                    ),
                    username: "username"
                ),
                ownerEmail: Nullable<String>.value("owner_email"),
                ownerPhone: Nullable<String>.value("owner_phone"),
                revenueBand: Nullable<String>.value("revenue_band"),
                setupSteps: [
                    PartnerReferralRequestLeadSetupStep(
                        action: PartnerReferralRequestLeadSetupStepAction.kyc,
                        status: PartnerReferralRequestLeadSetupStepStatus.incomplete
                    ),
                    PartnerReferralRequestLeadSetupStep(
                        action: PartnerReferralRequestLeadSetupStepAction.kyc,
                        status: PartnerReferralRequestLeadSetupStepStatus.incomplete
                    )
                ],
                signedUpAt: "signed_up_at",
                website: Nullable<String>.value("website")
            )),
            maxRedemptions: Nullable<Int>.value(1),
            memberId: Nullable<String>.value("member_id"),
            message: Nullable<String>.value("message"),
            name: Nullable<String>.value("name"),
            partner: UserSummary(
                badges: [
                    UserBadge(
                        type: UserBadgeType.whopTeam
                    ),
                    UserBadge(
                        type: UserBadgeType.whopTeam
                    )
                ],
                id: "id",
                name: Nullable<String>.value("name"),
                profilePicture: UserProfilePicture(
                    url: "url"
                ),
                username: "username"
            ),
            referringAccount: Nullable<AccountSummary>.value(AccountSummary(
                id: "id",
                title: "title"
            )),
            requestType: PartnerReferralRequestRequestType.manual,
            rewards: [
                PartnerReferralReward(
                    botQualificationType: Nullable<PartnerReferralRewardBotQualificationType>.value(PartnerReferralRewardBotQualificationType.sales),
                    id: "id",
                    qualificationAmount: Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    ),
                    recipient: Nullable<PartnerReferralRewardRecipient>.value(PartnerReferralRewardRecipient.business),
                    recipientId: Nullable<String>.value("recipient_id"),
                    rewardAmount: Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    )
                ),
                PartnerReferralReward(
                    botQualificationType: Nullable<PartnerReferralRewardBotQualificationType>.value(PartnerReferralRewardBotQualificationType.sales),
                    id: "id",
                    qualificationAmount: Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    ),
                    recipient: Nullable<PartnerReferralRewardRecipient>.value(PartnerReferralRewardRecipient.business),
                    recipientId: Nullable<String>.value("recipient_id"),
                    rewardAmount: Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    )
                )
            ],
            status: Nullable<PartnerReferralRequestStatus>.value(PartnerReferralRequestStatus.notStarted),
            statusReason: Nullable<PartnerReferralRequestStatusReason>.value(PartnerReferralRequestStatusReason.expired),
            updatedAt: "updated_at",
            user: Nullable<UserSummary>.value(UserSummary(
                badges: [
                    UserBadge(
                        type: UserBadgeType.whopTeam
                    ),
                    UserBadge(
                        type: UserBadgeType.whopTeam
                    )
                ],
                id: "id",
                name: Nullable<String>.value("name"),
                profilePicture: UserProfilePicture(
                    url: "url"
                ),
                username: "username"
            ))
        )
        let response = try await client.partnerReferralRequests.retrieve(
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
                    "banner_image_url": "banner_image_url",
                    "id": "biz_xxxxxxxxxxxxxx",
                    "logo_url": "https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx",
                    "route": "shine-time-auto-detailing",
                    "title": "Shine Time Auto Detailing"
                  },
                  "authorized_user_id": "authorized_user_id",
                  "code": "named-link",
                  "created_at": "2026-01-01T12:00:00.000Z",
                  "expires_at": "expires_at",
                  "id": "prfr_xxxxxxxxxxxxxx",
                  "lead": {
                    "business_type": "business_type",
                    "country": "country",
                    "industry_type": {
                      "business_type": {
                        "id": "education",
                        "name": "Education"
                      },
                      "id": "equity_research",
                      "name": "Equity research"
                    },
                    "last_message": {
                      "attachments": [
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
                      "author": {
                        "badges": [
                          {
                            "type": "whop_team"
                          }
                        ],
                        "id": "user_xxxxxxxxxxxxxx",
                        "name": "Dana Whitfield",
                        "profile_picture": {
                          "url": "https://ui-avatars.com/api/"
                        },
                        "username": "danawhitfield"
                      },
                      "author_is_team_member": false,
                      "author_user_id": "user_xxxxxxxxxxxxxx",
                      "automation": {
                        "id": "id",
                        "name": "name"
                      },
                      "channel_id": "feed_xxxxxxxxxxxxxxxxxxxxxx",
                      "content": "Which detailing service should we demonstrate next?",
                      "created_at": "2026-01-01T12:00:00.000Z",
                      "custom_author": {
                        "display_name": null,
                        "profile_picture": {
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
                      },
                      "deleted_at": "deleted_at",
                      "edited": false,
                      "embeds": [
                        {
                          "color": null,
                          "description": null,
                          "fields": [
                            {
                              "inline": true,
                              "name": "name",
                              "value": "value"
                            }
                          ],
                          "footer": null,
                          "image": null,
                          "thumbnail": null,
                          "timestamp_at": null,
                          "title": null,
                          "url": null
                        }
                      ],
                      "external_message": {
                        "clicked_at": null,
                        "from_address": null,
                        "id": "id",
                        "opened_at": null,
                        "status": "received",
                        "subject": null,
                        "to_address": null,
                        "object": "email_message"
                      },
                      "gifs": [
                        {
                          "height": 1,
                          "original_url": "original_url",
                          "preview_url": "preview_url",
                          "slug": "slug",
                          "title": "title",
                          "url": "url",
                          "width": 1
                        }
                      ],
                      "id": "post_xxxxxxxxxxxxxxxxxxxxxx",
                      "link_previews": [
                        {
                          "description": null,
                          "favicon_url": null,
                          "footer": null,
                          "image_url": null,
                          "processing": true,
                          "title": null,
                          "url": "url"
                        }
                      ],
                      "mentioned_user_ids": [
                        "mentioned_user_ids"
                      ],
                      "message_type": "regular",
                      "pinned": false,
                      "plain_content": "Which detailing service should we demonstrate next?",
                      "poll": {
                        "options": [
                          {
                            "id": "1",
                            "text": "Ceramic coating",
                            "vote_count": 0,
                            "voted": false
                          }
                        ]
                      },
                      "reaction_counts": [
                        {
                          "kind": "like",
                          "reacted": true,
                          "total_score": 1,
                          "user_count": 1,
                          "value": "❤️"
                        }
                      ],
                      "reply_count": 0,
                      "replying_to_message_id": "replying_to_message_id",
                      "replying_to_user_id": "replying_to_user_id",
                      "updated_at": "2026-01-01T12:00:00.000Z",
                      "view_count": 0
                    },
                    "migrating_from": "migrating_from",
                    "owner": {
                      "badges": [
                        {
                          "type": "whop_team"
                        }
                      ],
                      "id": "user_xxxxxxxxxxxxxx",
                      "name": "Dana Whitfield",
                      "profile_picture": {
                        "url": "https://ui-avatars.com/api/"
                      },
                      "username": "danawhitfield"
                    },
                    "owner_email": "owner_email",
                    "owner_phone": "owner_phone",
                    "revenue_band": "revenue_band",
                    "setup_steps": [
                      {
                        "action": "kyc",
                        "status": "incomplete"
                      }
                    ],
                    "signed_up_at": "signed_up_at",
                    "website": "website"
                  },
                  "max_redemptions": 1,
                  "member_id": "member_id",
                  "message": "message",
                  "name": "Prerit's Link 1",
                  "partner": {
                    "badges": [
                      {
                        "type": "whop_team"
                      }
                    ],
                    "id": "user_xxxxxxxxxxxxxx",
                    "name": "Dana Whitfield",
                    "profile_picture": {
                      "url": "https://ui-avatars.com/api/"
                    },
                    "username": "danawhitfield"
                  },
                  "referring_account": {
                    "id": "biz_xxxxxxxxxxxxxx",
                    "title": "Shine Time Auto Detailing"
                  },
                  "request_type": "manual",
                  "rewards": [
                    {
                      "bot_qualification_type": "sales",
                      "id": "id",
                      "qualification_amount": {
                        "amount": "-1234.56",
                        "currency": "usd",
                        "decimals": 2,
                        "display_decimals": 2
                      },
                      "recipient": "business",
                      "recipient_id": "recipient_id",
                      "reward_amount": {
                        "amount": "-1234.56",
                        "currency": "usd",
                        "decimals": 2,
                        "display_decimals": 2
                      }
                    }
                  ],
                  "status": "not_started",
                  "status_reason": "expired",
                  "updated_at": "2026-01-01T12:00:00.000Z",
                  "user": {
                    "badges": [
                      {
                        "type": "whop_team"
                      }
                    ],
                    "id": "user_xxxxxxxxxxxxxx",
                    "name": "Dana Whitfield",
                    "profile_picture": {
                      "url": "https://ui-avatars.com/api/"
                    },
                    "username": "danawhitfield"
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
        let expectedResponse = PartnerReferralRequest(
            account: Nullable<StorefrontAccount>.value(StorefrontAccount(
                bannerImageUrl: Nullable<String>.value("banner_image_url"),
                id: "biz_xxxxxxxxxxxxxx",
                logoUrl: Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"),
                route: "shine-time-auto-detailing",
                title: "Shine Time Auto Detailing"
            )),
            authorizedUserId: Nullable<String>.value("authorized_user_id"),
            code: Nullable<String>.value("named-link"),
            createdAt: "2026-01-01T12:00:00.000Z",
            expiresAt: Nullable<String>.value("expires_at"),
            id: "prfr_xxxxxxxxxxxxxx",
            lead: Nullable<PartnerReferralRequestLead>.value(PartnerReferralRequestLead(
                businessType: Nullable<String>.value("business_type"),
                country: Nullable<String>.value("country"),
                industryType: Nullable<IndustryTypeReference>.value(IndustryTypeReference(
                    businessType: BusinessTypeReference(
                        id: "education",
                        name: "Education"
                    ),
                    id: "equity_research",
                    name: "Equity research"
                )),
                lastMessage: Optional(Nullable<ChatMessage>.value(ChatMessage(
                    attachments: [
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
                    author: Nullable<UserSummary>.value(UserSummary(
                        badges: [
                            UserBadge(
                                type: UserBadgeType.whopTeam
                            )
                        ],
                        id: "user_xxxxxxxxxxxxxx",
                        name: Nullable<String>.value("Dana Whitfield"),
                        profilePicture: UserProfilePicture(
                            url: "https://ui-avatars.com/api/"
                        ),
                        username: "danawhitfield"
                    )),
                    authorIsTeamMember: false,
                    authorUserId: Nullable<String>.value("user_xxxxxxxxxxxxxx"),
                    automation: Nullable<MessageAutomation>.value(MessageAutomation(
                        id: "id",
                        name: "name"
                    )),
                    channelId: "feed_xxxxxxxxxxxxxxxxxxxxxx",
                    content: Nullable<String>.value("Which detailing service should we demonstrate next?"),
                    createdAt: "2026-01-01T12:00:00.000Z",
                    customAuthor: Nullable<MessageCustomAuthor>.value(MessageCustomAuthor(
                        displayName: .null,
                        profilePicture: Nullable<File>.value(File(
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
                        ))
                    )),
                    deletedAt: Nullable<String>.value("deleted_at"),
                    edited: false,
                    embeds: [
                        Embed(
                            color: .null,
                            description: .null,
                            fields: [
                                EmbedField(
                                    inline: true,
                                    name: "name",
                                    value: "value"
                                )
                            ],
                            footer: .null,
                            image: .null,
                            thumbnail: .null,
                            timestampAt: .null,
                            title: .null,
                            url: .null
                        )
                    ],
                    externalMessage: Nullable<ExternalMessage>.value(ExternalMessage.emailMessage(
                        .init(
                            clickedAt: .null,
                            fromAddress: .null,
                            id: "id",
                            openedAt: .null,
                            status: ExternalMessageEmailStatus.received,
                            subject: .null,
                            toAddress: .null,
                            additionalProperties: [
                                "object": JSONValue.string("email_message")
                            ]
                        )
                    )),
                    gifs: [
                        Gif(
                            height: 1,
                            originalUrl: "original_url",
                            previewUrl: "preview_url",
                            slug: "slug",
                            title: "title",
                            url: "url",
                            width: 1
                        )
                    ],
                    id: "post_xxxxxxxxxxxxxxxxxxxxxx",
                    linkPreviews: [
                        MessageLinkPreview(
                            description: .null,
                            faviconUrl: .null,
                            footer: .null,
                            imageUrl: .null,
                            processing: true,
                            title: .null,
                            url: "url"
                        )
                    ],
                    mentionedUserIds: [
                        "mentioned_user_ids"
                    ],
                    messageType: ChatMessageMessageType.regular,
                    pinned: false,
                    plainContent: Nullable<String>.value("Which detailing service should we demonstrate next?"),
                    poll: Nullable<ChatMessagePoll>.value(ChatMessagePoll(
                        options: [
                            ChatMessagePollOption(
                                id: "1",
                                text: "Ceramic coating",
                                voteCount: 0,
                                voted: false
                            )
                        ]
                    )),
                    reactionCounts: [
                        MessageReactionCount(
                            kind: MessageReactionCountKind.like,
                            reacted: true,
                            totalScore: 1,
                            userCount: 1,
                            value: Nullable<String>.value("❤️")
                        )
                    ],
                    replyCount: 0,
                    replyingToMessageId: Nullable<String>.value("replying_to_message_id"),
                    replyingToUserId: Nullable<String>.value("replying_to_user_id"),
                    updatedAt: "2026-01-01T12:00:00.000Z",
                    viewCount: Nullable<Int>.value(0)
                ))),
                migratingFrom: Nullable<String>.value("migrating_from"),
                owner: UserSummary(
                    badges: [
                        UserBadge(
                            type: UserBadgeType.whopTeam
                        )
                    ],
                    id: "user_xxxxxxxxxxxxxx",
                    name: Nullable<String>.value("Dana Whitfield"),
                    profilePicture: UserProfilePicture(
                        url: "https://ui-avatars.com/api/"
                    ),
                    username: "danawhitfield"
                ),
                ownerEmail: Nullable<String>.value("owner_email"),
                ownerPhone: Nullable<String>.value("owner_phone"),
                revenueBand: Nullable<String>.value("revenue_band"),
                setupSteps: [
                    PartnerReferralRequestLeadSetupStep(
                        action: PartnerReferralRequestLeadSetupStepAction.kyc,
                        status: PartnerReferralRequestLeadSetupStepStatus.incomplete
                    )
                ],
                signedUpAt: "signed_up_at",
                website: Nullable<String>.value("website")
            )),
            maxRedemptions: Nullable<Int>.value(1),
            memberId: Nullable<String>.value("member_id"),
            message: Nullable<String>.value("message"),
            name: Nullable<String>.value("Prerit's Link 1"),
            partner: UserSummary(
                badges: [
                    UserBadge(
                        type: UserBadgeType.whopTeam
                    )
                ],
                id: "user_xxxxxxxxxxxxxx",
                name: Nullable<String>.value("Dana Whitfield"),
                profilePicture: UserProfilePicture(
                    url: "https://ui-avatars.com/api/"
                ),
                username: "danawhitfield"
            ),
            referringAccount: Nullable<AccountSummary>.value(AccountSummary(
                id: "biz_xxxxxxxxxxxxxx",
                title: "Shine Time Auto Detailing"
            )),
            requestType: PartnerReferralRequestRequestType.manual,
            rewards: [
                PartnerReferralReward(
                    botQualificationType: Nullable<PartnerReferralRewardBotQualificationType>.value(PartnerReferralRewardBotQualificationType.sales),
                    id: "id",
                    qualificationAmount: Money(
                        amount: "-1234.56",
                        currency: "usd",
                        decimals: 2,
                        displayDecimals: 2
                    ),
                    recipient: Nullable<PartnerReferralRewardRecipient>.value(PartnerReferralRewardRecipient.business),
                    recipientId: Nullable<String>.value("recipient_id"),
                    rewardAmount: Money(
                        amount: "-1234.56",
                        currency: "usd",
                        decimals: 2,
                        displayDecimals: 2
                    )
                )
            ],
            status: Nullable<PartnerReferralRequestStatus>.value(PartnerReferralRequestStatus.notStarted),
            statusReason: Nullable<PartnerReferralRequestStatusReason>.value(PartnerReferralRequestStatusReason.expired),
            updatedAt: "2026-01-01T12:00:00.000Z",
            user: Nullable<UserSummary>.value(UserSummary(
                badges: [
                    UserBadge(
                        type: UserBadgeType.whopTeam
                    )
                ],
                id: "user_xxxxxxxxxxxxxx",
                name: Nullable<String>.value("Dana Whitfield"),
                profilePicture: UserProfilePicture(
                    url: "https://ui-avatars.com/api/"
                ),
                username: "danawhitfield"
            ))
        )
        let response = try await client.partnerReferralRequests.update(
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
                    "banner_image_url": "banner_image_url",
                    "id": "id",
                    "logo_url": "logo_url",
                    "route": "route",
                    "title": "title"
                  },
                  "authorized_user_id": "authorized_user_id",
                  "code": "code",
                  "created_at": "created_at",
                  "expires_at": "expires_at",
                  "id": "id",
                  "lead": {
                    "business_type": "business_type",
                    "country": "country",
                    "industry_type": {
                      "business_type": {
                        "id": "id",
                        "name": "name"
                      },
                      "id": "id",
                      "name": "name"
                    },
                    "last_message": {
                      "attachments": [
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
                          "multipart_upload_urls": [],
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
                          "multipart_upload_urls": [],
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
                      "author": {
                        "badges": [
                          {
                            "type": "whop_team"
                          },
                          {
                            "type": "whop_team"
                          }
                        ],
                        "id": "id",
                        "name": "name",
                        "profile_picture": {
                          "url": "url"
                        },
                        "username": "username"
                      },
                      "author_is_team_member": true,
                      "author_user_id": "author_user_id",
                      "automation": {
                        "id": "id",
                        "name": "name"
                      },
                      "channel_id": "channel_id",
                      "content": "content",
                      "created_at": "created_at",
                      "custom_author": {
                        "display_name": "display_name",
                        "profile_picture": {
                          "blurhash": null,
                          "content_type": null,
                          "created_at": "created_at",
                          "duration_seconds": null,
                          "filename": null,
                          "height": null,
                          "id": "id",
                          "object": "object",
                          "optimized_url": null,
                          "removed_by_moderation": true,
                          "size": null,
                          "upload_status": "pending",
                          "url": null,
                          "visibility": "public",
                          "waveform_url": null,
                          "width": null
                        }
                      },
                      "deleted_at": "deleted_at",
                      "edited": true,
                      "embeds": [
                        {
                          "color": 1,
                          "description": "description",
                          "fields": [
                            {
                              "inline": true,
                              "name": "name",
                              "value": "value"
                            },
                            {
                              "inline": true,
                              "name": "name",
                              "value": "value"
                            }
                          ],
                          "footer": {
                            "icon": null,
                            "text": "text"
                          },
                          "image": {
                            "blurhash": null,
                            "height": null,
                            "url": "url",
                            "width": null
                          },
                          "thumbnail": {
                            "blurhash": null,
                            "height": null,
                            "url": "url",
                            "width": null
                          },
                          "timestamp_at": "timestamp_at",
                          "title": "title",
                          "url": "url"
                        },
                        {
                          "color": 1,
                          "description": "description",
                          "fields": [
                            {
                              "inline": true,
                              "name": "name",
                              "value": "value"
                            },
                            {
                              "inline": true,
                              "name": "name",
                              "value": "value"
                            }
                          ],
                          "footer": {
                            "icon": null,
                            "text": "text"
                          },
                          "image": {
                            "blurhash": null,
                            "height": null,
                            "url": "url",
                            "width": null
                          },
                          "thumbnail": {
                            "blurhash": null,
                            "height": null,
                            "url": "url",
                            "width": null
                          },
                          "timestamp_at": "timestamp_at",
                          "title": "title",
                          "url": "url"
                        }
                      ],
                      "external_message": {
                        "object": "email_message",
                        "clicked_at": "clicked_at",
                        "from_address": "from_address",
                        "id": "id",
                        "opened_at": "opened_at",
                        "status": "received",
                        "subject": "subject",
                        "to_address": "to_address"
                      },
                      "gifs": [
                        {
                          "height": 1,
                          "original_url": "original_url",
                          "preview_url": "preview_url",
                          "slug": "slug",
                          "title": "title",
                          "url": "url",
                          "width": 1
                        },
                        {
                          "height": 1,
                          "original_url": "original_url",
                          "preview_url": "preview_url",
                          "slug": "slug",
                          "title": "title",
                          "url": "url",
                          "width": 1
                        }
                      ],
                      "id": "id",
                      "link_previews": [
                        {
                          "description": "description",
                          "favicon_url": "favicon_url",
                          "footer": {
                            "description": null,
                            "icon_url": "icon_url",
                            "title": "title"
                          },
                          "image_url": "image_url",
                          "processing": true,
                          "title": "title",
                          "url": "url"
                        },
                        {
                          "description": "description",
                          "favicon_url": "favicon_url",
                          "footer": {
                            "description": null,
                            "icon_url": "icon_url",
                            "title": "title"
                          },
                          "image_url": "image_url",
                          "processing": true,
                          "title": "title",
                          "url": "url"
                        }
                      ],
                      "mentioned_user_ids": [
                        "mentioned_user_ids",
                        "mentioned_user_ids"
                      ],
                      "message_type": "regular",
                      "pinned": true,
                      "plain_content": "plain_content",
                      "poll": {
                        "options": [
                          {
                            "id": "id",
                            "text": "text",
                            "vote_count": 1,
                            "voted": true
                          },
                          {
                            "id": "id",
                            "text": "text",
                            "vote_count": 1,
                            "voted": true
                          }
                        ]
                      },
                      "reaction_counts": [
                        {
                          "kind": "like",
                          "reacted": true,
                          "total_score": 1,
                          "user_count": 1,
                          "value": "value"
                        },
                        {
                          "kind": "like",
                          "reacted": true,
                          "total_score": 1,
                          "user_count": 1,
                          "value": "value"
                        }
                      ],
                      "reply_count": 1,
                      "replying_to_message": {
                        "attachments": [],
                        "author": null,
                        "author_is_team_member": true,
                        "author_user_id": "author_user_id",
                        "automation": null,
                        "channel_id": "channel_id",
                        "content": "content",
                        "created_at": "created_at",
                        "custom_author": null,
                        "deleted_at": "deleted_at",
                        "edited": true,
                        "embeds": [],
                        "external_message": null,
                        "gifs": [],
                        "id": "id",
                        "link_previews": [],
                        "mentioned_user_ids": [
                          "mentioned_user_ids",
                          "mentioned_user_ids"
                        ],
                        "message_type": "regular",
                        "pinned": true,
                        "plain_content": "plain_content",
                        "poll": null,
                        "reaction_counts": [],
                        "reply_count": 1,
                        "replying_to_message": null,
                        "replying_to_message_id": "replying_to_message_id",
                        "replying_to_user_id": "replying_to_user_id",
                        "updated_at": "updated_at",
                        "view_count": 1
                      },
                      "replying_to_message_id": "replying_to_message_id",
                      "replying_to_user_id": "replying_to_user_id",
                      "updated_at": "updated_at",
                      "view_count": 1
                    },
                    "migrating_from": "migrating_from",
                    "owner": {
                      "badges": [
                        {
                          "type": "whop_team"
                        },
                        {
                          "type": "whop_team"
                        }
                      ],
                      "id": "id",
                      "name": "name",
                      "profile_picture": {
                        "url": "url"
                      },
                      "username": "username"
                    },
                    "owner_email": "owner_email",
                    "owner_phone": "owner_phone",
                    "revenue_band": "revenue_band",
                    "setup_steps": [
                      {
                        "action": "kyc",
                        "status": "incomplete"
                      },
                      {
                        "action": "kyc",
                        "status": "incomplete"
                      }
                    ],
                    "signed_up_at": "signed_up_at",
                    "website": "website"
                  },
                  "max_redemptions": 1,
                  "member_id": "member_id",
                  "message": "message",
                  "name": "name",
                  "partner": {
                    "badges": [
                      {
                        "type": "whop_team"
                      },
                      {
                        "type": "whop_team"
                      }
                    ],
                    "id": "id",
                    "name": "name",
                    "profile_picture": {
                      "url": "url"
                    },
                    "username": "username"
                  },
                  "referring_account": {
                    "id": "id",
                    "title": "title"
                  },
                  "request_type": "manual",
                  "rewards": [
                    {
                      "bot_qualification_type": "sales",
                      "id": "id",
                      "qualification_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "recipient": "business",
                      "recipient_id": "recipient_id",
                      "reward_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      }
                    },
                    {
                      "bot_qualification_type": "sales",
                      "id": "id",
                      "qualification_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "recipient": "business",
                      "recipient_id": "recipient_id",
                      "reward_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      }
                    }
                  ],
                  "status": "not_started",
                  "status_reason": "expired",
                  "updated_at": "updated_at",
                  "user": {
                    "badges": [
                      {
                        "type": "whop_team"
                      },
                      {
                        "type": "whop_team"
                      }
                    ],
                    "id": "id",
                    "name": "name",
                    "profile_picture": {
                      "url": "url"
                    },
                    "username": "username"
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
        let expectedResponse = PartnerReferralRequest(
            account: Nullable<StorefrontAccount>.value(StorefrontAccount(
                bannerImageUrl: Nullable<String>.value("banner_image_url"),
                id: "id",
                logoUrl: Nullable<String>.value("logo_url"),
                route: "route",
                title: "title"
            )),
            authorizedUserId: Nullable<String>.value("authorized_user_id"),
            code: Nullable<String>.value("code"),
            createdAt: "created_at",
            expiresAt: Nullable<String>.value("expires_at"),
            id: "id",
            lead: Nullable<PartnerReferralRequestLead>.value(PartnerReferralRequestLead(
                businessType: Nullable<String>.value("business_type"),
                country: Nullable<String>.value("country"),
                industryType: Nullable<IndustryTypeReference>.value(IndustryTypeReference(
                    businessType: BusinessTypeReference(
                        id: "id",
                        name: "name"
                    ),
                    id: "id",
                    name: "name"
                )),
                lastMessage: Optional(Nullable<ChatMessage>.value(ChatMessage(
                    attachments: [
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
                            multipartUploadUrls: Optional(Nullable<[FileMultipartUrl]>.value([])),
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
                            multipartUploadUrls: Optional(Nullable<[FileMultipartUrl]>.value([])),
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
                    author: Nullable<UserSummary>.value(UserSummary(
                        badges: [
                            UserBadge(
                                type: UserBadgeType.whopTeam
                            ),
                            UserBadge(
                                type: UserBadgeType.whopTeam
                            )
                        ],
                        id: "id",
                        name: Nullable<String>.value("name"),
                        profilePicture: UserProfilePicture(
                            url: "url"
                        ),
                        username: "username"
                    )),
                    authorIsTeamMember: true,
                    authorUserId: Nullable<String>.value("author_user_id"),
                    automation: Nullable<MessageAutomation>.value(MessageAutomation(
                        id: "id",
                        name: "name"
                    )),
                    channelId: "channel_id",
                    content: Nullable<String>.value("content"),
                    createdAt: "created_at",
                    customAuthor: Nullable<MessageCustomAuthor>.value(MessageCustomAuthor(
                        displayName: Nullable<String>.value("display_name"),
                        profilePicture: Nullable<File>.value(File(
                            blurhash: .null,
                            contentType: .null,
                            createdAt: "created_at",
                            durationSeconds: .null,
                            filename: .null,
                            height: .null,
                            id: "id",
                            object: "object",
                            optimizedUrl: .null,
                            removedByModeration: true,
                            size: .null,
                            uploadStatus: FileUploadStatus.pending,
                            url: .null,
                            visibility: FileVisibility.public,
                            waveformUrl: .null,
                            width: .null
                        ))
                    )),
                    deletedAt: Nullable<String>.value("deleted_at"),
                    edited: true,
                    embeds: [
                        Embed(
                            color: Nullable<Int>.value(1),
                            description: Nullable<String>.value("description"),
                            fields: [
                                EmbedField(
                                    inline: true,
                                    name: "name",
                                    value: "value"
                                ),
                                EmbedField(
                                    inline: true,
                                    name: "name",
                                    value: "value"
                                )
                            ],
                            footer: Nullable<EmbedFooter>.value(EmbedFooter(
                                icon: .null,
                                text: "text"
                            )),
                            image: Nullable<EmbedImage>.value(EmbedImage(
                                blurhash: .null,
                                height: .null,
                                url: "url",
                                width: .null
                            )),
                            thumbnail: Nullable<EmbedImage>.value(EmbedImage(
                                blurhash: .null,
                                height: .null,
                                url: "url",
                                width: .null
                            )),
                            timestampAt: Nullable<String>.value("timestamp_at"),
                            title: Nullable<String>.value("title"),
                            url: Nullable<String>.value("url")
                        ),
                        Embed(
                            color: Nullable<Int>.value(1),
                            description: Nullable<String>.value("description"),
                            fields: [
                                EmbedField(
                                    inline: true,
                                    name: "name",
                                    value: "value"
                                ),
                                EmbedField(
                                    inline: true,
                                    name: "name",
                                    value: "value"
                                )
                            ],
                            footer: Nullable<EmbedFooter>.value(EmbedFooter(
                                icon: .null,
                                text: "text"
                            )),
                            image: Nullable<EmbedImage>.value(EmbedImage(
                                blurhash: .null,
                                height: .null,
                                url: "url",
                                width: .null
                            )),
                            thumbnail: Nullable<EmbedImage>.value(EmbedImage(
                                blurhash: .null,
                                height: .null,
                                url: "url",
                                width: .null
                            )),
                            timestampAt: Nullable<String>.value("timestamp_at"),
                            title: Nullable<String>.value("title"),
                            url: Nullable<String>.value("url")
                        )
                    ],
                    externalMessage: Nullable<ExternalMessage>.value(ExternalMessage.emailMessage(
                        .init(
                            clickedAt: Nullable<String>.value("clicked_at"),
                            fromAddress: Nullable<String>.value("from_address"),
                            id: "id",
                            openedAt: Nullable<String>.value("opened_at"),
                            status: ExternalMessageEmailStatus.received,
                            subject: Nullable<String>.value("subject"),
                            toAddress: Nullable<String>.value("to_address"),
                            additionalProperties: [
                                "object": JSONValue.string("email_message")
                            ]
                        )
                    )),
                    gifs: [
                        Gif(
                            height: 1,
                            originalUrl: "original_url",
                            previewUrl: "preview_url",
                            slug: "slug",
                            title: "title",
                            url: "url",
                            width: 1
                        ),
                        Gif(
                            height: 1,
                            originalUrl: "original_url",
                            previewUrl: "preview_url",
                            slug: "slug",
                            title: "title",
                            url: "url",
                            width: 1
                        )
                    ],
                    id: "id",
                    linkPreviews: [
                        MessageLinkPreview(
                            description: Nullable<String>.value("description"),
                            faviconUrl: Nullable<String>.value("favicon_url"),
                            footer: Nullable<MessageLinkFooter>.value(MessageLinkFooter(
                                description: .null,
                                iconUrl: "icon_url",
                                title: "title"
                            )),
                            imageUrl: Nullable<String>.value("image_url"),
                            processing: true,
                            title: Nullable<String>.value("title"),
                            url: "url"
                        ),
                        MessageLinkPreview(
                            description: Nullable<String>.value("description"),
                            faviconUrl: Nullable<String>.value("favicon_url"),
                            footer: Nullable<MessageLinkFooter>.value(MessageLinkFooter(
                                description: .null,
                                iconUrl: "icon_url",
                                title: "title"
                            )),
                            imageUrl: Nullable<String>.value("image_url"),
                            processing: true,
                            title: Nullable<String>.value("title"),
                            url: "url"
                        )
                    ],
                    mentionedUserIds: [
                        "mentioned_user_ids",
                        "mentioned_user_ids"
                    ],
                    messageType: ChatMessageMessageType.regular,
                    pinned: true,
                    plainContent: Nullable<String>.value("plain_content"),
                    poll: Nullable<ChatMessagePoll>.value(ChatMessagePoll(
                        options: [
                            ChatMessagePollOption(
                                id: "id",
                                text: "text",
                                voteCount: 1,
                                voted: true
                            ),
                            ChatMessagePollOption(
                                id: "id",
                                text: "text",
                                voteCount: 1,
                                voted: true
                            )
                        ]
                    )),
                    reactionCounts: [
                        MessageReactionCount(
                            kind: MessageReactionCountKind.like,
                            reacted: true,
                            totalScore: 1,
                            userCount: 1,
                            value: Nullable<String>.value("value")
                        ),
                        MessageReactionCount(
                            kind: MessageReactionCountKind.like,
                            reacted: true,
                            totalScore: 1,
                            userCount: 1,
                            value: Nullable<String>.value("value")
                        )
                    ],
                    replyCount: 1,
                    replyingToMessage: Optional(Nullable<ChatMessage>.value(ChatMessage(
                        attachments: [],
                        author: .null,
                        authorIsTeamMember: true,
                        authorUserId: Nullable<String>.value("author_user_id"),
                        automation: .null,
                        channelId: "channel_id",
                        content: Nullable<String>.value("content"),
                        createdAt: "created_at",
                        customAuthor: .null,
                        deletedAt: Nullable<String>.value("deleted_at"),
                        edited: true,
                        embeds: [],
                        externalMessage: .null,
                        gifs: [],
                        id: "id",
                        linkPreviews: [],
                        mentionedUserIds: [
                            "mentioned_user_ids",
                            "mentioned_user_ids"
                        ],
                        messageType: ChatMessageMessageType.regular,
                        pinned: true,
                        plainContent: Nullable<String>.value("plain_content"),
                        poll: .null,
                        reactionCounts: [],
                        replyCount: 1,
                        replyingToMessage: Optional(.null),
                        replyingToMessageId: Nullable<String>.value("replying_to_message_id"),
                        replyingToUserId: Nullable<String>.value("replying_to_user_id"),
                        updatedAt: "updated_at",
                        viewCount: Nullable<Int>.value(1)
                    ))),
                    replyingToMessageId: Nullable<String>.value("replying_to_message_id"),
                    replyingToUserId: Nullable<String>.value("replying_to_user_id"),
                    updatedAt: "updated_at",
                    viewCount: Nullable<Int>.value(1)
                ))),
                migratingFrom: Nullable<String>.value("migrating_from"),
                owner: UserSummary(
                    badges: [
                        UserBadge(
                            type: UserBadgeType.whopTeam
                        ),
                        UserBadge(
                            type: UserBadgeType.whopTeam
                        )
                    ],
                    id: "id",
                    name: Nullable<String>.value("name"),
                    profilePicture: UserProfilePicture(
                        url: "url"
                    ),
                    username: "username"
                ),
                ownerEmail: Nullable<String>.value("owner_email"),
                ownerPhone: Nullable<String>.value("owner_phone"),
                revenueBand: Nullable<String>.value("revenue_band"),
                setupSteps: [
                    PartnerReferralRequestLeadSetupStep(
                        action: PartnerReferralRequestLeadSetupStepAction.kyc,
                        status: PartnerReferralRequestLeadSetupStepStatus.incomplete
                    ),
                    PartnerReferralRequestLeadSetupStep(
                        action: PartnerReferralRequestLeadSetupStepAction.kyc,
                        status: PartnerReferralRequestLeadSetupStepStatus.incomplete
                    )
                ],
                signedUpAt: "signed_up_at",
                website: Nullable<String>.value("website")
            )),
            maxRedemptions: Nullable<Int>.value(1),
            memberId: Nullable<String>.value("member_id"),
            message: Nullable<String>.value("message"),
            name: Nullable<String>.value("name"),
            partner: UserSummary(
                badges: [
                    UserBadge(
                        type: UserBadgeType.whopTeam
                    ),
                    UserBadge(
                        type: UserBadgeType.whopTeam
                    )
                ],
                id: "id",
                name: Nullable<String>.value("name"),
                profilePicture: UserProfilePicture(
                    url: "url"
                ),
                username: "username"
            ),
            referringAccount: Nullable<AccountSummary>.value(AccountSummary(
                id: "id",
                title: "title"
            )),
            requestType: PartnerReferralRequestRequestType.manual,
            rewards: [
                PartnerReferralReward(
                    botQualificationType: Nullable<PartnerReferralRewardBotQualificationType>.value(PartnerReferralRewardBotQualificationType.sales),
                    id: "id",
                    qualificationAmount: Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    ),
                    recipient: Nullable<PartnerReferralRewardRecipient>.value(PartnerReferralRewardRecipient.business),
                    recipientId: Nullable<String>.value("recipient_id"),
                    rewardAmount: Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    )
                ),
                PartnerReferralReward(
                    botQualificationType: Nullable<PartnerReferralRewardBotQualificationType>.value(PartnerReferralRewardBotQualificationType.sales),
                    id: "id",
                    qualificationAmount: Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    ),
                    recipient: Nullable<PartnerReferralRewardRecipient>.value(PartnerReferralRewardRecipient.business),
                    recipientId: Nullable<String>.value("recipient_id"),
                    rewardAmount: Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    )
                )
            ],
            status: Nullable<PartnerReferralRequestStatus>.value(PartnerReferralRequestStatus.notStarted),
            statusReason: Nullable<PartnerReferralRequestStatusReason>.value(PartnerReferralRequestStatusReason.expired),
            updatedAt: "updated_at",
            user: Nullable<UserSummary>.value(UserSummary(
                badges: [
                    UserBadge(
                        type: UserBadgeType.whopTeam
                    ),
                    UserBadge(
                        type: UserBadgeType.whopTeam
                    )
                ],
                id: "id",
                name: Nullable<String>.value("name"),
                profilePicture: UserProfilePicture(
                    url: "url"
                ),
                username: "username"
            ))
        )
        let response = try await client.partnerReferralRequests.update(
            id: "id",
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func accept1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "account": {
                    "banner_image_url": "banner_image_url",
                    "id": "biz_xxxxxxxxxxxxxx",
                    "logo_url": "https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx",
                    "route": "shine-time-auto-detailing",
                    "title": "Shine Time Auto Detailing"
                  },
                  "authorized_user_id": "authorized_user_id",
                  "code": "named-link",
                  "created_at": "2026-01-01T12:00:00.000Z",
                  "expires_at": "expires_at",
                  "id": "prfr_xxxxxxxxxxxxxx",
                  "lead": {
                    "business_type": "business_type",
                    "country": "country",
                    "industry_type": {
                      "business_type": {
                        "id": "education",
                        "name": "Education"
                      },
                      "id": "equity_research",
                      "name": "Equity research"
                    },
                    "last_message": {
                      "attachments": [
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
                      "author": {
                        "badges": [
                          {
                            "type": "whop_team"
                          }
                        ],
                        "id": "user_xxxxxxxxxxxxxx",
                        "name": "Dana Whitfield",
                        "profile_picture": {
                          "url": "https://ui-avatars.com/api/"
                        },
                        "username": "danawhitfield"
                      },
                      "author_is_team_member": false,
                      "author_user_id": "user_xxxxxxxxxxxxxx",
                      "automation": {
                        "id": "id",
                        "name": "name"
                      },
                      "channel_id": "feed_xxxxxxxxxxxxxxxxxxxxxx",
                      "content": "Which detailing service should we demonstrate next?",
                      "created_at": "2026-01-01T12:00:00.000Z",
                      "custom_author": {
                        "display_name": null,
                        "profile_picture": {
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
                      },
                      "deleted_at": "deleted_at",
                      "edited": false,
                      "embeds": [
                        {
                          "color": null,
                          "description": null,
                          "fields": [
                            {
                              "inline": true,
                              "name": "name",
                              "value": "value"
                            }
                          ],
                          "footer": null,
                          "image": null,
                          "thumbnail": null,
                          "timestamp_at": null,
                          "title": null,
                          "url": null
                        }
                      ],
                      "external_message": {
                        "clicked_at": null,
                        "from_address": null,
                        "id": "id",
                        "opened_at": null,
                        "status": "received",
                        "subject": null,
                        "to_address": null,
                        "object": "email_message"
                      },
                      "gifs": [
                        {
                          "height": 1,
                          "original_url": "original_url",
                          "preview_url": "preview_url",
                          "slug": "slug",
                          "title": "title",
                          "url": "url",
                          "width": 1
                        }
                      ],
                      "id": "post_xxxxxxxxxxxxxxxxxxxxxx",
                      "link_previews": [
                        {
                          "description": null,
                          "favicon_url": null,
                          "footer": null,
                          "image_url": null,
                          "processing": true,
                          "title": null,
                          "url": "url"
                        }
                      ],
                      "mentioned_user_ids": [
                        "mentioned_user_ids"
                      ],
                      "message_type": "regular",
                      "pinned": false,
                      "plain_content": "Which detailing service should we demonstrate next?",
                      "poll": {
                        "options": [
                          {
                            "id": "1",
                            "text": "Ceramic coating",
                            "vote_count": 0,
                            "voted": false
                          }
                        ]
                      },
                      "reaction_counts": [
                        {
                          "kind": "like",
                          "reacted": true,
                          "total_score": 1,
                          "user_count": 1,
                          "value": "❤️"
                        }
                      ],
                      "reply_count": 0,
                      "replying_to_message_id": "replying_to_message_id",
                      "replying_to_user_id": "replying_to_user_id",
                      "updated_at": "2026-01-01T12:00:00.000Z",
                      "view_count": 0
                    },
                    "migrating_from": "migrating_from",
                    "owner": {
                      "badges": [
                        {
                          "type": "whop_team"
                        }
                      ],
                      "id": "user_xxxxxxxxxxxxxx",
                      "name": "Dana Whitfield",
                      "profile_picture": {
                        "url": "https://ui-avatars.com/api/"
                      },
                      "username": "danawhitfield"
                    },
                    "owner_email": "owner_email",
                    "owner_phone": "owner_phone",
                    "revenue_band": "revenue_band",
                    "setup_steps": [
                      {
                        "action": "kyc",
                        "status": "incomplete"
                      }
                    ],
                    "signed_up_at": "signed_up_at",
                    "website": "website"
                  },
                  "max_redemptions": 1,
                  "member_id": "member_id",
                  "message": "message",
                  "name": "Prerit's Link 1",
                  "partner": {
                    "badges": [
                      {
                        "type": "whop_team"
                      }
                    ],
                    "id": "user_xxxxxxxxxxxxxx",
                    "name": "Dana Whitfield",
                    "profile_picture": {
                      "url": "https://ui-avatars.com/api/"
                    },
                    "username": "danawhitfield"
                  },
                  "referring_account": {
                    "id": "biz_xxxxxxxxxxxxxx",
                    "title": "Shine Time Auto Detailing"
                  },
                  "request_type": "manual",
                  "rewards": [
                    {
                      "bot_qualification_type": "sales",
                      "id": "id",
                      "qualification_amount": {
                        "amount": "-1234.56",
                        "currency": "usd",
                        "decimals": 2,
                        "display_decimals": 2
                      },
                      "recipient": "business",
                      "recipient_id": "recipient_id",
                      "reward_amount": {
                        "amount": "-1234.56",
                        "currency": "usd",
                        "decimals": 2,
                        "display_decimals": 2
                      }
                    }
                  ],
                  "status": "not_started",
                  "status_reason": "expired",
                  "updated_at": "2026-01-01T12:00:00.000Z",
                  "user": {
                    "badges": [
                      {
                        "type": "whop_team"
                      }
                    ],
                    "id": "user_xxxxxxxxxxxxxx",
                    "name": "Dana Whitfield",
                    "profile_picture": {
                      "url": "https://ui-avatars.com/api/"
                    },
                    "username": "danawhitfield"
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
        let expectedResponse = PartnerReferralRequest(
            account: Nullable<StorefrontAccount>.value(StorefrontAccount(
                bannerImageUrl: Nullable<String>.value("banner_image_url"),
                id: "biz_xxxxxxxxxxxxxx",
                logoUrl: Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"),
                route: "shine-time-auto-detailing",
                title: "Shine Time Auto Detailing"
            )),
            authorizedUserId: Nullable<String>.value("authorized_user_id"),
            code: Nullable<String>.value("named-link"),
            createdAt: "2026-01-01T12:00:00.000Z",
            expiresAt: Nullable<String>.value("expires_at"),
            id: "prfr_xxxxxxxxxxxxxx",
            lead: Nullable<PartnerReferralRequestLead>.value(PartnerReferralRequestLead(
                businessType: Nullable<String>.value("business_type"),
                country: Nullable<String>.value("country"),
                industryType: Nullable<IndustryTypeReference>.value(IndustryTypeReference(
                    businessType: BusinessTypeReference(
                        id: "education",
                        name: "Education"
                    ),
                    id: "equity_research",
                    name: "Equity research"
                )),
                lastMessage: Optional(Nullable<ChatMessage>.value(ChatMessage(
                    attachments: [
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
                    author: Nullable<UserSummary>.value(UserSummary(
                        badges: [
                            UserBadge(
                                type: UserBadgeType.whopTeam
                            )
                        ],
                        id: "user_xxxxxxxxxxxxxx",
                        name: Nullable<String>.value("Dana Whitfield"),
                        profilePicture: UserProfilePicture(
                            url: "https://ui-avatars.com/api/"
                        ),
                        username: "danawhitfield"
                    )),
                    authorIsTeamMember: false,
                    authorUserId: Nullable<String>.value("user_xxxxxxxxxxxxxx"),
                    automation: Nullable<MessageAutomation>.value(MessageAutomation(
                        id: "id",
                        name: "name"
                    )),
                    channelId: "feed_xxxxxxxxxxxxxxxxxxxxxx",
                    content: Nullable<String>.value("Which detailing service should we demonstrate next?"),
                    createdAt: "2026-01-01T12:00:00.000Z",
                    customAuthor: Nullable<MessageCustomAuthor>.value(MessageCustomAuthor(
                        displayName: .null,
                        profilePicture: Nullable<File>.value(File(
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
                        ))
                    )),
                    deletedAt: Nullable<String>.value("deleted_at"),
                    edited: false,
                    embeds: [
                        Embed(
                            color: .null,
                            description: .null,
                            fields: [
                                EmbedField(
                                    inline: true,
                                    name: "name",
                                    value: "value"
                                )
                            ],
                            footer: .null,
                            image: .null,
                            thumbnail: .null,
                            timestampAt: .null,
                            title: .null,
                            url: .null
                        )
                    ],
                    externalMessage: Nullable<ExternalMessage>.value(ExternalMessage.emailMessage(
                        .init(
                            clickedAt: .null,
                            fromAddress: .null,
                            id: "id",
                            openedAt: .null,
                            status: ExternalMessageEmailStatus.received,
                            subject: .null,
                            toAddress: .null,
                            additionalProperties: [
                                "object": JSONValue.string("email_message")
                            ]
                        )
                    )),
                    gifs: [
                        Gif(
                            height: 1,
                            originalUrl: "original_url",
                            previewUrl: "preview_url",
                            slug: "slug",
                            title: "title",
                            url: "url",
                            width: 1
                        )
                    ],
                    id: "post_xxxxxxxxxxxxxxxxxxxxxx",
                    linkPreviews: [
                        MessageLinkPreview(
                            description: .null,
                            faviconUrl: .null,
                            footer: .null,
                            imageUrl: .null,
                            processing: true,
                            title: .null,
                            url: "url"
                        )
                    ],
                    mentionedUserIds: [
                        "mentioned_user_ids"
                    ],
                    messageType: ChatMessageMessageType.regular,
                    pinned: false,
                    plainContent: Nullable<String>.value("Which detailing service should we demonstrate next?"),
                    poll: Nullable<ChatMessagePoll>.value(ChatMessagePoll(
                        options: [
                            ChatMessagePollOption(
                                id: "1",
                                text: "Ceramic coating",
                                voteCount: 0,
                                voted: false
                            )
                        ]
                    )),
                    reactionCounts: [
                        MessageReactionCount(
                            kind: MessageReactionCountKind.like,
                            reacted: true,
                            totalScore: 1,
                            userCount: 1,
                            value: Nullable<String>.value("❤️")
                        )
                    ],
                    replyCount: 0,
                    replyingToMessageId: Nullable<String>.value("replying_to_message_id"),
                    replyingToUserId: Nullable<String>.value("replying_to_user_id"),
                    updatedAt: "2026-01-01T12:00:00.000Z",
                    viewCount: Nullable<Int>.value(0)
                ))),
                migratingFrom: Nullable<String>.value("migrating_from"),
                owner: UserSummary(
                    badges: [
                        UserBadge(
                            type: UserBadgeType.whopTeam
                        )
                    ],
                    id: "user_xxxxxxxxxxxxxx",
                    name: Nullable<String>.value("Dana Whitfield"),
                    profilePicture: UserProfilePicture(
                        url: "https://ui-avatars.com/api/"
                    ),
                    username: "danawhitfield"
                ),
                ownerEmail: Nullable<String>.value("owner_email"),
                ownerPhone: Nullable<String>.value("owner_phone"),
                revenueBand: Nullable<String>.value("revenue_band"),
                setupSteps: [
                    PartnerReferralRequestLeadSetupStep(
                        action: PartnerReferralRequestLeadSetupStepAction.kyc,
                        status: PartnerReferralRequestLeadSetupStepStatus.incomplete
                    )
                ],
                signedUpAt: "signed_up_at",
                website: Nullable<String>.value("website")
            )),
            maxRedemptions: Nullable<Int>.value(1),
            memberId: Nullable<String>.value("member_id"),
            message: Nullable<String>.value("message"),
            name: Nullable<String>.value("Prerit's Link 1"),
            partner: UserSummary(
                badges: [
                    UserBadge(
                        type: UserBadgeType.whopTeam
                    )
                ],
                id: "user_xxxxxxxxxxxxxx",
                name: Nullable<String>.value("Dana Whitfield"),
                profilePicture: UserProfilePicture(
                    url: "https://ui-avatars.com/api/"
                ),
                username: "danawhitfield"
            ),
            referringAccount: Nullable<AccountSummary>.value(AccountSummary(
                id: "biz_xxxxxxxxxxxxxx",
                title: "Shine Time Auto Detailing"
            )),
            requestType: PartnerReferralRequestRequestType.manual,
            rewards: [
                PartnerReferralReward(
                    botQualificationType: Nullable<PartnerReferralRewardBotQualificationType>.value(PartnerReferralRewardBotQualificationType.sales),
                    id: "id",
                    qualificationAmount: Money(
                        amount: "-1234.56",
                        currency: "usd",
                        decimals: 2,
                        displayDecimals: 2
                    ),
                    recipient: Nullable<PartnerReferralRewardRecipient>.value(PartnerReferralRewardRecipient.business),
                    recipientId: Nullable<String>.value("recipient_id"),
                    rewardAmount: Money(
                        amount: "-1234.56",
                        currency: "usd",
                        decimals: 2,
                        displayDecimals: 2
                    )
                )
            ],
            status: Nullable<PartnerReferralRequestStatus>.value(PartnerReferralRequestStatus.notStarted),
            statusReason: Nullable<PartnerReferralRequestStatusReason>.value(PartnerReferralRequestStatusReason.expired),
            updatedAt: "2026-01-01T12:00:00.000Z",
            user: Nullable<UserSummary>.value(UserSummary(
                badges: [
                    UserBadge(
                        type: UserBadgeType.whopTeam
                    )
                ],
                id: "user_xxxxxxxxxxxxxx",
                name: Nullable<String>.value("Dana Whitfield"),
                profilePicture: UserProfilePicture(
                    url: "https://ui-avatars.com/api/"
                ),
                username: "danawhitfield"
            ))
        )
        let response = try await client.partnerReferralRequests.accept(
            id: "id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func accept2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "account": {
                    "banner_image_url": "banner_image_url",
                    "id": "id",
                    "logo_url": "logo_url",
                    "route": "route",
                    "title": "title"
                  },
                  "authorized_user_id": "authorized_user_id",
                  "code": "code",
                  "created_at": "created_at",
                  "expires_at": "expires_at",
                  "id": "id",
                  "lead": {
                    "business_type": "business_type",
                    "country": "country",
                    "industry_type": {
                      "business_type": {
                        "id": "id",
                        "name": "name"
                      },
                      "id": "id",
                      "name": "name"
                    },
                    "last_message": {
                      "attachments": [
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
                          "multipart_upload_urls": [],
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
                          "multipart_upload_urls": [],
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
                      "author": {
                        "badges": [
                          {
                            "type": "whop_team"
                          },
                          {
                            "type": "whop_team"
                          }
                        ],
                        "id": "id",
                        "name": "name",
                        "profile_picture": {
                          "url": "url"
                        },
                        "username": "username"
                      },
                      "author_is_team_member": true,
                      "author_user_id": "author_user_id",
                      "automation": {
                        "id": "id",
                        "name": "name"
                      },
                      "channel_id": "channel_id",
                      "content": "content",
                      "created_at": "created_at",
                      "custom_author": {
                        "display_name": "display_name",
                        "profile_picture": {
                          "blurhash": null,
                          "content_type": null,
                          "created_at": "created_at",
                          "duration_seconds": null,
                          "filename": null,
                          "height": null,
                          "id": "id",
                          "object": "object",
                          "optimized_url": null,
                          "removed_by_moderation": true,
                          "size": null,
                          "upload_status": "pending",
                          "url": null,
                          "visibility": "public",
                          "waveform_url": null,
                          "width": null
                        }
                      },
                      "deleted_at": "deleted_at",
                      "edited": true,
                      "embeds": [
                        {
                          "color": 1,
                          "description": "description",
                          "fields": [
                            {
                              "inline": true,
                              "name": "name",
                              "value": "value"
                            },
                            {
                              "inline": true,
                              "name": "name",
                              "value": "value"
                            }
                          ],
                          "footer": {
                            "icon": null,
                            "text": "text"
                          },
                          "image": {
                            "blurhash": null,
                            "height": null,
                            "url": "url",
                            "width": null
                          },
                          "thumbnail": {
                            "blurhash": null,
                            "height": null,
                            "url": "url",
                            "width": null
                          },
                          "timestamp_at": "timestamp_at",
                          "title": "title",
                          "url": "url"
                        },
                        {
                          "color": 1,
                          "description": "description",
                          "fields": [
                            {
                              "inline": true,
                              "name": "name",
                              "value": "value"
                            },
                            {
                              "inline": true,
                              "name": "name",
                              "value": "value"
                            }
                          ],
                          "footer": {
                            "icon": null,
                            "text": "text"
                          },
                          "image": {
                            "blurhash": null,
                            "height": null,
                            "url": "url",
                            "width": null
                          },
                          "thumbnail": {
                            "blurhash": null,
                            "height": null,
                            "url": "url",
                            "width": null
                          },
                          "timestamp_at": "timestamp_at",
                          "title": "title",
                          "url": "url"
                        }
                      ],
                      "external_message": {
                        "object": "email_message",
                        "clicked_at": "clicked_at",
                        "from_address": "from_address",
                        "id": "id",
                        "opened_at": "opened_at",
                        "status": "received",
                        "subject": "subject",
                        "to_address": "to_address"
                      },
                      "gifs": [
                        {
                          "height": 1,
                          "original_url": "original_url",
                          "preview_url": "preview_url",
                          "slug": "slug",
                          "title": "title",
                          "url": "url",
                          "width": 1
                        },
                        {
                          "height": 1,
                          "original_url": "original_url",
                          "preview_url": "preview_url",
                          "slug": "slug",
                          "title": "title",
                          "url": "url",
                          "width": 1
                        }
                      ],
                      "id": "id",
                      "link_previews": [
                        {
                          "description": "description",
                          "favicon_url": "favicon_url",
                          "footer": {
                            "description": null,
                            "icon_url": "icon_url",
                            "title": "title"
                          },
                          "image_url": "image_url",
                          "processing": true,
                          "title": "title",
                          "url": "url"
                        },
                        {
                          "description": "description",
                          "favicon_url": "favicon_url",
                          "footer": {
                            "description": null,
                            "icon_url": "icon_url",
                            "title": "title"
                          },
                          "image_url": "image_url",
                          "processing": true,
                          "title": "title",
                          "url": "url"
                        }
                      ],
                      "mentioned_user_ids": [
                        "mentioned_user_ids",
                        "mentioned_user_ids"
                      ],
                      "message_type": "regular",
                      "pinned": true,
                      "plain_content": "plain_content",
                      "poll": {
                        "options": [
                          {
                            "id": "id",
                            "text": "text",
                            "vote_count": 1,
                            "voted": true
                          },
                          {
                            "id": "id",
                            "text": "text",
                            "vote_count": 1,
                            "voted": true
                          }
                        ]
                      },
                      "reaction_counts": [
                        {
                          "kind": "like",
                          "reacted": true,
                          "total_score": 1,
                          "user_count": 1,
                          "value": "value"
                        },
                        {
                          "kind": "like",
                          "reacted": true,
                          "total_score": 1,
                          "user_count": 1,
                          "value": "value"
                        }
                      ],
                      "reply_count": 1,
                      "replying_to_message": {
                        "attachments": [],
                        "author": null,
                        "author_is_team_member": true,
                        "author_user_id": "author_user_id",
                        "automation": null,
                        "channel_id": "channel_id",
                        "content": "content",
                        "created_at": "created_at",
                        "custom_author": null,
                        "deleted_at": "deleted_at",
                        "edited": true,
                        "embeds": [],
                        "external_message": null,
                        "gifs": [],
                        "id": "id",
                        "link_previews": [],
                        "mentioned_user_ids": [
                          "mentioned_user_ids",
                          "mentioned_user_ids"
                        ],
                        "message_type": "regular",
                        "pinned": true,
                        "plain_content": "plain_content",
                        "poll": null,
                        "reaction_counts": [],
                        "reply_count": 1,
                        "replying_to_message": null,
                        "replying_to_message_id": "replying_to_message_id",
                        "replying_to_user_id": "replying_to_user_id",
                        "updated_at": "updated_at",
                        "view_count": 1
                      },
                      "replying_to_message_id": "replying_to_message_id",
                      "replying_to_user_id": "replying_to_user_id",
                      "updated_at": "updated_at",
                      "view_count": 1
                    },
                    "migrating_from": "migrating_from",
                    "owner": {
                      "badges": [
                        {
                          "type": "whop_team"
                        },
                        {
                          "type": "whop_team"
                        }
                      ],
                      "id": "id",
                      "name": "name",
                      "profile_picture": {
                        "url": "url"
                      },
                      "username": "username"
                    },
                    "owner_email": "owner_email",
                    "owner_phone": "owner_phone",
                    "revenue_band": "revenue_band",
                    "setup_steps": [
                      {
                        "action": "kyc",
                        "status": "incomplete"
                      },
                      {
                        "action": "kyc",
                        "status": "incomplete"
                      }
                    ],
                    "signed_up_at": "signed_up_at",
                    "website": "website"
                  },
                  "max_redemptions": 1,
                  "member_id": "member_id",
                  "message": "message",
                  "name": "name",
                  "partner": {
                    "badges": [
                      {
                        "type": "whop_team"
                      },
                      {
                        "type": "whop_team"
                      }
                    ],
                    "id": "id",
                    "name": "name",
                    "profile_picture": {
                      "url": "url"
                    },
                    "username": "username"
                  },
                  "referring_account": {
                    "id": "id",
                    "title": "title"
                  },
                  "request_type": "manual",
                  "rewards": [
                    {
                      "bot_qualification_type": "sales",
                      "id": "id",
                      "qualification_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "recipient": "business",
                      "recipient_id": "recipient_id",
                      "reward_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      }
                    },
                    {
                      "bot_qualification_type": "sales",
                      "id": "id",
                      "qualification_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "recipient": "business",
                      "recipient_id": "recipient_id",
                      "reward_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      }
                    }
                  ],
                  "status": "not_started",
                  "status_reason": "expired",
                  "updated_at": "updated_at",
                  "user": {
                    "badges": [
                      {
                        "type": "whop_team"
                      },
                      {
                        "type": "whop_team"
                      }
                    ],
                    "id": "id",
                    "name": "name",
                    "profile_picture": {
                      "url": "url"
                    },
                    "username": "username"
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
        let expectedResponse = PartnerReferralRequest(
            account: Nullable<StorefrontAccount>.value(StorefrontAccount(
                bannerImageUrl: Nullable<String>.value("banner_image_url"),
                id: "id",
                logoUrl: Nullable<String>.value("logo_url"),
                route: "route",
                title: "title"
            )),
            authorizedUserId: Nullable<String>.value("authorized_user_id"),
            code: Nullable<String>.value("code"),
            createdAt: "created_at",
            expiresAt: Nullable<String>.value("expires_at"),
            id: "id",
            lead: Nullable<PartnerReferralRequestLead>.value(PartnerReferralRequestLead(
                businessType: Nullable<String>.value("business_type"),
                country: Nullable<String>.value("country"),
                industryType: Nullable<IndustryTypeReference>.value(IndustryTypeReference(
                    businessType: BusinessTypeReference(
                        id: "id",
                        name: "name"
                    ),
                    id: "id",
                    name: "name"
                )),
                lastMessage: Optional(Nullable<ChatMessage>.value(ChatMessage(
                    attachments: [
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
                            multipartUploadUrls: Optional(Nullable<[FileMultipartUrl]>.value([])),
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
                            multipartUploadUrls: Optional(Nullable<[FileMultipartUrl]>.value([])),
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
                    author: Nullable<UserSummary>.value(UserSummary(
                        badges: [
                            UserBadge(
                                type: UserBadgeType.whopTeam
                            ),
                            UserBadge(
                                type: UserBadgeType.whopTeam
                            )
                        ],
                        id: "id",
                        name: Nullable<String>.value("name"),
                        profilePicture: UserProfilePicture(
                            url: "url"
                        ),
                        username: "username"
                    )),
                    authorIsTeamMember: true,
                    authorUserId: Nullable<String>.value("author_user_id"),
                    automation: Nullable<MessageAutomation>.value(MessageAutomation(
                        id: "id",
                        name: "name"
                    )),
                    channelId: "channel_id",
                    content: Nullable<String>.value("content"),
                    createdAt: "created_at",
                    customAuthor: Nullable<MessageCustomAuthor>.value(MessageCustomAuthor(
                        displayName: Nullable<String>.value("display_name"),
                        profilePicture: Nullable<File>.value(File(
                            blurhash: .null,
                            contentType: .null,
                            createdAt: "created_at",
                            durationSeconds: .null,
                            filename: .null,
                            height: .null,
                            id: "id",
                            object: "object",
                            optimizedUrl: .null,
                            removedByModeration: true,
                            size: .null,
                            uploadStatus: FileUploadStatus.pending,
                            url: .null,
                            visibility: FileVisibility.public,
                            waveformUrl: .null,
                            width: .null
                        ))
                    )),
                    deletedAt: Nullable<String>.value("deleted_at"),
                    edited: true,
                    embeds: [
                        Embed(
                            color: Nullable<Int>.value(1),
                            description: Nullable<String>.value("description"),
                            fields: [
                                EmbedField(
                                    inline: true,
                                    name: "name",
                                    value: "value"
                                ),
                                EmbedField(
                                    inline: true,
                                    name: "name",
                                    value: "value"
                                )
                            ],
                            footer: Nullable<EmbedFooter>.value(EmbedFooter(
                                icon: .null,
                                text: "text"
                            )),
                            image: Nullable<EmbedImage>.value(EmbedImage(
                                blurhash: .null,
                                height: .null,
                                url: "url",
                                width: .null
                            )),
                            thumbnail: Nullable<EmbedImage>.value(EmbedImage(
                                blurhash: .null,
                                height: .null,
                                url: "url",
                                width: .null
                            )),
                            timestampAt: Nullable<String>.value("timestamp_at"),
                            title: Nullable<String>.value("title"),
                            url: Nullable<String>.value("url")
                        ),
                        Embed(
                            color: Nullable<Int>.value(1),
                            description: Nullable<String>.value("description"),
                            fields: [
                                EmbedField(
                                    inline: true,
                                    name: "name",
                                    value: "value"
                                ),
                                EmbedField(
                                    inline: true,
                                    name: "name",
                                    value: "value"
                                )
                            ],
                            footer: Nullable<EmbedFooter>.value(EmbedFooter(
                                icon: .null,
                                text: "text"
                            )),
                            image: Nullable<EmbedImage>.value(EmbedImage(
                                blurhash: .null,
                                height: .null,
                                url: "url",
                                width: .null
                            )),
                            thumbnail: Nullable<EmbedImage>.value(EmbedImage(
                                blurhash: .null,
                                height: .null,
                                url: "url",
                                width: .null
                            )),
                            timestampAt: Nullable<String>.value("timestamp_at"),
                            title: Nullable<String>.value("title"),
                            url: Nullable<String>.value("url")
                        )
                    ],
                    externalMessage: Nullable<ExternalMessage>.value(ExternalMessage.emailMessage(
                        .init(
                            clickedAt: Nullable<String>.value("clicked_at"),
                            fromAddress: Nullable<String>.value("from_address"),
                            id: "id",
                            openedAt: Nullable<String>.value("opened_at"),
                            status: ExternalMessageEmailStatus.received,
                            subject: Nullable<String>.value("subject"),
                            toAddress: Nullable<String>.value("to_address"),
                            additionalProperties: [
                                "object": JSONValue.string("email_message")
                            ]
                        )
                    )),
                    gifs: [
                        Gif(
                            height: 1,
                            originalUrl: "original_url",
                            previewUrl: "preview_url",
                            slug: "slug",
                            title: "title",
                            url: "url",
                            width: 1
                        ),
                        Gif(
                            height: 1,
                            originalUrl: "original_url",
                            previewUrl: "preview_url",
                            slug: "slug",
                            title: "title",
                            url: "url",
                            width: 1
                        )
                    ],
                    id: "id",
                    linkPreviews: [
                        MessageLinkPreview(
                            description: Nullable<String>.value("description"),
                            faviconUrl: Nullable<String>.value("favicon_url"),
                            footer: Nullable<MessageLinkFooter>.value(MessageLinkFooter(
                                description: .null,
                                iconUrl: "icon_url",
                                title: "title"
                            )),
                            imageUrl: Nullable<String>.value("image_url"),
                            processing: true,
                            title: Nullable<String>.value("title"),
                            url: "url"
                        ),
                        MessageLinkPreview(
                            description: Nullable<String>.value("description"),
                            faviconUrl: Nullable<String>.value("favicon_url"),
                            footer: Nullable<MessageLinkFooter>.value(MessageLinkFooter(
                                description: .null,
                                iconUrl: "icon_url",
                                title: "title"
                            )),
                            imageUrl: Nullable<String>.value("image_url"),
                            processing: true,
                            title: Nullable<String>.value("title"),
                            url: "url"
                        )
                    ],
                    mentionedUserIds: [
                        "mentioned_user_ids",
                        "mentioned_user_ids"
                    ],
                    messageType: ChatMessageMessageType.regular,
                    pinned: true,
                    plainContent: Nullable<String>.value("plain_content"),
                    poll: Nullable<ChatMessagePoll>.value(ChatMessagePoll(
                        options: [
                            ChatMessagePollOption(
                                id: "id",
                                text: "text",
                                voteCount: 1,
                                voted: true
                            ),
                            ChatMessagePollOption(
                                id: "id",
                                text: "text",
                                voteCount: 1,
                                voted: true
                            )
                        ]
                    )),
                    reactionCounts: [
                        MessageReactionCount(
                            kind: MessageReactionCountKind.like,
                            reacted: true,
                            totalScore: 1,
                            userCount: 1,
                            value: Nullable<String>.value("value")
                        ),
                        MessageReactionCount(
                            kind: MessageReactionCountKind.like,
                            reacted: true,
                            totalScore: 1,
                            userCount: 1,
                            value: Nullable<String>.value("value")
                        )
                    ],
                    replyCount: 1,
                    replyingToMessage: Optional(Nullable<ChatMessage>.value(ChatMessage(
                        attachments: [],
                        author: .null,
                        authorIsTeamMember: true,
                        authorUserId: Nullable<String>.value("author_user_id"),
                        automation: .null,
                        channelId: "channel_id",
                        content: Nullable<String>.value("content"),
                        createdAt: "created_at",
                        customAuthor: .null,
                        deletedAt: Nullable<String>.value("deleted_at"),
                        edited: true,
                        embeds: [],
                        externalMessage: .null,
                        gifs: [],
                        id: "id",
                        linkPreviews: [],
                        mentionedUserIds: [
                            "mentioned_user_ids",
                            "mentioned_user_ids"
                        ],
                        messageType: ChatMessageMessageType.regular,
                        pinned: true,
                        plainContent: Nullable<String>.value("plain_content"),
                        poll: .null,
                        reactionCounts: [],
                        replyCount: 1,
                        replyingToMessage: Optional(.null),
                        replyingToMessageId: Nullable<String>.value("replying_to_message_id"),
                        replyingToUserId: Nullable<String>.value("replying_to_user_id"),
                        updatedAt: "updated_at",
                        viewCount: Nullable<Int>.value(1)
                    ))),
                    replyingToMessageId: Nullable<String>.value("replying_to_message_id"),
                    replyingToUserId: Nullable<String>.value("replying_to_user_id"),
                    updatedAt: "updated_at",
                    viewCount: Nullable<Int>.value(1)
                ))),
                migratingFrom: Nullable<String>.value("migrating_from"),
                owner: UserSummary(
                    badges: [
                        UserBadge(
                            type: UserBadgeType.whopTeam
                        ),
                        UserBadge(
                            type: UserBadgeType.whopTeam
                        )
                    ],
                    id: "id",
                    name: Nullable<String>.value("name"),
                    profilePicture: UserProfilePicture(
                        url: "url"
                    ),
                    username: "username"
                ),
                ownerEmail: Nullable<String>.value("owner_email"),
                ownerPhone: Nullable<String>.value("owner_phone"),
                revenueBand: Nullable<String>.value("revenue_band"),
                setupSteps: [
                    PartnerReferralRequestLeadSetupStep(
                        action: PartnerReferralRequestLeadSetupStepAction.kyc,
                        status: PartnerReferralRequestLeadSetupStepStatus.incomplete
                    ),
                    PartnerReferralRequestLeadSetupStep(
                        action: PartnerReferralRequestLeadSetupStepAction.kyc,
                        status: PartnerReferralRequestLeadSetupStepStatus.incomplete
                    )
                ],
                signedUpAt: "signed_up_at",
                website: Nullable<String>.value("website")
            )),
            maxRedemptions: Nullable<Int>.value(1),
            memberId: Nullable<String>.value("member_id"),
            message: Nullable<String>.value("message"),
            name: Nullable<String>.value("name"),
            partner: UserSummary(
                badges: [
                    UserBadge(
                        type: UserBadgeType.whopTeam
                    ),
                    UserBadge(
                        type: UserBadgeType.whopTeam
                    )
                ],
                id: "id",
                name: Nullable<String>.value("name"),
                profilePicture: UserProfilePicture(
                    url: "url"
                ),
                username: "username"
            ),
            referringAccount: Nullable<AccountSummary>.value(AccountSummary(
                id: "id",
                title: "title"
            )),
            requestType: PartnerReferralRequestRequestType.manual,
            rewards: [
                PartnerReferralReward(
                    botQualificationType: Nullable<PartnerReferralRewardBotQualificationType>.value(PartnerReferralRewardBotQualificationType.sales),
                    id: "id",
                    qualificationAmount: Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    ),
                    recipient: Nullable<PartnerReferralRewardRecipient>.value(PartnerReferralRewardRecipient.business),
                    recipientId: Nullable<String>.value("recipient_id"),
                    rewardAmount: Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    )
                ),
                PartnerReferralReward(
                    botQualificationType: Nullable<PartnerReferralRewardBotQualificationType>.value(PartnerReferralRewardBotQualificationType.sales),
                    id: "id",
                    qualificationAmount: Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    ),
                    recipient: Nullable<PartnerReferralRewardRecipient>.value(PartnerReferralRewardRecipient.business),
                    recipientId: Nullable<String>.value("recipient_id"),
                    rewardAmount: Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    )
                )
            ],
            status: Nullable<PartnerReferralRequestStatus>.value(PartnerReferralRequestStatus.notStarted),
            statusReason: Nullable<PartnerReferralRequestStatusReason>.value(PartnerReferralRequestStatusReason.expired),
            updatedAt: "updated_at",
            user: Nullable<UserSummary>.value(UserSummary(
                badges: [
                    UserBadge(
                        type: UserBadgeType.whopTeam
                    ),
                    UserBadge(
                        type: UserBadgeType.whopTeam
                    )
                ],
                id: "id",
                name: Nullable<String>.value("name"),
                profilePicture: UserProfilePicture(
                    url: "url"
                ),
                username: "username"
            ))
        )
        let response = try await client.partnerReferralRequests.accept(
            id: "id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func cancel1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "account": {
                    "banner_image_url": "banner_image_url",
                    "id": "biz_xxxxxxxxxxxxxx",
                    "logo_url": "https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx",
                    "route": "shine-time-auto-detailing",
                    "title": "Shine Time Auto Detailing"
                  },
                  "authorized_user_id": "authorized_user_id",
                  "code": "named-link",
                  "created_at": "2026-01-01T12:00:00.000Z",
                  "expires_at": "expires_at",
                  "id": "prfr_xxxxxxxxxxxxxx",
                  "lead": {
                    "business_type": "business_type",
                    "country": "country",
                    "industry_type": {
                      "business_type": {
                        "id": "education",
                        "name": "Education"
                      },
                      "id": "equity_research",
                      "name": "Equity research"
                    },
                    "last_message": {
                      "attachments": [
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
                      "author": {
                        "badges": [
                          {
                            "type": "whop_team"
                          }
                        ],
                        "id": "user_xxxxxxxxxxxxxx",
                        "name": "Dana Whitfield",
                        "profile_picture": {
                          "url": "https://ui-avatars.com/api/"
                        },
                        "username": "danawhitfield"
                      },
                      "author_is_team_member": false,
                      "author_user_id": "user_xxxxxxxxxxxxxx",
                      "automation": {
                        "id": "id",
                        "name": "name"
                      },
                      "channel_id": "feed_xxxxxxxxxxxxxxxxxxxxxx",
                      "content": "Which detailing service should we demonstrate next?",
                      "created_at": "2026-01-01T12:00:00.000Z",
                      "custom_author": {
                        "display_name": null,
                        "profile_picture": {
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
                      },
                      "deleted_at": "deleted_at",
                      "edited": false,
                      "embeds": [
                        {
                          "color": null,
                          "description": null,
                          "fields": [
                            {
                              "inline": true,
                              "name": "name",
                              "value": "value"
                            }
                          ],
                          "footer": null,
                          "image": null,
                          "thumbnail": null,
                          "timestamp_at": null,
                          "title": null,
                          "url": null
                        }
                      ],
                      "external_message": {
                        "clicked_at": null,
                        "from_address": null,
                        "id": "id",
                        "opened_at": null,
                        "status": "received",
                        "subject": null,
                        "to_address": null,
                        "object": "email_message"
                      },
                      "gifs": [
                        {
                          "height": 1,
                          "original_url": "original_url",
                          "preview_url": "preview_url",
                          "slug": "slug",
                          "title": "title",
                          "url": "url",
                          "width": 1
                        }
                      ],
                      "id": "post_xxxxxxxxxxxxxxxxxxxxxx",
                      "link_previews": [
                        {
                          "description": null,
                          "favicon_url": null,
                          "footer": null,
                          "image_url": null,
                          "processing": true,
                          "title": null,
                          "url": "url"
                        }
                      ],
                      "mentioned_user_ids": [
                        "mentioned_user_ids"
                      ],
                      "message_type": "regular",
                      "pinned": false,
                      "plain_content": "Which detailing service should we demonstrate next?",
                      "poll": {
                        "options": [
                          {
                            "id": "1",
                            "text": "Ceramic coating",
                            "vote_count": 0,
                            "voted": false
                          }
                        ]
                      },
                      "reaction_counts": [
                        {
                          "kind": "like",
                          "reacted": true,
                          "total_score": 1,
                          "user_count": 1,
                          "value": "❤️"
                        }
                      ],
                      "reply_count": 0,
                      "replying_to_message_id": "replying_to_message_id",
                      "replying_to_user_id": "replying_to_user_id",
                      "updated_at": "2026-01-01T12:00:00.000Z",
                      "view_count": 0
                    },
                    "migrating_from": "migrating_from",
                    "owner": {
                      "badges": [
                        {
                          "type": "whop_team"
                        }
                      ],
                      "id": "user_xxxxxxxxxxxxxx",
                      "name": "Dana Whitfield",
                      "profile_picture": {
                        "url": "https://ui-avatars.com/api/"
                      },
                      "username": "danawhitfield"
                    },
                    "owner_email": "owner_email",
                    "owner_phone": "owner_phone",
                    "revenue_band": "revenue_band",
                    "setup_steps": [
                      {
                        "action": "kyc",
                        "status": "incomplete"
                      }
                    ],
                    "signed_up_at": "signed_up_at",
                    "website": "website"
                  },
                  "max_redemptions": 1,
                  "member_id": "member_id",
                  "message": "message",
                  "name": "Prerit's Link 1",
                  "partner": {
                    "badges": [
                      {
                        "type": "whop_team"
                      }
                    ],
                    "id": "user_xxxxxxxxxxxxxx",
                    "name": "Dana Whitfield",
                    "profile_picture": {
                      "url": "https://ui-avatars.com/api/"
                    },
                    "username": "danawhitfield"
                  },
                  "referring_account": {
                    "id": "biz_xxxxxxxxxxxxxx",
                    "title": "Shine Time Auto Detailing"
                  },
                  "request_type": "manual",
                  "rewards": [
                    {
                      "bot_qualification_type": "sales",
                      "id": "id",
                      "qualification_amount": {
                        "amount": "-1234.56",
                        "currency": "usd",
                        "decimals": 2,
                        "display_decimals": 2
                      },
                      "recipient": "business",
                      "recipient_id": "recipient_id",
                      "reward_amount": {
                        "amount": "-1234.56",
                        "currency": "usd",
                        "decimals": 2,
                        "display_decimals": 2
                      }
                    }
                  ],
                  "status": "not_started",
                  "status_reason": "expired",
                  "updated_at": "2026-01-01T12:00:00.000Z",
                  "user": {
                    "badges": [
                      {
                        "type": "whop_team"
                      }
                    ],
                    "id": "user_xxxxxxxxxxxxxx",
                    "name": "Dana Whitfield",
                    "profile_picture": {
                      "url": "https://ui-avatars.com/api/"
                    },
                    "username": "danawhitfield"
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
        let expectedResponse = PartnerReferralRequest(
            account: Nullable<StorefrontAccount>.value(StorefrontAccount(
                bannerImageUrl: Nullable<String>.value("banner_image_url"),
                id: "biz_xxxxxxxxxxxxxx",
                logoUrl: Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"),
                route: "shine-time-auto-detailing",
                title: "Shine Time Auto Detailing"
            )),
            authorizedUserId: Nullable<String>.value("authorized_user_id"),
            code: Nullable<String>.value("named-link"),
            createdAt: "2026-01-01T12:00:00.000Z",
            expiresAt: Nullable<String>.value("expires_at"),
            id: "prfr_xxxxxxxxxxxxxx",
            lead: Nullable<PartnerReferralRequestLead>.value(PartnerReferralRequestLead(
                businessType: Nullable<String>.value("business_type"),
                country: Nullable<String>.value("country"),
                industryType: Nullable<IndustryTypeReference>.value(IndustryTypeReference(
                    businessType: BusinessTypeReference(
                        id: "education",
                        name: "Education"
                    ),
                    id: "equity_research",
                    name: "Equity research"
                )),
                lastMessage: Optional(Nullable<ChatMessage>.value(ChatMessage(
                    attachments: [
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
                    author: Nullable<UserSummary>.value(UserSummary(
                        badges: [
                            UserBadge(
                                type: UserBadgeType.whopTeam
                            )
                        ],
                        id: "user_xxxxxxxxxxxxxx",
                        name: Nullable<String>.value("Dana Whitfield"),
                        profilePicture: UserProfilePicture(
                            url: "https://ui-avatars.com/api/"
                        ),
                        username: "danawhitfield"
                    )),
                    authorIsTeamMember: false,
                    authorUserId: Nullable<String>.value("user_xxxxxxxxxxxxxx"),
                    automation: Nullable<MessageAutomation>.value(MessageAutomation(
                        id: "id",
                        name: "name"
                    )),
                    channelId: "feed_xxxxxxxxxxxxxxxxxxxxxx",
                    content: Nullable<String>.value("Which detailing service should we demonstrate next?"),
                    createdAt: "2026-01-01T12:00:00.000Z",
                    customAuthor: Nullable<MessageCustomAuthor>.value(MessageCustomAuthor(
                        displayName: .null,
                        profilePicture: Nullable<File>.value(File(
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
                        ))
                    )),
                    deletedAt: Nullable<String>.value("deleted_at"),
                    edited: false,
                    embeds: [
                        Embed(
                            color: .null,
                            description: .null,
                            fields: [
                                EmbedField(
                                    inline: true,
                                    name: "name",
                                    value: "value"
                                )
                            ],
                            footer: .null,
                            image: .null,
                            thumbnail: .null,
                            timestampAt: .null,
                            title: .null,
                            url: .null
                        )
                    ],
                    externalMessage: Nullable<ExternalMessage>.value(ExternalMessage.emailMessage(
                        .init(
                            clickedAt: .null,
                            fromAddress: .null,
                            id: "id",
                            openedAt: .null,
                            status: ExternalMessageEmailStatus.received,
                            subject: .null,
                            toAddress: .null,
                            additionalProperties: [
                                "object": JSONValue.string("email_message")
                            ]
                        )
                    )),
                    gifs: [
                        Gif(
                            height: 1,
                            originalUrl: "original_url",
                            previewUrl: "preview_url",
                            slug: "slug",
                            title: "title",
                            url: "url",
                            width: 1
                        )
                    ],
                    id: "post_xxxxxxxxxxxxxxxxxxxxxx",
                    linkPreviews: [
                        MessageLinkPreview(
                            description: .null,
                            faviconUrl: .null,
                            footer: .null,
                            imageUrl: .null,
                            processing: true,
                            title: .null,
                            url: "url"
                        )
                    ],
                    mentionedUserIds: [
                        "mentioned_user_ids"
                    ],
                    messageType: ChatMessageMessageType.regular,
                    pinned: false,
                    plainContent: Nullable<String>.value("Which detailing service should we demonstrate next?"),
                    poll: Nullable<ChatMessagePoll>.value(ChatMessagePoll(
                        options: [
                            ChatMessagePollOption(
                                id: "1",
                                text: "Ceramic coating",
                                voteCount: 0,
                                voted: false
                            )
                        ]
                    )),
                    reactionCounts: [
                        MessageReactionCount(
                            kind: MessageReactionCountKind.like,
                            reacted: true,
                            totalScore: 1,
                            userCount: 1,
                            value: Nullable<String>.value("❤️")
                        )
                    ],
                    replyCount: 0,
                    replyingToMessageId: Nullable<String>.value("replying_to_message_id"),
                    replyingToUserId: Nullable<String>.value("replying_to_user_id"),
                    updatedAt: "2026-01-01T12:00:00.000Z",
                    viewCount: Nullable<Int>.value(0)
                ))),
                migratingFrom: Nullable<String>.value("migrating_from"),
                owner: UserSummary(
                    badges: [
                        UserBadge(
                            type: UserBadgeType.whopTeam
                        )
                    ],
                    id: "user_xxxxxxxxxxxxxx",
                    name: Nullable<String>.value("Dana Whitfield"),
                    profilePicture: UserProfilePicture(
                        url: "https://ui-avatars.com/api/"
                    ),
                    username: "danawhitfield"
                ),
                ownerEmail: Nullable<String>.value("owner_email"),
                ownerPhone: Nullable<String>.value("owner_phone"),
                revenueBand: Nullable<String>.value("revenue_band"),
                setupSteps: [
                    PartnerReferralRequestLeadSetupStep(
                        action: PartnerReferralRequestLeadSetupStepAction.kyc,
                        status: PartnerReferralRequestLeadSetupStepStatus.incomplete
                    )
                ],
                signedUpAt: "signed_up_at",
                website: Nullable<String>.value("website")
            )),
            maxRedemptions: Nullable<Int>.value(1),
            memberId: Nullable<String>.value("member_id"),
            message: Nullable<String>.value("message"),
            name: Nullable<String>.value("Prerit's Link 1"),
            partner: UserSummary(
                badges: [
                    UserBadge(
                        type: UserBadgeType.whopTeam
                    )
                ],
                id: "user_xxxxxxxxxxxxxx",
                name: Nullable<String>.value("Dana Whitfield"),
                profilePicture: UserProfilePicture(
                    url: "https://ui-avatars.com/api/"
                ),
                username: "danawhitfield"
            ),
            referringAccount: Nullable<AccountSummary>.value(AccountSummary(
                id: "biz_xxxxxxxxxxxxxx",
                title: "Shine Time Auto Detailing"
            )),
            requestType: PartnerReferralRequestRequestType.manual,
            rewards: [
                PartnerReferralReward(
                    botQualificationType: Nullable<PartnerReferralRewardBotQualificationType>.value(PartnerReferralRewardBotQualificationType.sales),
                    id: "id",
                    qualificationAmount: Money(
                        amount: "-1234.56",
                        currency: "usd",
                        decimals: 2,
                        displayDecimals: 2
                    ),
                    recipient: Nullable<PartnerReferralRewardRecipient>.value(PartnerReferralRewardRecipient.business),
                    recipientId: Nullable<String>.value("recipient_id"),
                    rewardAmount: Money(
                        amount: "-1234.56",
                        currency: "usd",
                        decimals: 2,
                        displayDecimals: 2
                    )
                )
            ],
            status: Nullable<PartnerReferralRequestStatus>.value(PartnerReferralRequestStatus.notStarted),
            statusReason: Nullable<PartnerReferralRequestStatusReason>.value(PartnerReferralRequestStatusReason.expired),
            updatedAt: "2026-01-01T12:00:00.000Z",
            user: Nullable<UserSummary>.value(UserSummary(
                badges: [
                    UserBadge(
                        type: UserBadgeType.whopTeam
                    )
                ],
                id: "user_xxxxxxxxxxxxxx",
                name: Nullable<String>.value("Dana Whitfield"),
                profilePicture: UserProfilePicture(
                    url: "https://ui-avatars.com/api/"
                ),
                username: "danawhitfield"
            ))
        )
        let response = try await client.partnerReferralRequests.cancel(
            id: "id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func cancel2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "account": {
                    "banner_image_url": "banner_image_url",
                    "id": "id",
                    "logo_url": "logo_url",
                    "route": "route",
                    "title": "title"
                  },
                  "authorized_user_id": "authorized_user_id",
                  "code": "code",
                  "created_at": "created_at",
                  "expires_at": "expires_at",
                  "id": "id",
                  "lead": {
                    "business_type": "business_type",
                    "country": "country",
                    "industry_type": {
                      "business_type": {
                        "id": "id",
                        "name": "name"
                      },
                      "id": "id",
                      "name": "name"
                    },
                    "last_message": {
                      "attachments": [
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
                          "multipart_upload_urls": [],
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
                          "multipart_upload_urls": [],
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
                      "author": {
                        "badges": [
                          {
                            "type": "whop_team"
                          },
                          {
                            "type": "whop_team"
                          }
                        ],
                        "id": "id",
                        "name": "name",
                        "profile_picture": {
                          "url": "url"
                        },
                        "username": "username"
                      },
                      "author_is_team_member": true,
                      "author_user_id": "author_user_id",
                      "automation": {
                        "id": "id",
                        "name": "name"
                      },
                      "channel_id": "channel_id",
                      "content": "content",
                      "created_at": "created_at",
                      "custom_author": {
                        "display_name": "display_name",
                        "profile_picture": {
                          "blurhash": null,
                          "content_type": null,
                          "created_at": "created_at",
                          "duration_seconds": null,
                          "filename": null,
                          "height": null,
                          "id": "id",
                          "object": "object",
                          "optimized_url": null,
                          "removed_by_moderation": true,
                          "size": null,
                          "upload_status": "pending",
                          "url": null,
                          "visibility": "public",
                          "waveform_url": null,
                          "width": null
                        }
                      },
                      "deleted_at": "deleted_at",
                      "edited": true,
                      "embeds": [
                        {
                          "color": 1,
                          "description": "description",
                          "fields": [
                            {
                              "inline": true,
                              "name": "name",
                              "value": "value"
                            },
                            {
                              "inline": true,
                              "name": "name",
                              "value": "value"
                            }
                          ],
                          "footer": {
                            "icon": null,
                            "text": "text"
                          },
                          "image": {
                            "blurhash": null,
                            "height": null,
                            "url": "url",
                            "width": null
                          },
                          "thumbnail": {
                            "blurhash": null,
                            "height": null,
                            "url": "url",
                            "width": null
                          },
                          "timestamp_at": "timestamp_at",
                          "title": "title",
                          "url": "url"
                        },
                        {
                          "color": 1,
                          "description": "description",
                          "fields": [
                            {
                              "inline": true,
                              "name": "name",
                              "value": "value"
                            },
                            {
                              "inline": true,
                              "name": "name",
                              "value": "value"
                            }
                          ],
                          "footer": {
                            "icon": null,
                            "text": "text"
                          },
                          "image": {
                            "blurhash": null,
                            "height": null,
                            "url": "url",
                            "width": null
                          },
                          "thumbnail": {
                            "blurhash": null,
                            "height": null,
                            "url": "url",
                            "width": null
                          },
                          "timestamp_at": "timestamp_at",
                          "title": "title",
                          "url": "url"
                        }
                      ],
                      "external_message": {
                        "object": "email_message",
                        "clicked_at": "clicked_at",
                        "from_address": "from_address",
                        "id": "id",
                        "opened_at": "opened_at",
                        "status": "received",
                        "subject": "subject",
                        "to_address": "to_address"
                      },
                      "gifs": [
                        {
                          "height": 1,
                          "original_url": "original_url",
                          "preview_url": "preview_url",
                          "slug": "slug",
                          "title": "title",
                          "url": "url",
                          "width": 1
                        },
                        {
                          "height": 1,
                          "original_url": "original_url",
                          "preview_url": "preview_url",
                          "slug": "slug",
                          "title": "title",
                          "url": "url",
                          "width": 1
                        }
                      ],
                      "id": "id",
                      "link_previews": [
                        {
                          "description": "description",
                          "favicon_url": "favicon_url",
                          "footer": {
                            "description": null,
                            "icon_url": "icon_url",
                            "title": "title"
                          },
                          "image_url": "image_url",
                          "processing": true,
                          "title": "title",
                          "url": "url"
                        },
                        {
                          "description": "description",
                          "favicon_url": "favicon_url",
                          "footer": {
                            "description": null,
                            "icon_url": "icon_url",
                            "title": "title"
                          },
                          "image_url": "image_url",
                          "processing": true,
                          "title": "title",
                          "url": "url"
                        }
                      ],
                      "mentioned_user_ids": [
                        "mentioned_user_ids",
                        "mentioned_user_ids"
                      ],
                      "message_type": "regular",
                      "pinned": true,
                      "plain_content": "plain_content",
                      "poll": {
                        "options": [
                          {
                            "id": "id",
                            "text": "text",
                            "vote_count": 1,
                            "voted": true
                          },
                          {
                            "id": "id",
                            "text": "text",
                            "vote_count": 1,
                            "voted": true
                          }
                        ]
                      },
                      "reaction_counts": [
                        {
                          "kind": "like",
                          "reacted": true,
                          "total_score": 1,
                          "user_count": 1,
                          "value": "value"
                        },
                        {
                          "kind": "like",
                          "reacted": true,
                          "total_score": 1,
                          "user_count": 1,
                          "value": "value"
                        }
                      ],
                      "reply_count": 1,
                      "replying_to_message": {
                        "attachments": [],
                        "author": null,
                        "author_is_team_member": true,
                        "author_user_id": "author_user_id",
                        "automation": null,
                        "channel_id": "channel_id",
                        "content": "content",
                        "created_at": "created_at",
                        "custom_author": null,
                        "deleted_at": "deleted_at",
                        "edited": true,
                        "embeds": [],
                        "external_message": null,
                        "gifs": [],
                        "id": "id",
                        "link_previews": [],
                        "mentioned_user_ids": [
                          "mentioned_user_ids",
                          "mentioned_user_ids"
                        ],
                        "message_type": "regular",
                        "pinned": true,
                        "plain_content": "plain_content",
                        "poll": null,
                        "reaction_counts": [],
                        "reply_count": 1,
                        "replying_to_message": null,
                        "replying_to_message_id": "replying_to_message_id",
                        "replying_to_user_id": "replying_to_user_id",
                        "updated_at": "updated_at",
                        "view_count": 1
                      },
                      "replying_to_message_id": "replying_to_message_id",
                      "replying_to_user_id": "replying_to_user_id",
                      "updated_at": "updated_at",
                      "view_count": 1
                    },
                    "migrating_from": "migrating_from",
                    "owner": {
                      "badges": [
                        {
                          "type": "whop_team"
                        },
                        {
                          "type": "whop_team"
                        }
                      ],
                      "id": "id",
                      "name": "name",
                      "profile_picture": {
                        "url": "url"
                      },
                      "username": "username"
                    },
                    "owner_email": "owner_email",
                    "owner_phone": "owner_phone",
                    "revenue_band": "revenue_band",
                    "setup_steps": [
                      {
                        "action": "kyc",
                        "status": "incomplete"
                      },
                      {
                        "action": "kyc",
                        "status": "incomplete"
                      }
                    ],
                    "signed_up_at": "signed_up_at",
                    "website": "website"
                  },
                  "max_redemptions": 1,
                  "member_id": "member_id",
                  "message": "message",
                  "name": "name",
                  "partner": {
                    "badges": [
                      {
                        "type": "whop_team"
                      },
                      {
                        "type": "whop_team"
                      }
                    ],
                    "id": "id",
                    "name": "name",
                    "profile_picture": {
                      "url": "url"
                    },
                    "username": "username"
                  },
                  "referring_account": {
                    "id": "id",
                    "title": "title"
                  },
                  "request_type": "manual",
                  "rewards": [
                    {
                      "bot_qualification_type": "sales",
                      "id": "id",
                      "qualification_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "recipient": "business",
                      "recipient_id": "recipient_id",
                      "reward_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      }
                    },
                    {
                      "bot_qualification_type": "sales",
                      "id": "id",
                      "qualification_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "recipient": "business",
                      "recipient_id": "recipient_id",
                      "reward_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      }
                    }
                  ],
                  "status": "not_started",
                  "status_reason": "expired",
                  "updated_at": "updated_at",
                  "user": {
                    "badges": [
                      {
                        "type": "whop_team"
                      },
                      {
                        "type": "whop_team"
                      }
                    ],
                    "id": "id",
                    "name": "name",
                    "profile_picture": {
                      "url": "url"
                    },
                    "username": "username"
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
        let expectedResponse = PartnerReferralRequest(
            account: Nullable<StorefrontAccount>.value(StorefrontAccount(
                bannerImageUrl: Nullable<String>.value("banner_image_url"),
                id: "id",
                logoUrl: Nullable<String>.value("logo_url"),
                route: "route",
                title: "title"
            )),
            authorizedUserId: Nullable<String>.value("authorized_user_id"),
            code: Nullable<String>.value("code"),
            createdAt: "created_at",
            expiresAt: Nullable<String>.value("expires_at"),
            id: "id",
            lead: Nullable<PartnerReferralRequestLead>.value(PartnerReferralRequestLead(
                businessType: Nullable<String>.value("business_type"),
                country: Nullable<String>.value("country"),
                industryType: Nullable<IndustryTypeReference>.value(IndustryTypeReference(
                    businessType: BusinessTypeReference(
                        id: "id",
                        name: "name"
                    ),
                    id: "id",
                    name: "name"
                )),
                lastMessage: Optional(Nullable<ChatMessage>.value(ChatMessage(
                    attachments: [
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
                            multipartUploadUrls: Optional(Nullable<[FileMultipartUrl]>.value([])),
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
                            multipartUploadUrls: Optional(Nullable<[FileMultipartUrl]>.value([])),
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
                    author: Nullable<UserSummary>.value(UserSummary(
                        badges: [
                            UserBadge(
                                type: UserBadgeType.whopTeam
                            ),
                            UserBadge(
                                type: UserBadgeType.whopTeam
                            )
                        ],
                        id: "id",
                        name: Nullable<String>.value("name"),
                        profilePicture: UserProfilePicture(
                            url: "url"
                        ),
                        username: "username"
                    )),
                    authorIsTeamMember: true,
                    authorUserId: Nullable<String>.value("author_user_id"),
                    automation: Nullable<MessageAutomation>.value(MessageAutomation(
                        id: "id",
                        name: "name"
                    )),
                    channelId: "channel_id",
                    content: Nullable<String>.value("content"),
                    createdAt: "created_at",
                    customAuthor: Nullable<MessageCustomAuthor>.value(MessageCustomAuthor(
                        displayName: Nullable<String>.value("display_name"),
                        profilePicture: Nullable<File>.value(File(
                            blurhash: .null,
                            contentType: .null,
                            createdAt: "created_at",
                            durationSeconds: .null,
                            filename: .null,
                            height: .null,
                            id: "id",
                            object: "object",
                            optimizedUrl: .null,
                            removedByModeration: true,
                            size: .null,
                            uploadStatus: FileUploadStatus.pending,
                            url: .null,
                            visibility: FileVisibility.public,
                            waveformUrl: .null,
                            width: .null
                        ))
                    )),
                    deletedAt: Nullable<String>.value("deleted_at"),
                    edited: true,
                    embeds: [
                        Embed(
                            color: Nullable<Int>.value(1),
                            description: Nullable<String>.value("description"),
                            fields: [
                                EmbedField(
                                    inline: true,
                                    name: "name",
                                    value: "value"
                                ),
                                EmbedField(
                                    inline: true,
                                    name: "name",
                                    value: "value"
                                )
                            ],
                            footer: Nullable<EmbedFooter>.value(EmbedFooter(
                                icon: .null,
                                text: "text"
                            )),
                            image: Nullable<EmbedImage>.value(EmbedImage(
                                blurhash: .null,
                                height: .null,
                                url: "url",
                                width: .null
                            )),
                            thumbnail: Nullable<EmbedImage>.value(EmbedImage(
                                blurhash: .null,
                                height: .null,
                                url: "url",
                                width: .null
                            )),
                            timestampAt: Nullable<String>.value("timestamp_at"),
                            title: Nullable<String>.value("title"),
                            url: Nullable<String>.value("url")
                        ),
                        Embed(
                            color: Nullable<Int>.value(1),
                            description: Nullable<String>.value("description"),
                            fields: [
                                EmbedField(
                                    inline: true,
                                    name: "name",
                                    value: "value"
                                ),
                                EmbedField(
                                    inline: true,
                                    name: "name",
                                    value: "value"
                                )
                            ],
                            footer: Nullable<EmbedFooter>.value(EmbedFooter(
                                icon: .null,
                                text: "text"
                            )),
                            image: Nullable<EmbedImage>.value(EmbedImage(
                                blurhash: .null,
                                height: .null,
                                url: "url",
                                width: .null
                            )),
                            thumbnail: Nullable<EmbedImage>.value(EmbedImage(
                                blurhash: .null,
                                height: .null,
                                url: "url",
                                width: .null
                            )),
                            timestampAt: Nullable<String>.value("timestamp_at"),
                            title: Nullable<String>.value("title"),
                            url: Nullable<String>.value("url")
                        )
                    ],
                    externalMessage: Nullable<ExternalMessage>.value(ExternalMessage.emailMessage(
                        .init(
                            clickedAt: Nullable<String>.value("clicked_at"),
                            fromAddress: Nullable<String>.value("from_address"),
                            id: "id",
                            openedAt: Nullable<String>.value("opened_at"),
                            status: ExternalMessageEmailStatus.received,
                            subject: Nullable<String>.value("subject"),
                            toAddress: Nullable<String>.value("to_address"),
                            additionalProperties: [
                                "object": JSONValue.string("email_message")
                            ]
                        )
                    )),
                    gifs: [
                        Gif(
                            height: 1,
                            originalUrl: "original_url",
                            previewUrl: "preview_url",
                            slug: "slug",
                            title: "title",
                            url: "url",
                            width: 1
                        ),
                        Gif(
                            height: 1,
                            originalUrl: "original_url",
                            previewUrl: "preview_url",
                            slug: "slug",
                            title: "title",
                            url: "url",
                            width: 1
                        )
                    ],
                    id: "id",
                    linkPreviews: [
                        MessageLinkPreview(
                            description: Nullable<String>.value("description"),
                            faviconUrl: Nullable<String>.value("favicon_url"),
                            footer: Nullable<MessageLinkFooter>.value(MessageLinkFooter(
                                description: .null,
                                iconUrl: "icon_url",
                                title: "title"
                            )),
                            imageUrl: Nullable<String>.value("image_url"),
                            processing: true,
                            title: Nullable<String>.value("title"),
                            url: "url"
                        ),
                        MessageLinkPreview(
                            description: Nullable<String>.value("description"),
                            faviconUrl: Nullable<String>.value("favicon_url"),
                            footer: Nullable<MessageLinkFooter>.value(MessageLinkFooter(
                                description: .null,
                                iconUrl: "icon_url",
                                title: "title"
                            )),
                            imageUrl: Nullable<String>.value("image_url"),
                            processing: true,
                            title: Nullable<String>.value("title"),
                            url: "url"
                        )
                    ],
                    mentionedUserIds: [
                        "mentioned_user_ids",
                        "mentioned_user_ids"
                    ],
                    messageType: ChatMessageMessageType.regular,
                    pinned: true,
                    plainContent: Nullable<String>.value("plain_content"),
                    poll: Nullable<ChatMessagePoll>.value(ChatMessagePoll(
                        options: [
                            ChatMessagePollOption(
                                id: "id",
                                text: "text",
                                voteCount: 1,
                                voted: true
                            ),
                            ChatMessagePollOption(
                                id: "id",
                                text: "text",
                                voteCount: 1,
                                voted: true
                            )
                        ]
                    )),
                    reactionCounts: [
                        MessageReactionCount(
                            kind: MessageReactionCountKind.like,
                            reacted: true,
                            totalScore: 1,
                            userCount: 1,
                            value: Nullable<String>.value("value")
                        ),
                        MessageReactionCount(
                            kind: MessageReactionCountKind.like,
                            reacted: true,
                            totalScore: 1,
                            userCount: 1,
                            value: Nullable<String>.value("value")
                        )
                    ],
                    replyCount: 1,
                    replyingToMessage: Optional(Nullable<ChatMessage>.value(ChatMessage(
                        attachments: [],
                        author: .null,
                        authorIsTeamMember: true,
                        authorUserId: Nullable<String>.value("author_user_id"),
                        automation: .null,
                        channelId: "channel_id",
                        content: Nullable<String>.value("content"),
                        createdAt: "created_at",
                        customAuthor: .null,
                        deletedAt: Nullable<String>.value("deleted_at"),
                        edited: true,
                        embeds: [],
                        externalMessage: .null,
                        gifs: [],
                        id: "id",
                        linkPreviews: [],
                        mentionedUserIds: [
                            "mentioned_user_ids",
                            "mentioned_user_ids"
                        ],
                        messageType: ChatMessageMessageType.regular,
                        pinned: true,
                        plainContent: Nullable<String>.value("plain_content"),
                        poll: .null,
                        reactionCounts: [],
                        replyCount: 1,
                        replyingToMessage: Optional(.null),
                        replyingToMessageId: Nullable<String>.value("replying_to_message_id"),
                        replyingToUserId: Nullable<String>.value("replying_to_user_id"),
                        updatedAt: "updated_at",
                        viewCount: Nullable<Int>.value(1)
                    ))),
                    replyingToMessageId: Nullable<String>.value("replying_to_message_id"),
                    replyingToUserId: Nullable<String>.value("replying_to_user_id"),
                    updatedAt: "updated_at",
                    viewCount: Nullable<Int>.value(1)
                ))),
                migratingFrom: Nullable<String>.value("migrating_from"),
                owner: UserSummary(
                    badges: [
                        UserBadge(
                            type: UserBadgeType.whopTeam
                        ),
                        UserBadge(
                            type: UserBadgeType.whopTeam
                        )
                    ],
                    id: "id",
                    name: Nullable<String>.value("name"),
                    profilePicture: UserProfilePicture(
                        url: "url"
                    ),
                    username: "username"
                ),
                ownerEmail: Nullable<String>.value("owner_email"),
                ownerPhone: Nullable<String>.value("owner_phone"),
                revenueBand: Nullable<String>.value("revenue_band"),
                setupSteps: [
                    PartnerReferralRequestLeadSetupStep(
                        action: PartnerReferralRequestLeadSetupStepAction.kyc,
                        status: PartnerReferralRequestLeadSetupStepStatus.incomplete
                    ),
                    PartnerReferralRequestLeadSetupStep(
                        action: PartnerReferralRequestLeadSetupStepAction.kyc,
                        status: PartnerReferralRequestLeadSetupStepStatus.incomplete
                    )
                ],
                signedUpAt: "signed_up_at",
                website: Nullable<String>.value("website")
            )),
            maxRedemptions: Nullable<Int>.value(1),
            memberId: Nullable<String>.value("member_id"),
            message: Nullable<String>.value("message"),
            name: Nullable<String>.value("name"),
            partner: UserSummary(
                badges: [
                    UserBadge(
                        type: UserBadgeType.whopTeam
                    ),
                    UserBadge(
                        type: UserBadgeType.whopTeam
                    )
                ],
                id: "id",
                name: Nullable<String>.value("name"),
                profilePicture: UserProfilePicture(
                    url: "url"
                ),
                username: "username"
            ),
            referringAccount: Nullable<AccountSummary>.value(AccountSummary(
                id: "id",
                title: "title"
            )),
            requestType: PartnerReferralRequestRequestType.manual,
            rewards: [
                PartnerReferralReward(
                    botQualificationType: Nullable<PartnerReferralRewardBotQualificationType>.value(PartnerReferralRewardBotQualificationType.sales),
                    id: "id",
                    qualificationAmount: Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    ),
                    recipient: Nullable<PartnerReferralRewardRecipient>.value(PartnerReferralRewardRecipient.business),
                    recipientId: Nullable<String>.value("recipient_id"),
                    rewardAmount: Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    )
                ),
                PartnerReferralReward(
                    botQualificationType: Nullable<PartnerReferralRewardBotQualificationType>.value(PartnerReferralRewardBotQualificationType.sales),
                    id: "id",
                    qualificationAmount: Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    ),
                    recipient: Nullable<PartnerReferralRewardRecipient>.value(PartnerReferralRewardRecipient.business),
                    recipientId: Nullable<String>.value("recipient_id"),
                    rewardAmount: Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    )
                )
            ],
            status: Nullable<PartnerReferralRequestStatus>.value(PartnerReferralRequestStatus.notStarted),
            statusReason: Nullable<PartnerReferralRequestStatusReason>.value(PartnerReferralRequestStatusReason.expired),
            updatedAt: "updated_at",
            user: Nullable<UserSummary>.value(UserSummary(
                badges: [
                    UserBadge(
                        type: UserBadgeType.whopTeam
                    ),
                    UserBadge(
                        type: UserBadgeType.whopTeam
                    )
                ],
                id: "id",
                name: Nullable<String>.value("name"),
                profilePicture: UserProfilePicture(
                    url: "url"
                ),
                username: "username"
            ))
        )
        let response = try await client.partnerReferralRequests.cancel(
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
                  "account": {
                    "banner_image_url": "banner_image_url",
                    "id": "biz_xxxxxxxxxxxxxx",
                    "logo_url": "https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx",
                    "route": "shine-time-auto-detailing",
                    "title": "Shine Time Auto Detailing"
                  },
                  "authorized_user_id": "authorized_user_id",
                  "code": "named-link",
                  "created_at": "2026-01-01T12:00:00.000Z",
                  "expires_at": "expires_at",
                  "id": "prfr_xxxxxxxxxxxxxx",
                  "lead": {
                    "business_type": "business_type",
                    "country": "country",
                    "industry_type": {
                      "business_type": {
                        "id": "education",
                        "name": "Education"
                      },
                      "id": "equity_research",
                      "name": "Equity research"
                    },
                    "last_message": {
                      "attachments": [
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
                      "author": {
                        "badges": [
                          {
                            "type": "whop_team"
                          }
                        ],
                        "id": "user_xxxxxxxxxxxxxx",
                        "name": "Dana Whitfield",
                        "profile_picture": {
                          "url": "https://ui-avatars.com/api/"
                        },
                        "username": "danawhitfield"
                      },
                      "author_is_team_member": false,
                      "author_user_id": "user_xxxxxxxxxxxxxx",
                      "automation": {
                        "id": "id",
                        "name": "name"
                      },
                      "channel_id": "feed_xxxxxxxxxxxxxxxxxxxxxx",
                      "content": "Which detailing service should we demonstrate next?",
                      "created_at": "2026-01-01T12:00:00.000Z",
                      "custom_author": {
                        "display_name": null,
                        "profile_picture": {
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
                      },
                      "deleted_at": "deleted_at",
                      "edited": false,
                      "embeds": [
                        {
                          "color": null,
                          "description": null,
                          "fields": [
                            {
                              "inline": true,
                              "name": "name",
                              "value": "value"
                            }
                          ],
                          "footer": null,
                          "image": null,
                          "thumbnail": null,
                          "timestamp_at": null,
                          "title": null,
                          "url": null
                        }
                      ],
                      "external_message": {
                        "clicked_at": null,
                        "from_address": null,
                        "id": "id",
                        "opened_at": null,
                        "status": "received",
                        "subject": null,
                        "to_address": null,
                        "object": "email_message"
                      },
                      "gifs": [
                        {
                          "height": 1,
                          "original_url": "original_url",
                          "preview_url": "preview_url",
                          "slug": "slug",
                          "title": "title",
                          "url": "url",
                          "width": 1
                        }
                      ],
                      "id": "post_xxxxxxxxxxxxxxxxxxxxxx",
                      "link_previews": [
                        {
                          "description": null,
                          "favicon_url": null,
                          "footer": null,
                          "image_url": null,
                          "processing": true,
                          "title": null,
                          "url": "url"
                        }
                      ],
                      "mentioned_user_ids": [
                        "mentioned_user_ids"
                      ],
                      "message_type": "regular",
                      "pinned": false,
                      "plain_content": "Which detailing service should we demonstrate next?",
                      "poll": {
                        "options": [
                          {
                            "id": "1",
                            "text": "Ceramic coating",
                            "vote_count": 0,
                            "voted": false
                          }
                        ]
                      },
                      "reaction_counts": [
                        {
                          "kind": "like",
                          "reacted": true,
                          "total_score": 1,
                          "user_count": 1,
                          "value": "❤️"
                        }
                      ],
                      "reply_count": 0,
                      "replying_to_message_id": "replying_to_message_id",
                      "replying_to_user_id": "replying_to_user_id",
                      "updated_at": "2026-01-01T12:00:00.000Z",
                      "view_count": 0
                    },
                    "migrating_from": "migrating_from",
                    "owner": {
                      "badges": [
                        {
                          "type": "whop_team"
                        }
                      ],
                      "id": "user_xxxxxxxxxxxxxx",
                      "name": "Dana Whitfield",
                      "profile_picture": {
                        "url": "https://ui-avatars.com/api/"
                      },
                      "username": "danawhitfield"
                    },
                    "owner_email": "owner_email",
                    "owner_phone": "owner_phone",
                    "revenue_band": "revenue_band",
                    "setup_steps": [
                      {
                        "action": "kyc",
                        "status": "incomplete"
                      }
                    ],
                    "signed_up_at": "signed_up_at",
                    "website": "website"
                  },
                  "max_redemptions": 1,
                  "member_id": "member_id",
                  "message": "message",
                  "name": "Prerit's Link 1",
                  "partner": {
                    "badges": [
                      {
                        "type": "whop_team"
                      }
                    ],
                    "id": "user_xxxxxxxxxxxxxx",
                    "name": "Dana Whitfield",
                    "profile_picture": {
                      "url": "https://ui-avatars.com/api/"
                    },
                    "username": "danawhitfield"
                  },
                  "referring_account": {
                    "id": "biz_xxxxxxxxxxxxxx",
                    "title": "Shine Time Auto Detailing"
                  },
                  "request_type": "manual",
                  "rewards": [
                    {
                      "bot_qualification_type": "sales",
                      "id": "id",
                      "qualification_amount": {
                        "amount": "-1234.56",
                        "currency": "usd",
                        "decimals": 2,
                        "display_decimals": 2
                      },
                      "recipient": "business",
                      "recipient_id": "recipient_id",
                      "reward_amount": {
                        "amount": "-1234.56",
                        "currency": "usd",
                        "decimals": 2,
                        "display_decimals": 2
                      }
                    }
                  ],
                  "status": "not_started",
                  "status_reason": "expired",
                  "updated_at": "2026-01-01T12:00:00.000Z",
                  "user": {
                    "badges": [
                      {
                        "type": "whop_team"
                      }
                    ],
                    "id": "user_xxxxxxxxxxxxxx",
                    "name": "Dana Whitfield",
                    "profile_picture": {
                      "url": "https://ui-avatars.com/api/"
                    },
                    "username": "danawhitfield"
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
        let expectedResponse = PartnerReferralRequest(
            account: Nullable<StorefrontAccount>.value(StorefrontAccount(
                bannerImageUrl: Nullable<String>.value("banner_image_url"),
                id: "biz_xxxxxxxxxxxxxx",
                logoUrl: Nullable<String>.value("https://whop-assets-example.s3.amazonaws.com/uploads/image/2026-01-01/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"),
                route: "shine-time-auto-detailing",
                title: "Shine Time Auto Detailing"
            )),
            authorizedUserId: Nullable<String>.value("authorized_user_id"),
            code: Nullable<String>.value("named-link"),
            createdAt: "2026-01-01T12:00:00.000Z",
            expiresAt: Nullable<String>.value("expires_at"),
            id: "prfr_xxxxxxxxxxxxxx",
            lead: Nullable<PartnerReferralRequestLead>.value(PartnerReferralRequestLead(
                businessType: Nullable<String>.value("business_type"),
                country: Nullable<String>.value("country"),
                industryType: Nullable<IndustryTypeReference>.value(IndustryTypeReference(
                    businessType: BusinessTypeReference(
                        id: "education",
                        name: "Education"
                    ),
                    id: "equity_research",
                    name: "Equity research"
                )),
                lastMessage: Optional(Nullable<ChatMessage>.value(ChatMessage(
                    attachments: [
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
                    author: Nullable<UserSummary>.value(UserSummary(
                        badges: [
                            UserBadge(
                                type: UserBadgeType.whopTeam
                            )
                        ],
                        id: "user_xxxxxxxxxxxxxx",
                        name: Nullable<String>.value("Dana Whitfield"),
                        profilePicture: UserProfilePicture(
                            url: "https://ui-avatars.com/api/"
                        ),
                        username: "danawhitfield"
                    )),
                    authorIsTeamMember: false,
                    authorUserId: Nullable<String>.value("user_xxxxxxxxxxxxxx"),
                    automation: Nullable<MessageAutomation>.value(MessageAutomation(
                        id: "id",
                        name: "name"
                    )),
                    channelId: "feed_xxxxxxxxxxxxxxxxxxxxxx",
                    content: Nullable<String>.value("Which detailing service should we demonstrate next?"),
                    createdAt: "2026-01-01T12:00:00.000Z",
                    customAuthor: Nullable<MessageCustomAuthor>.value(MessageCustomAuthor(
                        displayName: .null,
                        profilePicture: Nullable<File>.value(File(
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
                        ))
                    )),
                    deletedAt: Nullable<String>.value("deleted_at"),
                    edited: false,
                    embeds: [
                        Embed(
                            color: .null,
                            description: .null,
                            fields: [
                                EmbedField(
                                    inline: true,
                                    name: "name",
                                    value: "value"
                                )
                            ],
                            footer: .null,
                            image: .null,
                            thumbnail: .null,
                            timestampAt: .null,
                            title: .null,
                            url: .null
                        )
                    ],
                    externalMessage: Nullable<ExternalMessage>.value(ExternalMessage.emailMessage(
                        .init(
                            clickedAt: .null,
                            fromAddress: .null,
                            id: "id",
                            openedAt: .null,
                            status: ExternalMessageEmailStatus.received,
                            subject: .null,
                            toAddress: .null,
                            additionalProperties: [
                                "object": JSONValue.string("email_message")
                            ]
                        )
                    )),
                    gifs: [
                        Gif(
                            height: 1,
                            originalUrl: "original_url",
                            previewUrl: "preview_url",
                            slug: "slug",
                            title: "title",
                            url: "url",
                            width: 1
                        )
                    ],
                    id: "post_xxxxxxxxxxxxxxxxxxxxxx",
                    linkPreviews: [
                        MessageLinkPreview(
                            description: .null,
                            faviconUrl: .null,
                            footer: .null,
                            imageUrl: .null,
                            processing: true,
                            title: .null,
                            url: "url"
                        )
                    ],
                    mentionedUserIds: [
                        "mentioned_user_ids"
                    ],
                    messageType: ChatMessageMessageType.regular,
                    pinned: false,
                    plainContent: Nullable<String>.value("Which detailing service should we demonstrate next?"),
                    poll: Nullable<ChatMessagePoll>.value(ChatMessagePoll(
                        options: [
                            ChatMessagePollOption(
                                id: "1",
                                text: "Ceramic coating",
                                voteCount: 0,
                                voted: false
                            )
                        ]
                    )),
                    reactionCounts: [
                        MessageReactionCount(
                            kind: MessageReactionCountKind.like,
                            reacted: true,
                            totalScore: 1,
                            userCount: 1,
                            value: Nullable<String>.value("❤️")
                        )
                    ],
                    replyCount: 0,
                    replyingToMessageId: Nullable<String>.value("replying_to_message_id"),
                    replyingToUserId: Nullable<String>.value("replying_to_user_id"),
                    updatedAt: "2026-01-01T12:00:00.000Z",
                    viewCount: Nullable<Int>.value(0)
                ))),
                migratingFrom: Nullable<String>.value("migrating_from"),
                owner: UserSummary(
                    badges: [
                        UserBadge(
                            type: UserBadgeType.whopTeam
                        )
                    ],
                    id: "user_xxxxxxxxxxxxxx",
                    name: Nullable<String>.value("Dana Whitfield"),
                    profilePicture: UserProfilePicture(
                        url: "https://ui-avatars.com/api/"
                    ),
                    username: "danawhitfield"
                ),
                ownerEmail: Nullable<String>.value("owner_email"),
                ownerPhone: Nullable<String>.value("owner_phone"),
                revenueBand: Nullable<String>.value("revenue_band"),
                setupSteps: [
                    PartnerReferralRequestLeadSetupStep(
                        action: PartnerReferralRequestLeadSetupStepAction.kyc,
                        status: PartnerReferralRequestLeadSetupStepStatus.incomplete
                    )
                ],
                signedUpAt: "signed_up_at",
                website: Nullable<String>.value("website")
            )),
            maxRedemptions: Nullable<Int>.value(1),
            memberId: Nullable<String>.value("member_id"),
            message: Nullable<String>.value("message"),
            name: Nullable<String>.value("Prerit's Link 1"),
            partner: UserSummary(
                badges: [
                    UserBadge(
                        type: UserBadgeType.whopTeam
                    )
                ],
                id: "user_xxxxxxxxxxxxxx",
                name: Nullable<String>.value("Dana Whitfield"),
                profilePicture: UserProfilePicture(
                    url: "https://ui-avatars.com/api/"
                ),
                username: "danawhitfield"
            ),
            referringAccount: Nullable<AccountSummary>.value(AccountSummary(
                id: "biz_xxxxxxxxxxxxxx",
                title: "Shine Time Auto Detailing"
            )),
            requestType: PartnerReferralRequestRequestType.manual,
            rewards: [
                PartnerReferralReward(
                    botQualificationType: Nullable<PartnerReferralRewardBotQualificationType>.value(PartnerReferralRewardBotQualificationType.sales),
                    id: "id",
                    qualificationAmount: Money(
                        amount: "-1234.56",
                        currency: "usd",
                        decimals: 2,
                        displayDecimals: 2
                    ),
                    recipient: Nullable<PartnerReferralRewardRecipient>.value(PartnerReferralRewardRecipient.business),
                    recipientId: Nullable<String>.value("recipient_id"),
                    rewardAmount: Money(
                        amount: "-1234.56",
                        currency: "usd",
                        decimals: 2,
                        displayDecimals: 2
                    )
                )
            ],
            status: Nullable<PartnerReferralRequestStatus>.value(PartnerReferralRequestStatus.notStarted),
            statusReason: Nullable<PartnerReferralRequestStatusReason>.value(PartnerReferralRequestStatusReason.expired),
            updatedAt: "2026-01-01T12:00:00.000Z",
            user: Nullable<UserSummary>.value(UserSummary(
                badges: [
                    UserBadge(
                        type: UserBadgeType.whopTeam
                    )
                ],
                id: "user_xxxxxxxxxxxxxx",
                name: Nullable<String>.value("Dana Whitfield"),
                profilePicture: UserProfilePicture(
                    url: "https://ui-avatars.com/api/"
                ),
                username: "danawhitfield"
            ))
        )
        let response = try await client.partnerReferralRequests.decline(
            id: "id",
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
                  "account": {
                    "banner_image_url": "banner_image_url",
                    "id": "id",
                    "logo_url": "logo_url",
                    "route": "route",
                    "title": "title"
                  },
                  "authorized_user_id": "authorized_user_id",
                  "code": "code",
                  "created_at": "created_at",
                  "expires_at": "expires_at",
                  "id": "id",
                  "lead": {
                    "business_type": "business_type",
                    "country": "country",
                    "industry_type": {
                      "business_type": {
                        "id": "id",
                        "name": "name"
                      },
                      "id": "id",
                      "name": "name"
                    },
                    "last_message": {
                      "attachments": [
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
                          "multipart_upload_urls": [],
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
                          "multipart_upload_urls": [],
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
                      "author": {
                        "badges": [
                          {
                            "type": "whop_team"
                          },
                          {
                            "type": "whop_team"
                          }
                        ],
                        "id": "id",
                        "name": "name",
                        "profile_picture": {
                          "url": "url"
                        },
                        "username": "username"
                      },
                      "author_is_team_member": true,
                      "author_user_id": "author_user_id",
                      "automation": {
                        "id": "id",
                        "name": "name"
                      },
                      "channel_id": "channel_id",
                      "content": "content",
                      "created_at": "created_at",
                      "custom_author": {
                        "display_name": "display_name",
                        "profile_picture": {
                          "blurhash": null,
                          "content_type": null,
                          "created_at": "created_at",
                          "duration_seconds": null,
                          "filename": null,
                          "height": null,
                          "id": "id",
                          "object": "object",
                          "optimized_url": null,
                          "removed_by_moderation": true,
                          "size": null,
                          "upload_status": "pending",
                          "url": null,
                          "visibility": "public",
                          "waveform_url": null,
                          "width": null
                        }
                      },
                      "deleted_at": "deleted_at",
                      "edited": true,
                      "embeds": [
                        {
                          "color": 1,
                          "description": "description",
                          "fields": [
                            {
                              "inline": true,
                              "name": "name",
                              "value": "value"
                            },
                            {
                              "inline": true,
                              "name": "name",
                              "value": "value"
                            }
                          ],
                          "footer": {
                            "icon": null,
                            "text": "text"
                          },
                          "image": {
                            "blurhash": null,
                            "height": null,
                            "url": "url",
                            "width": null
                          },
                          "thumbnail": {
                            "blurhash": null,
                            "height": null,
                            "url": "url",
                            "width": null
                          },
                          "timestamp_at": "timestamp_at",
                          "title": "title",
                          "url": "url"
                        },
                        {
                          "color": 1,
                          "description": "description",
                          "fields": [
                            {
                              "inline": true,
                              "name": "name",
                              "value": "value"
                            },
                            {
                              "inline": true,
                              "name": "name",
                              "value": "value"
                            }
                          ],
                          "footer": {
                            "icon": null,
                            "text": "text"
                          },
                          "image": {
                            "blurhash": null,
                            "height": null,
                            "url": "url",
                            "width": null
                          },
                          "thumbnail": {
                            "blurhash": null,
                            "height": null,
                            "url": "url",
                            "width": null
                          },
                          "timestamp_at": "timestamp_at",
                          "title": "title",
                          "url": "url"
                        }
                      ],
                      "external_message": {
                        "object": "email_message",
                        "clicked_at": "clicked_at",
                        "from_address": "from_address",
                        "id": "id",
                        "opened_at": "opened_at",
                        "status": "received",
                        "subject": "subject",
                        "to_address": "to_address"
                      },
                      "gifs": [
                        {
                          "height": 1,
                          "original_url": "original_url",
                          "preview_url": "preview_url",
                          "slug": "slug",
                          "title": "title",
                          "url": "url",
                          "width": 1
                        },
                        {
                          "height": 1,
                          "original_url": "original_url",
                          "preview_url": "preview_url",
                          "slug": "slug",
                          "title": "title",
                          "url": "url",
                          "width": 1
                        }
                      ],
                      "id": "id",
                      "link_previews": [
                        {
                          "description": "description",
                          "favicon_url": "favicon_url",
                          "footer": {
                            "description": null,
                            "icon_url": "icon_url",
                            "title": "title"
                          },
                          "image_url": "image_url",
                          "processing": true,
                          "title": "title",
                          "url": "url"
                        },
                        {
                          "description": "description",
                          "favicon_url": "favicon_url",
                          "footer": {
                            "description": null,
                            "icon_url": "icon_url",
                            "title": "title"
                          },
                          "image_url": "image_url",
                          "processing": true,
                          "title": "title",
                          "url": "url"
                        }
                      ],
                      "mentioned_user_ids": [
                        "mentioned_user_ids",
                        "mentioned_user_ids"
                      ],
                      "message_type": "regular",
                      "pinned": true,
                      "plain_content": "plain_content",
                      "poll": {
                        "options": [
                          {
                            "id": "id",
                            "text": "text",
                            "vote_count": 1,
                            "voted": true
                          },
                          {
                            "id": "id",
                            "text": "text",
                            "vote_count": 1,
                            "voted": true
                          }
                        ]
                      },
                      "reaction_counts": [
                        {
                          "kind": "like",
                          "reacted": true,
                          "total_score": 1,
                          "user_count": 1,
                          "value": "value"
                        },
                        {
                          "kind": "like",
                          "reacted": true,
                          "total_score": 1,
                          "user_count": 1,
                          "value": "value"
                        }
                      ],
                      "reply_count": 1,
                      "replying_to_message": {
                        "attachments": [],
                        "author": null,
                        "author_is_team_member": true,
                        "author_user_id": "author_user_id",
                        "automation": null,
                        "channel_id": "channel_id",
                        "content": "content",
                        "created_at": "created_at",
                        "custom_author": null,
                        "deleted_at": "deleted_at",
                        "edited": true,
                        "embeds": [],
                        "external_message": null,
                        "gifs": [],
                        "id": "id",
                        "link_previews": [],
                        "mentioned_user_ids": [
                          "mentioned_user_ids",
                          "mentioned_user_ids"
                        ],
                        "message_type": "regular",
                        "pinned": true,
                        "plain_content": "plain_content",
                        "poll": null,
                        "reaction_counts": [],
                        "reply_count": 1,
                        "replying_to_message": null,
                        "replying_to_message_id": "replying_to_message_id",
                        "replying_to_user_id": "replying_to_user_id",
                        "updated_at": "updated_at",
                        "view_count": 1
                      },
                      "replying_to_message_id": "replying_to_message_id",
                      "replying_to_user_id": "replying_to_user_id",
                      "updated_at": "updated_at",
                      "view_count": 1
                    },
                    "migrating_from": "migrating_from",
                    "owner": {
                      "badges": [
                        {
                          "type": "whop_team"
                        },
                        {
                          "type": "whop_team"
                        }
                      ],
                      "id": "id",
                      "name": "name",
                      "profile_picture": {
                        "url": "url"
                      },
                      "username": "username"
                    },
                    "owner_email": "owner_email",
                    "owner_phone": "owner_phone",
                    "revenue_band": "revenue_band",
                    "setup_steps": [
                      {
                        "action": "kyc",
                        "status": "incomplete"
                      },
                      {
                        "action": "kyc",
                        "status": "incomplete"
                      }
                    ],
                    "signed_up_at": "signed_up_at",
                    "website": "website"
                  },
                  "max_redemptions": 1,
                  "member_id": "member_id",
                  "message": "message",
                  "name": "name",
                  "partner": {
                    "badges": [
                      {
                        "type": "whop_team"
                      },
                      {
                        "type": "whop_team"
                      }
                    ],
                    "id": "id",
                    "name": "name",
                    "profile_picture": {
                      "url": "url"
                    },
                    "username": "username"
                  },
                  "referring_account": {
                    "id": "id",
                    "title": "title"
                  },
                  "request_type": "manual",
                  "rewards": [
                    {
                      "bot_qualification_type": "sales",
                      "id": "id",
                      "qualification_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "recipient": "business",
                      "recipient_id": "recipient_id",
                      "reward_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      }
                    },
                    {
                      "bot_qualification_type": "sales",
                      "id": "id",
                      "qualification_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      },
                      "recipient": "business",
                      "recipient_id": "recipient_id",
                      "reward_amount": {
                        "amount": "amount",
                        "currency": "currency",
                        "decimals": 1,
                        "display_decimals": 1
                      }
                    }
                  ],
                  "status": "not_started",
                  "status_reason": "expired",
                  "updated_at": "updated_at",
                  "user": {
                    "badges": [
                      {
                        "type": "whop_team"
                      },
                      {
                        "type": "whop_team"
                      }
                    ],
                    "id": "id",
                    "name": "name",
                    "profile_picture": {
                      "url": "url"
                    },
                    "username": "username"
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
        let expectedResponse = PartnerReferralRequest(
            account: Nullable<StorefrontAccount>.value(StorefrontAccount(
                bannerImageUrl: Nullable<String>.value("banner_image_url"),
                id: "id",
                logoUrl: Nullable<String>.value("logo_url"),
                route: "route",
                title: "title"
            )),
            authorizedUserId: Nullable<String>.value("authorized_user_id"),
            code: Nullable<String>.value("code"),
            createdAt: "created_at",
            expiresAt: Nullable<String>.value("expires_at"),
            id: "id",
            lead: Nullable<PartnerReferralRequestLead>.value(PartnerReferralRequestLead(
                businessType: Nullable<String>.value("business_type"),
                country: Nullable<String>.value("country"),
                industryType: Nullable<IndustryTypeReference>.value(IndustryTypeReference(
                    businessType: BusinessTypeReference(
                        id: "id",
                        name: "name"
                    ),
                    id: "id",
                    name: "name"
                )),
                lastMessage: Optional(Nullable<ChatMessage>.value(ChatMessage(
                    attachments: [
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
                            multipartUploadUrls: Optional(Nullable<[FileMultipartUrl]>.value([])),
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
                            multipartUploadUrls: Optional(Nullable<[FileMultipartUrl]>.value([])),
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
                    author: Nullable<UserSummary>.value(UserSummary(
                        badges: [
                            UserBadge(
                                type: UserBadgeType.whopTeam
                            ),
                            UserBadge(
                                type: UserBadgeType.whopTeam
                            )
                        ],
                        id: "id",
                        name: Nullable<String>.value("name"),
                        profilePicture: UserProfilePicture(
                            url: "url"
                        ),
                        username: "username"
                    )),
                    authorIsTeamMember: true,
                    authorUserId: Nullable<String>.value("author_user_id"),
                    automation: Nullable<MessageAutomation>.value(MessageAutomation(
                        id: "id",
                        name: "name"
                    )),
                    channelId: "channel_id",
                    content: Nullable<String>.value("content"),
                    createdAt: "created_at",
                    customAuthor: Nullable<MessageCustomAuthor>.value(MessageCustomAuthor(
                        displayName: Nullable<String>.value("display_name"),
                        profilePicture: Nullable<File>.value(File(
                            blurhash: .null,
                            contentType: .null,
                            createdAt: "created_at",
                            durationSeconds: .null,
                            filename: .null,
                            height: .null,
                            id: "id",
                            object: "object",
                            optimizedUrl: .null,
                            removedByModeration: true,
                            size: .null,
                            uploadStatus: FileUploadStatus.pending,
                            url: .null,
                            visibility: FileVisibility.public,
                            waveformUrl: .null,
                            width: .null
                        ))
                    )),
                    deletedAt: Nullable<String>.value("deleted_at"),
                    edited: true,
                    embeds: [
                        Embed(
                            color: Nullable<Int>.value(1),
                            description: Nullable<String>.value("description"),
                            fields: [
                                EmbedField(
                                    inline: true,
                                    name: "name",
                                    value: "value"
                                ),
                                EmbedField(
                                    inline: true,
                                    name: "name",
                                    value: "value"
                                )
                            ],
                            footer: Nullable<EmbedFooter>.value(EmbedFooter(
                                icon: .null,
                                text: "text"
                            )),
                            image: Nullable<EmbedImage>.value(EmbedImage(
                                blurhash: .null,
                                height: .null,
                                url: "url",
                                width: .null
                            )),
                            thumbnail: Nullable<EmbedImage>.value(EmbedImage(
                                blurhash: .null,
                                height: .null,
                                url: "url",
                                width: .null
                            )),
                            timestampAt: Nullable<String>.value("timestamp_at"),
                            title: Nullable<String>.value("title"),
                            url: Nullable<String>.value("url")
                        ),
                        Embed(
                            color: Nullable<Int>.value(1),
                            description: Nullable<String>.value("description"),
                            fields: [
                                EmbedField(
                                    inline: true,
                                    name: "name",
                                    value: "value"
                                ),
                                EmbedField(
                                    inline: true,
                                    name: "name",
                                    value: "value"
                                )
                            ],
                            footer: Nullable<EmbedFooter>.value(EmbedFooter(
                                icon: .null,
                                text: "text"
                            )),
                            image: Nullable<EmbedImage>.value(EmbedImage(
                                blurhash: .null,
                                height: .null,
                                url: "url",
                                width: .null
                            )),
                            thumbnail: Nullable<EmbedImage>.value(EmbedImage(
                                blurhash: .null,
                                height: .null,
                                url: "url",
                                width: .null
                            )),
                            timestampAt: Nullable<String>.value("timestamp_at"),
                            title: Nullable<String>.value("title"),
                            url: Nullable<String>.value("url")
                        )
                    ],
                    externalMessage: Nullable<ExternalMessage>.value(ExternalMessage.emailMessage(
                        .init(
                            clickedAt: Nullable<String>.value("clicked_at"),
                            fromAddress: Nullable<String>.value("from_address"),
                            id: "id",
                            openedAt: Nullable<String>.value("opened_at"),
                            status: ExternalMessageEmailStatus.received,
                            subject: Nullable<String>.value("subject"),
                            toAddress: Nullable<String>.value("to_address"),
                            additionalProperties: [
                                "object": JSONValue.string("email_message")
                            ]
                        )
                    )),
                    gifs: [
                        Gif(
                            height: 1,
                            originalUrl: "original_url",
                            previewUrl: "preview_url",
                            slug: "slug",
                            title: "title",
                            url: "url",
                            width: 1
                        ),
                        Gif(
                            height: 1,
                            originalUrl: "original_url",
                            previewUrl: "preview_url",
                            slug: "slug",
                            title: "title",
                            url: "url",
                            width: 1
                        )
                    ],
                    id: "id",
                    linkPreviews: [
                        MessageLinkPreview(
                            description: Nullable<String>.value("description"),
                            faviconUrl: Nullable<String>.value("favicon_url"),
                            footer: Nullable<MessageLinkFooter>.value(MessageLinkFooter(
                                description: .null,
                                iconUrl: "icon_url",
                                title: "title"
                            )),
                            imageUrl: Nullable<String>.value("image_url"),
                            processing: true,
                            title: Nullable<String>.value("title"),
                            url: "url"
                        ),
                        MessageLinkPreview(
                            description: Nullable<String>.value("description"),
                            faviconUrl: Nullable<String>.value("favicon_url"),
                            footer: Nullable<MessageLinkFooter>.value(MessageLinkFooter(
                                description: .null,
                                iconUrl: "icon_url",
                                title: "title"
                            )),
                            imageUrl: Nullable<String>.value("image_url"),
                            processing: true,
                            title: Nullable<String>.value("title"),
                            url: "url"
                        )
                    ],
                    mentionedUserIds: [
                        "mentioned_user_ids",
                        "mentioned_user_ids"
                    ],
                    messageType: ChatMessageMessageType.regular,
                    pinned: true,
                    plainContent: Nullable<String>.value("plain_content"),
                    poll: Nullable<ChatMessagePoll>.value(ChatMessagePoll(
                        options: [
                            ChatMessagePollOption(
                                id: "id",
                                text: "text",
                                voteCount: 1,
                                voted: true
                            ),
                            ChatMessagePollOption(
                                id: "id",
                                text: "text",
                                voteCount: 1,
                                voted: true
                            )
                        ]
                    )),
                    reactionCounts: [
                        MessageReactionCount(
                            kind: MessageReactionCountKind.like,
                            reacted: true,
                            totalScore: 1,
                            userCount: 1,
                            value: Nullable<String>.value("value")
                        ),
                        MessageReactionCount(
                            kind: MessageReactionCountKind.like,
                            reacted: true,
                            totalScore: 1,
                            userCount: 1,
                            value: Nullable<String>.value("value")
                        )
                    ],
                    replyCount: 1,
                    replyingToMessage: Optional(Nullable<ChatMessage>.value(ChatMessage(
                        attachments: [],
                        author: .null,
                        authorIsTeamMember: true,
                        authorUserId: Nullable<String>.value("author_user_id"),
                        automation: .null,
                        channelId: "channel_id",
                        content: Nullable<String>.value("content"),
                        createdAt: "created_at",
                        customAuthor: .null,
                        deletedAt: Nullable<String>.value("deleted_at"),
                        edited: true,
                        embeds: [],
                        externalMessage: .null,
                        gifs: [],
                        id: "id",
                        linkPreviews: [],
                        mentionedUserIds: [
                            "mentioned_user_ids",
                            "mentioned_user_ids"
                        ],
                        messageType: ChatMessageMessageType.regular,
                        pinned: true,
                        plainContent: Nullable<String>.value("plain_content"),
                        poll: .null,
                        reactionCounts: [],
                        replyCount: 1,
                        replyingToMessage: Optional(.null),
                        replyingToMessageId: Nullable<String>.value("replying_to_message_id"),
                        replyingToUserId: Nullable<String>.value("replying_to_user_id"),
                        updatedAt: "updated_at",
                        viewCount: Nullable<Int>.value(1)
                    ))),
                    replyingToMessageId: Nullable<String>.value("replying_to_message_id"),
                    replyingToUserId: Nullable<String>.value("replying_to_user_id"),
                    updatedAt: "updated_at",
                    viewCount: Nullable<Int>.value(1)
                ))),
                migratingFrom: Nullable<String>.value("migrating_from"),
                owner: UserSummary(
                    badges: [
                        UserBadge(
                            type: UserBadgeType.whopTeam
                        ),
                        UserBadge(
                            type: UserBadgeType.whopTeam
                        )
                    ],
                    id: "id",
                    name: Nullable<String>.value("name"),
                    profilePicture: UserProfilePicture(
                        url: "url"
                    ),
                    username: "username"
                ),
                ownerEmail: Nullable<String>.value("owner_email"),
                ownerPhone: Nullable<String>.value("owner_phone"),
                revenueBand: Nullable<String>.value("revenue_band"),
                setupSteps: [
                    PartnerReferralRequestLeadSetupStep(
                        action: PartnerReferralRequestLeadSetupStepAction.kyc,
                        status: PartnerReferralRequestLeadSetupStepStatus.incomplete
                    ),
                    PartnerReferralRequestLeadSetupStep(
                        action: PartnerReferralRequestLeadSetupStepAction.kyc,
                        status: PartnerReferralRequestLeadSetupStepStatus.incomplete
                    )
                ],
                signedUpAt: "signed_up_at",
                website: Nullable<String>.value("website")
            )),
            maxRedemptions: Nullable<Int>.value(1),
            memberId: Nullable<String>.value("member_id"),
            message: Nullable<String>.value("message"),
            name: Nullable<String>.value("name"),
            partner: UserSummary(
                badges: [
                    UserBadge(
                        type: UserBadgeType.whopTeam
                    ),
                    UserBadge(
                        type: UserBadgeType.whopTeam
                    )
                ],
                id: "id",
                name: Nullable<String>.value("name"),
                profilePicture: UserProfilePicture(
                    url: "url"
                ),
                username: "username"
            ),
            referringAccount: Nullable<AccountSummary>.value(AccountSummary(
                id: "id",
                title: "title"
            )),
            requestType: PartnerReferralRequestRequestType.manual,
            rewards: [
                PartnerReferralReward(
                    botQualificationType: Nullable<PartnerReferralRewardBotQualificationType>.value(PartnerReferralRewardBotQualificationType.sales),
                    id: "id",
                    qualificationAmount: Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    ),
                    recipient: Nullable<PartnerReferralRewardRecipient>.value(PartnerReferralRewardRecipient.business),
                    recipientId: Nullable<String>.value("recipient_id"),
                    rewardAmount: Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    )
                ),
                PartnerReferralReward(
                    botQualificationType: Nullable<PartnerReferralRewardBotQualificationType>.value(PartnerReferralRewardBotQualificationType.sales),
                    id: "id",
                    qualificationAmount: Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    ),
                    recipient: Nullable<PartnerReferralRewardRecipient>.value(PartnerReferralRewardRecipient.business),
                    recipientId: Nullable<String>.value("recipient_id"),
                    rewardAmount: Money(
                        amount: "amount",
                        currency: "currency",
                        decimals: 1,
                        displayDecimals: 1
                    )
                )
            ],
            status: Nullable<PartnerReferralRequestStatus>.value(PartnerReferralRequestStatus.notStarted),
            statusReason: Nullable<PartnerReferralRequestStatusReason>.value(PartnerReferralRequestStatusReason.expired),
            updatedAt: "updated_at",
            user: Nullable<UserSummary>.value(UserSummary(
                badges: [
                    UserBadge(
                        type: UserBadgeType.whopTeam
                    ),
                    UserBadge(
                        type: UserBadgeType.whopTeam
                    )
                ],
                id: "id",
                name: Nullable<String>.value("name"),
                profilePicture: UserProfilePicture(
                    url: "url"
                ),
                username: "username"
            ))
        )
        let response = try await client.partnerReferralRequests.decline(
            id: "id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }
}
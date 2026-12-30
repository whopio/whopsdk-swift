import Foundation
import Testing
import WhopSDK

@Suite("MessagesClient Wire Tests") struct MessagesClientWireTests {
    @Test func list1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "data": [
                    {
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
        let expectedResponse = ListMessagesResponse(
            data: [
                ChatMessage(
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
                )
            ],
            pageInfo: ListMessagesResponsePageInfo(
                endCursor: Nullable<String>.value("end_cursor"),
                hasNextPage: false,
                hasPreviousPage: false,
                startCursor: Nullable<String>.value("WyJjdXJzb3IiLDFd")
            )
        )
        let response = try await client.messages.list(
            channelId: "channel_id",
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
                            "icon": {
                              "blurhash": "blurhash",
                              "height": 1,
                              "url": "url",
                              "width": 1
                            },
                            "text": "text"
                          },
                          "image": {
                            "blurhash": "blurhash",
                            "height": 1,
                            "url": "url",
                            "width": 1
                          },
                          "thumbnail": {
                            "blurhash": "blurhash",
                            "height": 1,
                            "url": "url",
                            "width": 1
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
                            "icon": {
                              "blurhash": "blurhash",
                              "height": 1,
                              "url": "url",
                              "width": 1
                            },
                            "text": "text"
                          },
                          "image": {
                            "blurhash": "blurhash",
                            "height": 1,
                            "url": "url",
                            "width": 1
                          },
                          "thumbnail": {
                            "blurhash": "blurhash",
                            "height": 1,
                            "url": "url",
                            "width": 1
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
                            "description": "description",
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
                            "description": "description",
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
                          "author_user_id": null,
                          "automation": null,
                          "channel_id": "channel_id",
                          "content": null,
                          "created_at": "created_at",
                          "custom_author": null,
                          "deleted_at": null,
                          "edited": true,
                          "embeds": [],
                          "external_message": null,
                          "gifs": [],
                          "id": "id",
                          "link_previews": [],
                          "mentioned_user_ids": [],
                          "message_type": "regular",
                          "pinned": true,
                          "plain_content": null,
                          "poll": null,
                          "reaction_counts": [],
                          "reply_count": 1,
                          "replying_to_message_id": null,
                          "replying_to_user_id": null,
                          "updated_at": "updated_at",
                          "view_count": null
                        },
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
                    {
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
                            "icon": {
                              "blurhash": "blurhash",
                              "height": 1,
                              "url": "url",
                              "width": 1
                            },
                            "text": "text"
                          },
                          "image": {
                            "blurhash": "blurhash",
                            "height": 1,
                            "url": "url",
                            "width": 1
                          },
                          "thumbnail": {
                            "blurhash": "blurhash",
                            "height": 1,
                            "url": "url",
                            "width": 1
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
                            "icon": {
                              "blurhash": "blurhash",
                              "height": 1,
                              "url": "url",
                              "width": 1
                            },
                            "text": "text"
                          },
                          "image": {
                            "blurhash": "blurhash",
                            "height": 1,
                            "url": "url",
                            "width": 1
                          },
                          "thumbnail": {
                            "blurhash": "blurhash",
                            "height": 1,
                            "url": "url",
                            "width": 1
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
                            "description": "description",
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
                            "description": "description",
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
                          "author_user_id": null,
                          "automation": null,
                          "channel_id": "channel_id",
                          "content": null,
                          "created_at": "created_at",
                          "custom_author": null,
                          "deleted_at": null,
                          "edited": true,
                          "embeds": [],
                          "external_message": null,
                          "gifs": [],
                          "id": "id",
                          "link_previews": [],
                          "mentioned_user_ids": [],
                          "message_type": "regular",
                          "pinned": true,
                          "plain_content": null,
                          "poll": null,
                          "reaction_counts": [],
                          "reply_count": 1,
                          "replying_to_message_id": null,
                          "replying_to_user_id": null,
                          "updated_at": "updated_at",
                          "view_count": null
                        },
                        "replying_to_message_id": "replying_to_message_id",
                        "replying_to_user_id": "replying_to_user_id",
                        "updated_at": "updated_at",
                        "view_count": 1
                      },
                      "replying_to_message_id": "replying_to_message_id",
                      "replying_to_user_id": "replying_to_user_id",
                      "updated_at": "updated_at",
                      "view_count": 1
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
        let expectedResponse = ListMessagesResponse(
            data: [
                ChatMessage(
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
                                icon: Nullable<EmbedImage>.value(EmbedImage(
                                    blurhash: Nullable<String>.value("blurhash"),
                                    height: Nullable<Int>.value(1),
                                    url: "url",
                                    width: Nullable<Int>.value(1)
                                )),
                                text: "text"
                            )),
                            image: Nullable<EmbedImage>.value(EmbedImage(
                                blurhash: Nullable<String>.value("blurhash"),
                                height: Nullable<Int>.value(1),
                                url: "url",
                                width: Nullable<Int>.value(1)
                            )),
                            thumbnail: Nullable<EmbedImage>.value(EmbedImage(
                                blurhash: Nullable<String>.value("blurhash"),
                                height: Nullable<Int>.value(1),
                                url: "url",
                                width: Nullable<Int>.value(1)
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
                                icon: Nullable<EmbedImage>.value(EmbedImage(
                                    blurhash: Nullable<String>.value("blurhash"),
                                    height: Nullable<Int>.value(1),
                                    url: "url",
                                    width: Nullable<Int>.value(1)
                                )),
                                text: "text"
                            )),
                            image: Nullable<EmbedImage>.value(EmbedImage(
                                blurhash: Nullable<String>.value("blurhash"),
                                height: Nullable<Int>.value(1),
                                url: "url",
                                width: Nullable<Int>.value(1)
                            )),
                            thumbnail: Nullable<EmbedImage>.value(EmbedImage(
                                blurhash: Nullable<String>.value("blurhash"),
                                height: Nullable<Int>.value(1),
                                url: "url",
                                width: Nullable<Int>.value(1)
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
                                description: Nullable<String>.value("description"),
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
                                description: Nullable<String>.value("description"),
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
                            authorUserId: .null,
                            automation: .null,
                            channelId: "channel_id",
                            content: .null,
                            createdAt: "created_at",
                            customAuthor: .null,
                            deletedAt: .null,
                            edited: true,
                            embeds: [],
                            externalMessage: .null,
                            gifs: [],
                            id: "id",
                            linkPreviews: [],
                            mentionedUserIds: [],
                            messageType: ChatMessageMessageType.regular,
                            pinned: true,
                            plainContent: .null,
                            poll: .null,
                            reactionCounts: [],
                            replyCount: 1,
                            replyingToMessageId: .null,
                            replyingToUserId: .null,
                            updatedAt: "updated_at",
                            viewCount: .null
                        ))),
                        replyingToMessageId: Nullable<String>.value("replying_to_message_id"),
                        replyingToUserId: Nullable<String>.value("replying_to_user_id"),
                        updatedAt: "updated_at",
                        viewCount: Nullable<Int>.value(1)
                    ))),
                    replyingToMessageId: Nullable<String>.value("replying_to_message_id"),
                    replyingToUserId: Nullable<String>.value("replying_to_user_id"),
                    updatedAt: "updated_at",
                    viewCount: Nullable<Int>.value(1)
                ),
                ChatMessage(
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
                                icon: Nullable<EmbedImage>.value(EmbedImage(
                                    blurhash: Nullable<String>.value("blurhash"),
                                    height: Nullable<Int>.value(1),
                                    url: "url",
                                    width: Nullable<Int>.value(1)
                                )),
                                text: "text"
                            )),
                            image: Nullable<EmbedImage>.value(EmbedImage(
                                blurhash: Nullable<String>.value("blurhash"),
                                height: Nullable<Int>.value(1),
                                url: "url",
                                width: Nullable<Int>.value(1)
                            )),
                            thumbnail: Nullable<EmbedImage>.value(EmbedImage(
                                blurhash: Nullable<String>.value("blurhash"),
                                height: Nullable<Int>.value(1),
                                url: "url",
                                width: Nullable<Int>.value(1)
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
                                icon: Nullable<EmbedImage>.value(EmbedImage(
                                    blurhash: Nullable<String>.value("blurhash"),
                                    height: Nullable<Int>.value(1),
                                    url: "url",
                                    width: Nullable<Int>.value(1)
                                )),
                                text: "text"
                            )),
                            image: Nullable<EmbedImage>.value(EmbedImage(
                                blurhash: Nullable<String>.value("blurhash"),
                                height: Nullable<Int>.value(1),
                                url: "url",
                                width: Nullable<Int>.value(1)
                            )),
                            thumbnail: Nullable<EmbedImage>.value(EmbedImage(
                                blurhash: Nullable<String>.value("blurhash"),
                                height: Nullable<Int>.value(1),
                                url: "url",
                                width: Nullable<Int>.value(1)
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
                                description: Nullable<String>.value("description"),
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
                                description: Nullable<String>.value("description"),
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
                            authorUserId: .null,
                            automation: .null,
                            channelId: "channel_id",
                            content: .null,
                            createdAt: "created_at",
                            customAuthor: .null,
                            deletedAt: .null,
                            edited: true,
                            embeds: [],
                            externalMessage: .null,
                            gifs: [],
                            id: "id",
                            linkPreviews: [],
                            mentionedUserIds: [],
                            messageType: ChatMessageMessageType.regular,
                            pinned: true,
                            plainContent: .null,
                            poll: .null,
                            reactionCounts: [],
                            replyCount: 1,
                            replyingToMessageId: .null,
                            replyingToUserId: .null,
                            updatedAt: "updated_at",
                            viewCount: .null
                        ))),
                        replyingToMessageId: Nullable<String>.value("replying_to_message_id"),
                        replyingToUserId: Nullable<String>.value("replying_to_user_id"),
                        updatedAt: "updated_at",
                        viewCount: Nullable<Int>.value(1)
                    ))),
                    replyingToMessageId: Nullable<String>.value("replying_to_message_id"),
                    replyingToUserId: Nullable<String>.value("replying_to_user_id"),
                    updatedAt: "updated_at",
                    viewCount: Nullable<Int>.value(1)
                )
            ],
            pageInfo: ListMessagesResponsePageInfo(
                endCursor: Nullable<String>.value("end_cursor"),
                hasNextPage: true,
                hasPreviousPage: true,
                startCursor: Nullable<String>.value("start_cursor")
            )
        )
        let response = try await client.messages.list(
            channelId: "channel_id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func create1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "attachments": [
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
                    "display_name": "display_name",
                    "profile_picture": {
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
                  },
                  "deleted_at": "deleted_at",
                  "edited": false,
                  "embeds": [
                    {
                      "color": 1,
                      "description": "description",
                      "fields": [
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
                    "clicked_at": "clicked_at",
                    "from_address": "from_address",
                    "id": "id",
                    "opened_at": "opened_at",
                    "status": "received",
                    "subject": "subject",
                    "to_address": "to_address",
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
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = ChatMessage(
            attachments: [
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
                displayName: Nullable<String>.value("display_name"),
                profilePicture: Nullable<File>.value(File(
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
                ))
            )),
            deletedAt: Nullable<String>.value("deleted_at"),
            edited: false,
            embeds: [
                Embed(
                    color: Nullable<Int>.value(1),
                    description: Nullable<String>.value("description"),
                    fields: [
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
                )
            ],
            id: "post_xxxxxxxxxxxxxxxxxxxxxx",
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
        )
        let response = try await client.messages.create(
            request: .init(
                channelId: "feed_xxxxxxxxxxxxxxxxxxxxxx",
                content: "Your **ceramic coating** is booked for Tuesday."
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
                        "icon": {
                          "blurhash": "blurhash",
                          "height": 1,
                          "url": "url",
                          "width": 1
                        },
                        "text": "text"
                      },
                      "image": {
                        "blurhash": "blurhash",
                        "height": 1,
                        "url": "url",
                        "width": 1
                      },
                      "thumbnail": {
                        "blurhash": "blurhash",
                        "height": 1,
                        "url": "url",
                        "width": 1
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
                        "icon": {
                          "blurhash": "blurhash",
                          "height": 1,
                          "url": "url",
                          "width": 1
                        },
                        "text": "text"
                      },
                      "image": {
                        "blurhash": "blurhash",
                        "height": 1,
                        "url": "url",
                        "width": 1
                      },
                      "thumbnail": {
                        "blurhash": "blurhash",
                        "height": 1,
                        "url": "url",
                        "width": 1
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
                        "description": "description",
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
                        "description": "description",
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
                          "icon": {
                            "blurhash": null,
                            "height": null,
                            "url": "url",
                            "width": null
                          },
                          "text": "text"
                        },
                        "image": {
                          "blurhash": "blurhash",
                          "height": 1,
                          "url": "url",
                          "width": 1
                        },
                        "thumbnail": {
                          "blurhash": "blurhash",
                          "height": 1,
                          "url": "url",
                          "width": 1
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
                          "icon": {
                            "blurhash": null,
                            "height": null,
                            "url": "url",
                            "width": null
                          },
                          "text": "text"
                        },
                        "image": {
                          "blurhash": "blurhash",
                          "height": 1,
                          "url": "url",
                          "width": 1
                        },
                        "thumbnail": {
                          "blurhash": "blurhash",
                          "height": 1,
                          "url": "url",
                          "width": 1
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
                          "description": "description",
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
                          "description": "description",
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
                      "author_user_id": null,
                      "automation": null,
                      "channel_id": "channel_id",
                      "content": null,
                      "created_at": "created_at",
                      "custom_author": null,
                      "deleted_at": null,
                      "edited": true,
                      "embeds": [],
                      "external_message": null,
                      "gifs": [],
                      "id": "id",
                      "link_previews": [],
                      "mentioned_user_ids": [],
                      "message_type": "regular",
                      "pinned": true,
                      "plain_content": null,
                      "poll": null,
                      "reaction_counts": [],
                      "reply_count": 1,
                      "replying_to_message_id": null,
                      "replying_to_user_id": null,
                      "updated_at": "updated_at",
                      "view_count": null
                    },
                    "replying_to_message_id": "replying_to_message_id",
                    "replying_to_user_id": "replying_to_user_id",
                    "updated_at": "updated_at",
                    "view_count": 1
                  },
                  "replying_to_message_id": "replying_to_message_id",
                  "replying_to_user_id": "replying_to_user_id",
                  "updated_at": "updated_at",
                  "view_count": 1
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = ChatMessage(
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
                        icon: Nullable<EmbedImage>.value(EmbedImage(
                            blurhash: Nullable<String>.value("blurhash"),
                            height: Nullable<Int>.value(1),
                            url: "url",
                            width: Nullable<Int>.value(1)
                        )),
                        text: "text"
                    )),
                    image: Nullable<EmbedImage>.value(EmbedImage(
                        blurhash: Nullable<String>.value("blurhash"),
                        height: Nullable<Int>.value(1),
                        url: "url",
                        width: Nullable<Int>.value(1)
                    )),
                    thumbnail: Nullable<EmbedImage>.value(EmbedImage(
                        blurhash: Nullable<String>.value("blurhash"),
                        height: Nullable<Int>.value(1),
                        url: "url",
                        width: Nullable<Int>.value(1)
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
                        icon: Nullable<EmbedImage>.value(EmbedImage(
                            blurhash: Nullable<String>.value("blurhash"),
                            height: Nullable<Int>.value(1),
                            url: "url",
                            width: Nullable<Int>.value(1)
                        )),
                        text: "text"
                    )),
                    image: Nullable<EmbedImage>.value(EmbedImage(
                        blurhash: Nullable<String>.value("blurhash"),
                        height: Nullable<Int>.value(1),
                        url: "url",
                        width: Nullable<Int>.value(1)
                    )),
                    thumbnail: Nullable<EmbedImage>.value(EmbedImage(
                        blurhash: Nullable<String>.value("blurhash"),
                        height: Nullable<Int>.value(1),
                        url: "url",
                        width: Nullable<Int>.value(1)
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
                        description: Nullable<String>.value("description"),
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
                        description: Nullable<String>.value("description"),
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
                            icon: Nullable<EmbedImage>.value(EmbedImage(
                                blurhash: .null,
                                height: .null,
                                url: "url",
                                width: .null
                            )),
                            text: "text"
                        )),
                        image: Nullable<EmbedImage>.value(EmbedImage(
                            blurhash: Nullable<String>.value("blurhash"),
                            height: Nullable<Int>.value(1),
                            url: "url",
                            width: Nullable<Int>.value(1)
                        )),
                        thumbnail: Nullable<EmbedImage>.value(EmbedImage(
                            blurhash: Nullable<String>.value("blurhash"),
                            height: Nullable<Int>.value(1),
                            url: "url",
                            width: Nullable<Int>.value(1)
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
                            icon: Nullable<EmbedImage>.value(EmbedImage(
                                blurhash: .null,
                                height: .null,
                                url: "url",
                                width: .null
                            )),
                            text: "text"
                        )),
                        image: Nullable<EmbedImage>.value(EmbedImage(
                            blurhash: Nullable<String>.value("blurhash"),
                            height: Nullable<Int>.value(1),
                            url: "url",
                            width: Nullable<Int>.value(1)
                        )),
                        thumbnail: Nullable<EmbedImage>.value(EmbedImage(
                            blurhash: Nullable<String>.value("blurhash"),
                            height: Nullable<Int>.value(1),
                            url: "url",
                            width: Nullable<Int>.value(1)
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
                            description: Nullable<String>.value("description"),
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
                            description: Nullable<String>.value("description"),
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
                    authorUserId: .null,
                    automation: .null,
                    channelId: "channel_id",
                    content: .null,
                    createdAt: "created_at",
                    customAuthor: .null,
                    deletedAt: .null,
                    edited: true,
                    embeds: [],
                    externalMessage: .null,
                    gifs: [],
                    id: "id",
                    linkPreviews: [],
                    mentionedUserIds: [],
                    messageType: ChatMessageMessageType.regular,
                    pinned: true,
                    plainContent: .null,
                    poll: .null,
                    reactionCounts: [],
                    replyCount: 1,
                    replyingToMessageId: .null,
                    replyingToUserId: .null,
                    updatedAt: "updated_at",
                    viewCount: .null
                ))),
                replyingToMessageId: Nullable<String>.value("replying_to_message_id"),
                replyingToUserId: Nullable<String>.value("replying_to_user_id"),
                updatedAt: "updated_at",
                viewCount: Nullable<Int>.value(1)
            ))),
            replyingToMessageId: Nullable<String>.value("replying_to_message_id"),
            replyingToUserId: Nullable<String>.value("replying_to_user_id"),
            updatedAt: "updated_at",
            viewCount: Nullable<Int>.value(1)
        )
        let response = try await client.messages.create(
            request: .init(
                channelId: "channel_id",
                content: "content"
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func search1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "data": [
                    {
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
        let expectedResponse = SearchMessagesResponse(
            data: [
                ChatMessage(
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
                )
            ],
            pageInfo: SearchMessagesResponsePageInfo(
                endCursor: Nullable<String>.value("end_cursor"),
                hasNextPage: false,
                hasPreviousPage: false,
                startCursor: Nullable<String>.value("WyJjdXJzb3IiLDFd")
            )
        )
        let response = try await client.messages.search(requestOptions: RequestOptions(additionalHeaders: stub.headers))
        try #require(response == expectedResponse)
    }

    @Test func search2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "data": [
                    {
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
                            "icon": {
                              "blurhash": "blurhash",
                              "height": 1,
                              "url": "url",
                              "width": 1
                            },
                            "text": "text"
                          },
                          "image": {
                            "blurhash": "blurhash",
                            "height": 1,
                            "url": "url",
                            "width": 1
                          },
                          "thumbnail": {
                            "blurhash": "blurhash",
                            "height": 1,
                            "url": "url",
                            "width": 1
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
                            "icon": {
                              "blurhash": "blurhash",
                              "height": 1,
                              "url": "url",
                              "width": 1
                            },
                            "text": "text"
                          },
                          "image": {
                            "blurhash": "blurhash",
                            "height": 1,
                            "url": "url",
                            "width": 1
                          },
                          "thumbnail": {
                            "blurhash": "blurhash",
                            "height": 1,
                            "url": "url",
                            "width": 1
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
                            "description": "description",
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
                            "description": "description",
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
                          "author_user_id": null,
                          "automation": null,
                          "channel_id": "channel_id",
                          "content": null,
                          "created_at": "created_at",
                          "custom_author": null,
                          "deleted_at": null,
                          "edited": true,
                          "embeds": [],
                          "external_message": null,
                          "gifs": [],
                          "id": "id",
                          "link_previews": [],
                          "mentioned_user_ids": [],
                          "message_type": "regular",
                          "pinned": true,
                          "plain_content": null,
                          "poll": null,
                          "reaction_counts": [],
                          "reply_count": 1,
                          "replying_to_message_id": null,
                          "replying_to_user_id": null,
                          "updated_at": "updated_at",
                          "view_count": null
                        },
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
                    {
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
                            "icon": {
                              "blurhash": "blurhash",
                              "height": 1,
                              "url": "url",
                              "width": 1
                            },
                            "text": "text"
                          },
                          "image": {
                            "blurhash": "blurhash",
                            "height": 1,
                            "url": "url",
                            "width": 1
                          },
                          "thumbnail": {
                            "blurhash": "blurhash",
                            "height": 1,
                            "url": "url",
                            "width": 1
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
                            "icon": {
                              "blurhash": "blurhash",
                              "height": 1,
                              "url": "url",
                              "width": 1
                            },
                            "text": "text"
                          },
                          "image": {
                            "blurhash": "blurhash",
                            "height": 1,
                            "url": "url",
                            "width": 1
                          },
                          "thumbnail": {
                            "blurhash": "blurhash",
                            "height": 1,
                            "url": "url",
                            "width": 1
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
                            "description": "description",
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
                            "description": "description",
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
                          "author_user_id": null,
                          "automation": null,
                          "channel_id": "channel_id",
                          "content": null,
                          "created_at": "created_at",
                          "custom_author": null,
                          "deleted_at": null,
                          "edited": true,
                          "embeds": [],
                          "external_message": null,
                          "gifs": [],
                          "id": "id",
                          "link_previews": [],
                          "mentioned_user_ids": [],
                          "message_type": "regular",
                          "pinned": true,
                          "plain_content": null,
                          "poll": null,
                          "reaction_counts": [],
                          "reply_count": 1,
                          "replying_to_message_id": null,
                          "replying_to_user_id": null,
                          "updated_at": "updated_at",
                          "view_count": null
                        },
                        "replying_to_message_id": "replying_to_message_id",
                        "replying_to_user_id": "replying_to_user_id",
                        "updated_at": "updated_at",
                        "view_count": 1
                      },
                      "replying_to_message_id": "replying_to_message_id",
                      "replying_to_user_id": "replying_to_user_id",
                      "updated_at": "updated_at",
                      "view_count": 1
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
        let expectedResponse = SearchMessagesResponse(
            data: [
                ChatMessage(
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
                                icon: Nullable<EmbedImage>.value(EmbedImage(
                                    blurhash: Nullable<String>.value("blurhash"),
                                    height: Nullable<Int>.value(1),
                                    url: "url",
                                    width: Nullable<Int>.value(1)
                                )),
                                text: "text"
                            )),
                            image: Nullable<EmbedImage>.value(EmbedImage(
                                blurhash: Nullable<String>.value("blurhash"),
                                height: Nullable<Int>.value(1),
                                url: "url",
                                width: Nullable<Int>.value(1)
                            )),
                            thumbnail: Nullable<EmbedImage>.value(EmbedImage(
                                blurhash: Nullable<String>.value("blurhash"),
                                height: Nullable<Int>.value(1),
                                url: "url",
                                width: Nullable<Int>.value(1)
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
                                icon: Nullable<EmbedImage>.value(EmbedImage(
                                    blurhash: Nullable<String>.value("blurhash"),
                                    height: Nullable<Int>.value(1),
                                    url: "url",
                                    width: Nullable<Int>.value(1)
                                )),
                                text: "text"
                            )),
                            image: Nullable<EmbedImage>.value(EmbedImage(
                                blurhash: Nullable<String>.value("blurhash"),
                                height: Nullable<Int>.value(1),
                                url: "url",
                                width: Nullable<Int>.value(1)
                            )),
                            thumbnail: Nullable<EmbedImage>.value(EmbedImage(
                                blurhash: Nullable<String>.value("blurhash"),
                                height: Nullable<Int>.value(1),
                                url: "url",
                                width: Nullable<Int>.value(1)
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
                                description: Nullable<String>.value("description"),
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
                                description: Nullable<String>.value("description"),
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
                            authorUserId: .null,
                            automation: .null,
                            channelId: "channel_id",
                            content: .null,
                            createdAt: "created_at",
                            customAuthor: .null,
                            deletedAt: .null,
                            edited: true,
                            embeds: [],
                            externalMessage: .null,
                            gifs: [],
                            id: "id",
                            linkPreviews: [],
                            mentionedUserIds: [],
                            messageType: ChatMessageMessageType.regular,
                            pinned: true,
                            plainContent: .null,
                            poll: .null,
                            reactionCounts: [],
                            replyCount: 1,
                            replyingToMessageId: .null,
                            replyingToUserId: .null,
                            updatedAt: "updated_at",
                            viewCount: .null
                        ))),
                        replyingToMessageId: Nullable<String>.value("replying_to_message_id"),
                        replyingToUserId: Nullable<String>.value("replying_to_user_id"),
                        updatedAt: "updated_at",
                        viewCount: Nullable<Int>.value(1)
                    ))),
                    replyingToMessageId: Nullable<String>.value("replying_to_message_id"),
                    replyingToUserId: Nullable<String>.value("replying_to_user_id"),
                    updatedAt: "updated_at",
                    viewCount: Nullable<Int>.value(1)
                ),
                ChatMessage(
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
                                icon: Nullable<EmbedImage>.value(EmbedImage(
                                    blurhash: Nullable<String>.value("blurhash"),
                                    height: Nullable<Int>.value(1),
                                    url: "url",
                                    width: Nullable<Int>.value(1)
                                )),
                                text: "text"
                            )),
                            image: Nullable<EmbedImage>.value(EmbedImage(
                                blurhash: Nullable<String>.value("blurhash"),
                                height: Nullable<Int>.value(1),
                                url: "url",
                                width: Nullable<Int>.value(1)
                            )),
                            thumbnail: Nullable<EmbedImage>.value(EmbedImage(
                                blurhash: Nullable<String>.value("blurhash"),
                                height: Nullable<Int>.value(1),
                                url: "url",
                                width: Nullable<Int>.value(1)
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
                                icon: Nullable<EmbedImage>.value(EmbedImage(
                                    blurhash: Nullable<String>.value("blurhash"),
                                    height: Nullable<Int>.value(1),
                                    url: "url",
                                    width: Nullable<Int>.value(1)
                                )),
                                text: "text"
                            )),
                            image: Nullable<EmbedImage>.value(EmbedImage(
                                blurhash: Nullable<String>.value("blurhash"),
                                height: Nullable<Int>.value(1),
                                url: "url",
                                width: Nullable<Int>.value(1)
                            )),
                            thumbnail: Nullable<EmbedImage>.value(EmbedImage(
                                blurhash: Nullable<String>.value("blurhash"),
                                height: Nullable<Int>.value(1),
                                url: "url",
                                width: Nullable<Int>.value(1)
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
                                description: Nullable<String>.value("description"),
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
                                description: Nullable<String>.value("description"),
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
                            authorUserId: .null,
                            automation: .null,
                            channelId: "channel_id",
                            content: .null,
                            createdAt: "created_at",
                            customAuthor: .null,
                            deletedAt: .null,
                            edited: true,
                            embeds: [],
                            externalMessage: .null,
                            gifs: [],
                            id: "id",
                            linkPreviews: [],
                            mentionedUserIds: [],
                            messageType: ChatMessageMessageType.regular,
                            pinned: true,
                            plainContent: .null,
                            poll: .null,
                            reactionCounts: [],
                            replyCount: 1,
                            replyingToMessageId: .null,
                            replyingToUserId: .null,
                            updatedAt: "updated_at",
                            viewCount: .null
                        ))),
                        replyingToMessageId: Nullable<String>.value("replying_to_message_id"),
                        replyingToUserId: Nullable<String>.value("replying_to_user_id"),
                        updatedAt: "updated_at",
                        viewCount: Nullable<Int>.value(1)
                    ))),
                    replyingToMessageId: Nullable<String>.value("replying_to_message_id"),
                    replyingToUserId: Nullable<String>.value("replying_to_user_id"),
                    updatedAt: "updated_at",
                    viewCount: Nullable<Int>.value(1)
                )
            ],
            pageInfo: SearchMessagesResponsePageInfo(
                endCursor: Nullable<String>.value("end_cursor"),
                hasNextPage: true,
                hasPreviousPage: true,
                startCursor: Nullable<String>.value("start_cursor")
            )
        )
        let response = try await client.messages.search(requestOptions: RequestOptions(additionalHeaders: stub.headers))
        try #require(response == expectedResponse)
    }

    @Test func retrieve1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "attachments": [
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
                    "display_name": "display_name",
                    "profile_picture": {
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
                  },
                  "deleted_at": "deleted_at",
                  "edited": false,
                  "embeds": [
                    {
                      "color": 1,
                      "description": "description",
                      "fields": [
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
                    "clicked_at": "clicked_at",
                    "from_address": "from_address",
                    "id": "id",
                    "opened_at": "opened_at",
                    "status": "received",
                    "subject": "subject",
                    "to_address": "to_address",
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
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = ChatMessage(
            attachments: [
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
                displayName: Nullable<String>.value("display_name"),
                profilePicture: Nullable<File>.value(File(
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
                ))
            )),
            deletedAt: Nullable<String>.value("deleted_at"),
            edited: false,
            embeds: [
                Embed(
                    color: Nullable<Int>.value(1),
                    description: Nullable<String>.value("description"),
                    fields: [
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
                )
            ],
            id: "post_xxxxxxxxxxxxxxxxxxxxxx",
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
        )
        let response = try await client.messages.retrieve(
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
                        "icon": {
                          "blurhash": "blurhash",
                          "height": 1,
                          "url": "url",
                          "width": 1
                        },
                        "text": "text"
                      },
                      "image": {
                        "blurhash": "blurhash",
                        "height": 1,
                        "url": "url",
                        "width": 1
                      },
                      "thumbnail": {
                        "blurhash": "blurhash",
                        "height": 1,
                        "url": "url",
                        "width": 1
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
                        "icon": {
                          "blurhash": "blurhash",
                          "height": 1,
                          "url": "url",
                          "width": 1
                        },
                        "text": "text"
                      },
                      "image": {
                        "blurhash": "blurhash",
                        "height": 1,
                        "url": "url",
                        "width": 1
                      },
                      "thumbnail": {
                        "blurhash": "blurhash",
                        "height": 1,
                        "url": "url",
                        "width": 1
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
                        "description": "description",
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
                        "description": "description",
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
                          "icon": {
                            "blurhash": null,
                            "height": null,
                            "url": "url",
                            "width": null
                          },
                          "text": "text"
                        },
                        "image": {
                          "blurhash": "blurhash",
                          "height": 1,
                          "url": "url",
                          "width": 1
                        },
                        "thumbnail": {
                          "blurhash": "blurhash",
                          "height": 1,
                          "url": "url",
                          "width": 1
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
                          "icon": {
                            "blurhash": null,
                            "height": null,
                            "url": "url",
                            "width": null
                          },
                          "text": "text"
                        },
                        "image": {
                          "blurhash": "blurhash",
                          "height": 1,
                          "url": "url",
                          "width": 1
                        },
                        "thumbnail": {
                          "blurhash": "blurhash",
                          "height": 1,
                          "url": "url",
                          "width": 1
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
                          "description": "description",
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
                          "description": "description",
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
                      "author_user_id": null,
                      "automation": null,
                      "channel_id": "channel_id",
                      "content": null,
                      "created_at": "created_at",
                      "custom_author": null,
                      "deleted_at": null,
                      "edited": true,
                      "embeds": [],
                      "external_message": null,
                      "gifs": [],
                      "id": "id",
                      "link_previews": [],
                      "mentioned_user_ids": [],
                      "message_type": "regular",
                      "pinned": true,
                      "plain_content": null,
                      "poll": null,
                      "reaction_counts": [],
                      "reply_count": 1,
                      "replying_to_message_id": null,
                      "replying_to_user_id": null,
                      "updated_at": "updated_at",
                      "view_count": null
                    },
                    "replying_to_message_id": "replying_to_message_id",
                    "replying_to_user_id": "replying_to_user_id",
                    "updated_at": "updated_at",
                    "view_count": 1
                  },
                  "replying_to_message_id": "replying_to_message_id",
                  "replying_to_user_id": "replying_to_user_id",
                  "updated_at": "updated_at",
                  "view_count": 1
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = ChatMessage(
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
                        icon: Nullable<EmbedImage>.value(EmbedImage(
                            blurhash: Nullable<String>.value("blurhash"),
                            height: Nullable<Int>.value(1),
                            url: "url",
                            width: Nullable<Int>.value(1)
                        )),
                        text: "text"
                    )),
                    image: Nullable<EmbedImage>.value(EmbedImage(
                        blurhash: Nullable<String>.value("blurhash"),
                        height: Nullable<Int>.value(1),
                        url: "url",
                        width: Nullable<Int>.value(1)
                    )),
                    thumbnail: Nullable<EmbedImage>.value(EmbedImage(
                        blurhash: Nullable<String>.value("blurhash"),
                        height: Nullable<Int>.value(1),
                        url: "url",
                        width: Nullable<Int>.value(1)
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
                        icon: Nullable<EmbedImage>.value(EmbedImage(
                            blurhash: Nullable<String>.value("blurhash"),
                            height: Nullable<Int>.value(1),
                            url: "url",
                            width: Nullable<Int>.value(1)
                        )),
                        text: "text"
                    )),
                    image: Nullable<EmbedImage>.value(EmbedImage(
                        blurhash: Nullable<String>.value("blurhash"),
                        height: Nullable<Int>.value(1),
                        url: "url",
                        width: Nullable<Int>.value(1)
                    )),
                    thumbnail: Nullable<EmbedImage>.value(EmbedImage(
                        blurhash: Nullable<String>.value("blurhash"),
                        height: Nullable<Int>.value(1),
                        url: "url",
                        width: Nullable<Int>.value(1)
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
                        description: Nullable<String>.value("description"),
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
                        description: Nullable<String>.value("description"),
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
                            icon: Nullable<EmbedImage>.value(EmbedImage(
                                blurhash: .null,
                                height: .null,
                                url: "url",
                                width: .null
                            )),
                            text: "text"
                        )),
                        image: Nullable<EmbedImage>.value(EmbedImage(
                            blurhash: Nullable<String>.value("blurhash"),
                            height: Nullable<Int>.value(1),
                            url: "url",
                            width: Nullable<Int>.value(1)
                        )),
                        thumbnail: Nullable<EmbedImage>.value(EmbedImage(
                            blurhash: Nullable<String>.value("blurhash"),
                            height: Nullable<Int>.value(1),
                            url: "url",
                            width: Nullable<Int>.value(1)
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
                            icon: Nullable<EmbedImage>.value(EmbedImage(
                                blurhash: .null,
                                height: .null,
                                url: "url",
                                width: .null
                            )),
                            text: "text"
                        )),
                        image: Nullable<EmbedImage>.value(EmbedImage(
                            blurhash: Nullable<String>.value("blurhash"),
                            height: Nullable<Int>.value(1),
                            url: "url",
                            width: Nullable<Int>.value(1)
                        )),
                        thumbnail: Nullable<EmbedImage>.value(EmbedImage(
                            blurhash: Nullable<String>.value("blurhash"),
                            height: Nullable<Int>.value(1),
                            url: "url",
                            width: Nullable<Int>.value(1)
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
                            description: Nullable<String>.value("description"),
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
                            description: Nullable<String>.value("description"),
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
                    authorUserId: .null,
                    automation: .null,
                    channelId: "channel_id",
                    content: .null,
                    createdAt: "created_at",
                    customAuthor: .null,
                    deletedAt: .null,
                    edited: true,
                    embeds: [],
                    externalMessage: .null,
                    gifs: [],
                    id: "id",
                    linkPreviews: [],
                    mentionedUserIds: [],
                    messageType: ChatMessageMessageType.regular,
                    pinned: true,
                    plainContent: .null,
                    poll: .null,
                    reactionCounts: [],
                    replyCount: 1,
                    replyingToMessageId: .null,
                    replyingToUserId: .null,
                    updatedAt: "updated_at",
                    viewCount: .null
                ))),
                replyingToMessageId: Nullable<String>.value("replying_to_message_id"),
                replyingToUserId: Nullable<String>.value("replying_to_user_id"),
                updatedAt: "updated_at",
                viewCount: Nullable<Int>.value(1)
            ))),
            replyingToMessageId: Nullable<String>.value("replying_to_message_id"),
            replyingToUserId: Nullable<String>.value("replying_to_user_id"),
            updatedAt: "updated_at",
            viewCount: Nullable<Int>.value(1)
        )
        let response = try await client.messages.retrieve(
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
                  "attachments": [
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
                    "display_name": "display_name",
                    "profile_picture": {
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
                  },
                  "deleted_at": "deleted_at",
                  "edited": false,
                  "embeds": [
                    {
                      "color": 1,
                      "description": "description",
                      "fields": [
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
                    "clicked_at": "clicked_at",
                    "from_address": "from_address",
                    "id": "id",
                    "opened_at": "opened_at",
                    "status": "received",
                    "subject": "subject",
                    "to_address": "to_address",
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
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = ChatMessage(
            attachments: [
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
                displayName: Nullable<String>.value("display_name"),
                profilePicture: Nullable<File>.value(File(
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
                ))
            )),
            deletedAt: Nullable<String>.value("deleted_at"),
            edited: false,
            embeds: [
                Embed(
                    color: Nullable<Int>.value(1),
                    description: Nullable<String>.value("description"),
                    fields: [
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
                )
            ],
            id: "post_xxxxxxxxxxxxxxxxxxxxxx",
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
        )
        let response = try await client.messages.update(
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
                        "icon": {
                          "blurhash": "blurhash",
                          "height": 1,
                          "url": "url",
                          "width": 1
                        },
                        "text": "text"
                      },
                      "image": {
                        "blurhash": "blurhash",
                        "height": 1,
                        "url": "url",
                        "width": 1
                      },
                      "thumbnail": {
                        "blurhash": "blurhash",
                        "height": 1,
                        "url": "url",
                        "width": 1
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
                        "icon": {
                          "blurhash": "blurhash",
                          "height": 1,
                          "url": "url",
                          "width": 1
                        },
                        "text": "text"
                      },
                      "image": {
                        "blurhash": "blurhash",
                        "height": 1,
                        "url": "url",
                        "width": 1
                      },
                      "thumbnail": {
                        "blurhash": "blurhash",
                        "height": 1,
                        "url": "url",
                        "width": 1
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
                        "description": "description",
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
                        "description": "description",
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
                          "icon": {
                            "blurhash": null,
                            "height": null,
                            "url": "url",
                            "width": null
                          },
                          "text": "text"
                        },
                        "image": {
                          "blurhash": "blurhash",
                          "height": 1,
                          "url": "url",
                          "width": 1
                        },
                        "thumbnail": {
                          "blurhash": "blurhash",
                          "height": 1,
                          "url": "url",
                          "width": 1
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
                          "icon": {
                            "blurhash": null,
                            "height": null,
                            "url": "url",
                            "width": null
                          },
                          "text": "text"
                        },
                        "image": {
                          "blurhash": "blurhash",
                          "height": 1,
                          "url": "url",
                          "width": 1
                        },
                        "thumbnail": {
                          "blurhash": "blurhash",
                          "height": 1,
                          "url": "url",
                          "width": 1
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
                          "description": "description",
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
                          "description": "description",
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
                      "author_user_id": null,
                      "automation": null,
                      "channel_id": "channel_id",
                      "content": null,
                      "created_at": "created_at",
                      "custom_author": null,
                      "deleted_at": null,
                      "edited": true,
                      "embeds": [],
                      "external_message": null,
                      "gifs": [],
                      "id": "id",
                      "link_previews": [],
                      "mentioned_user_ids": [],
                      "message_type": "regular",
                      "pinned": true,
                      "plain_content": null,
                      "poll": null,
                      "reaction_counts": [],
                      "reply_count": 1,
                      "replying_to_message_id": null,
                      "replying_to_user_id": null,
                      "updated_at": "updated_at",
                      "view_count": null
                    },
                    "replying_to_message_id": "replying_to_message_id",
                    "replying_to_user_id": "replying_to_user_id",
                    "updated_at": "updated_at",
                    "view_count": 1
                  },
                  "replying_to_message_id": "replying_to_message_id",
                  "replying_to_user_id": "replying_to_user_id",
                  "updated_at": "updated_at",
                  "view_count": 1
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = ChatMessage(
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
                        icon: Nullable<EmbedImage>.value(EmbedImage(
                            blurhash: Nullable<String>.value("blurhash"),
                            height: Nullable<Int>.value(1),
                            url: "url",
                            width: Nullable<Int>.value(1)
                        )),
                        text: "text"
                    )),
                    image: Nullable<EmbedImage>.value(EmbedImage(
                        blurhash: Nullable<String>.value("blurhash"),
                        height: Nullable<Int>.value(1),
                        url: "url",
                        width: Nullable<Int>.value(1)
                    )),
                    thumbnail: Nullable<EmbedImage>.value(EmbedImage(
                        blurhash: Nullable<String>.value("blurhash"),
                        height: Nullable<Int>.value(1),
                        url: "url",
                        width: Nullable<Int>.value(1)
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
                        icon: Nullable<EmbedImage>.value(EmbedImage(
                            blurhash: Nullable<String>.value("blurhash"),
                            height: Nullable<Int>.value(1),
                            url: "url",
                            width: Nullable<Int>.value(1)
                        )),
                        text: "text"
                    )),
                    image: Nullable<EmbedImage>.value(EmbedImage(
                        blurhash: Nullable<String>.value("blurhash"),
                        height: Nullable<Int>.value(1),
                        url: "url",
                        width: Nullable<Int>.value(1)
                    )),
                    thumbnail: Nullable<EmbedImage>.value(EmbedImage(
                        blurhash: Nullable<String>.value("blurhash"),
                        height: Nullable<Int>.value(1),
                        url: "url",
                        width: Nullable<Int>.value(1)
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
                        description: Nullable<String>.value("description"),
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
                        description: Nullable<String>.value("description"),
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
                            icon: Nullable<EmbedImage>.value(EmbedImage(
                                blurhash: .null,
                                height: .null,
                                url: "url",
                                width: .null
                            )),
                            text: "text"
                        )),
                        image: Nullable<EmbedImage>.value(EmbedImage(
                            blurhash: Nullable<String>.value("blurhash"),
                            height: Nullable<Int>.value(1),
                            url: "url",
                            width: Nullable<Int>.value(1)
                        )),
                        thumbnail: Nullable<EmbedImage>.value(EmbedImage(
                            blurhash: Nullable<String>.value("blurhash"),
                            height: Nullable<Int>.value(1),
                            url: "url",
                            width: Nullable<Int>.value(1)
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
                            icon: Nullable<EmbedImage>.value(EmbedImage(
                                blurhash: .null,
                                height: .null,
                                url: "url",
                                width: .null
                            )),
                            text: "text"
                        )),
                        image: Nullable<EmbedImage>.value(EmbedImage(
                            blurhash: Nullable<String>.value("blurhash"),
                            height: Nullable<Int>.value(1),
                            url: "url",
                            width: Nullable<Int>.value(1)
                        )),
                        thumbnail: Nullable<EmbedImage>.value(EmbedImage(
                            blurhash: Nullable<String>.value("blurhash"),
                            height: Nullable<Int>.value(1),
                            url: "url",
                            width: Nullable<Int>.value(1)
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
                            description: Nullable<String>.value("description"),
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
                            description: Nullable<String>.value("description"),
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
                    authorUserId: .null,
                    automation: .null,
                    channelId: "channel_id",
                    content: .null,
                    createdAt: "created_at",
                    customAuthor: .null,
                    deletedAt: .null,
                    edited: true,
                    embeds: [],
                    externalMessage: .null,
                    gifs: [],
                    id: "id",
                    linkPreviews: [],
                    mentionedUserIds: [],
                    messageType: ChatMessageMessageType.regular,
                    pinned: true,
                    plainContent: .null,
                    poll: .null,
                    reactionCounts: [],
                    replyCount: 1,
                    replyingToMessageId: .null,
                    replyingToUserId: .null,
                    updatedAt: "updated_at",
                    viewCount: .null
                ))),
                replyingToMessageId: Nullable<String>.value("replying_to_message_id"),
                replyingToUserId: Nullable<String>.value("replying_to_user_id"),
                updatedAt: "updated_at",
                viewCount: Nullable<Int>.value(1)
            ))),
            replyingToMessageId: Nullable<String>.value("replying_to_message_id"),
            replyingToUserId: Nullable<String>.value("replying_to_user_id"),
            updatedAt: "updated_at",
            viewCount: Nullable<Int>.value(1)
        )
        let response = try await client.messages.update(
            id: "id",
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func pin1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "attachments": [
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
                    "display_name": "display_name",
                    "profile_picture": {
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
                  },
                  "deleted_at": "deleted_at",
                  "edited": false,
                  "embeds": [
                    {
                      "color": 1,
                      "description": "description",
                      "fields": [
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
                    "clicked_at": "clicked_at",
                    "from_address": "from_address",
                    "id": "id",
                    "opened_at": "opened_at",
                    "status": "received",
                    "subject": "subject",
                    "to_address": "to_address",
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
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = ChatMessage(
            attachments: [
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
                displayName: Nullable<String>.value("display_name"),
                profilePicture: Nullable<File>.value(File(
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
                ))
            )),
            deletedAt: Nullable<String>.value("deleted_at"),
            edited: false,
            embeds: [
                Embed(
                    color: Nullable<Int>.value(1),
                    description: Nullable<String>.value("description"),
                    fields: [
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
                )
            ],
            id: "post_xxxxxxxxxxxxxxxxxxxxxx",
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
        )
        let response = try await client.messages.pin(
            id: "id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func pin2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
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
                        "icon": {
                          "blurhash": "blurhash",
                          "height": 1,
                          "url": "url",
                          "width": 1
                        },
                        "text": "text"
                      },
                      "image": {
                        "blurhash": "blurhash",
                        "height": 1,
                        "url": "url",
                        "width": 1
                      },
                      "thumbnail": {
                        "blurhash": "blurhash",
                        "height": 1,
                        "url": "url",
                        "width": 1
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
                        "icon": {
                          "blurhash": "blurhash",
                          "height": 1,
                          "url": "url",
                          "width": 1
                        },
                        "text": "text"
                      },
                      "image": {
                        "blurhash": "blurhash",
                        "height": 1,
                        "url": "url",
                        "width": 1
                      },
                      "thumbnail": {
                        "blurhash": "blurhash",
                        "height": 1,
                        "url": "url",
                        "width": 1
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
                        "description": "description",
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
                        "description": "description",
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
                          "icon": {
                            "blurhash": null,
                            "height": null,
                            "url": "url",
                            "width": null
                          },
                          "text": "text"
                        },
                        "image": {
                          "blurhash": "blurhash",
                          "height": 1,
                          "url": "url",
                          "width": 1
                        },
                        "thumbnail": {
                          "blurhash": "blurhash",
                          "height": 1,
                          "url": "url",
                          "width": 1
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
                          "icon": {
                            "blurhash": null,
                            "height": null,
                            "url": "url",
                            "width": null
                          },
                          "text": "text"
                        },
                        "image": {
                          "blurhash": "blurhash",
                          "height": 1,
                          "url": "url",
                          "width": 1
                        },
                        "thumbnail": {
                          "blurhash": "blurhash",
                          "height": 1,
                          "url": "url",
                          "width": 1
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
                          "description": "description",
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
                          "description": "description",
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
                      "author_user_id": null,
                      "automation": null,
                      "channel_id": "channel_id",
                      "content": null,
                      "created_at": "created_at",
                      "custom_author": null,
                      "deleted_at": null,
                      "edited": true,
                      "embeds": [],
                      "external_message": null,
                      "gifs": [],
                      "id": "id",
                      "link_previews": [],
                      "mentioned_user_ids": [],
                      "message_type": "regular",
                      "pinned": true,
                      "plain_content": null,
                      "poll": null,
                      "reaction_counts": [],
                      "reply_count": 1,
                      "replying_to_message_id": null,
                      "replying_to_user_id": null,
                      "updated_at": "updated_at",
                      "view_count": null
                    },
                    "replying_to_message_id": "replying_to_message_id",
                    "replying_to_user_id": "replying_to_user_id",
                    "updated_at": "updated_at",
                    "view_count": 1
                  },
                  "replying_to_message_id": "replying_to_message_id",
                  "replying_to_user_id": "replying_to_user_id",
                  "updated_at": "updated_at",
                  "view_count": 1
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = ChatMessage(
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
                        icon: Nullable<EmbedImage>.value(EmbedImage(
                            blurhash: Nullable<String>.value("blurhash"),
                            height: Nullable<Int>.value(1),
                            url: "url",
                            width: Nullable<Int>.value(1)
                        )),
                        text: "text"
                    )),
                    image: Nullable<EmbedImage>.value(EmbedImage(
                        blurhash: Nullable<String>.value("blurhash"),
                        height: Nullable<Int>.value(1),
                        url: "url",
                        width: Nullable<Int>.value(1)
                    )),
                    thumbnail: Nullable<EmbedImage>.value(EmbedImage(
                        blurhash: Nullable<String>.value("blurhash"),
                        height: Nullable<Int>.value(1),
                        url: "url",
                        width: Nullable<Int>.value(1)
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
                        icon: Nullable<EmbedImage>.value(EmbedImage(
                            blurhash: Nullable<String>.value("blurhash"),
                            height: Nullable<Int>.value(1),
                            url: "url",
                            width: Nullable<Int>.value(1)
                        )),
                        text: "text"
                    )),
                    image: Nullable<EmbedImage>.value(EmbedImage(
                        blurhash: Nullable<String>.value("blurhash"),
                        height: Nullable<Int>.value(1),
                        url: "url",
                        width: Nullable<Int>.value(1)
                    )),
                    thumbnail: Nullable<EmbedImage>.value(EmbedImage(
                        blurhash: Nullable<String>.value("blurhash"),
                        height: Nullable<Int>.value(1),
                        url: "url",
                        width: Nullable<Int>.value(1)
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
                        description: Nullable<String>.value("description"),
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
                        description: Nullable<String>.value("description"),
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
                            icon: Nullable<EmbedImage>.value(EmbedImage(
                                blurhash: .null,
                                height: .null,
                                url: "url",
                                width: .null
                            )),
                            text: "text"
                        )),
                        image: Nullable<EmbedImage>.value(EmbedImage(
                            blurhash: Nullable<String>.value("blurhash"),
                            height: Nullable<Int>.value(1),
                            url: "url",
                            width: Nullable<Int>.value(1)
                        )),
                        thumbnail: Nullable<EmbedImage>.value(EmbedImage(
                            blurhash: Nullable<String>.value("blurhash"),
                            height: Nullable<Int>.value(1),
                            url: "url",
                            width: Nullable<Int>.value(1)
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
                            icon: Nullable<EmbedImage>.value(EmbedImage(
                                blurhash: .null,
                                height: .null,
                                url: "url",
                                width: .null
                            )),
                            text: "text"
                        )),
                        image: Nullable<EmbedImage>.value(EmbedImage(
                            blurhash: Nullable<String>.value("blurhash"),
                            height: Nullable<Int>.value(1),
                            url: "url",
                            width: Nullable<Int>.value(1)
                        )),
                        thumbnail: Nullable<EmbedImage>.value(EmbedImage(
                            blurhash: Nullable<String>.value("blurhash"),
                            height: Nullable<Int>.value(1),
                            url: "url",
                            width: Nullable<Int>.value(1)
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
                            description: Nullable<String>.value("description"),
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
                            description: Nullable<String>.value("description"),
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
                    authorUserId: .null,
                    automation: .null,
                    channelId: "channel_id",
                    content: .null,
                    createdAt: "created_at",
                    customAuthor: .null,
                    deletedAt: .null,
                    edited: true,
                    embeds: [],
                    externalMessage: .null,
                    gifs: [],
                    id: "id",
                    linkPreviews: [],
                    mentionedUserIds: [],
                    messageType: ChatMessageMessageType.regular,
                    pinned: true,
                    plainContent: .null,
                    poll: .null,
                    reactionCounts: [],
                    replyCount: 1,
                    replyingToMessageId: .null,
                    replyingToUserId: .null,
                    updatedAt: "updated_at",
                    viewCount: .null
                ))),
                replyingToMessageId: Nullable<String>.value("replying_to_message_id"),
                replyingToUserId: Nullable<String>.value("replying_to_user_id"),
                updatedAt: "updated_at",
                viewCount: Nullable<Int>.value(1)
            ))),
            replyingToMessageId: Nullable<String>.value("replying_to_message_id"),
            replyingToUserId: Nullable<String>.value("replying_to_user_id"),
            updatedAt: "updated_at",
            viewCount: Nullable<Int>.value(1)
        )
        let response = try await client.messages.pin(
            id: "id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func react1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "attachments": [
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
                    "display_name": "display_name",
                    "profile_picture": {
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
                  },
                  "deleted_at": "deleted_at",
                  "edited": false,
                  "embeds": [
                    {
                      "color": 1,
                      "description": "description",
                      "fields": [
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
                    "clicked_at": "clicked_at",
                    "from_address": "from_address",
                    "id": "id",
                    "opened_at": "opened_at",
                    "status": "received",
                    "subject": "subject",
                    "to_address": "to_address",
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
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = ChatMessage(
            attachments: [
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
                displayName: Nullable<String>.value("display_name"),
                profilePicture: Nullable<File>.value(File(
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
                ))
            )),
            deletedAt: Nullable<String>.value("deleted_at"),
            edited: false,
            embeds: [
                Embed(
                    color: Nullable<Int>.value(1),
                    description: Nullable<String>.value("description"),
                    fields: [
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
                )
            ],
            id: "post_xxxxxxxxxxxxxxxxxxxxxx",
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
        )
        let response = try await client.messages.react(
            id: "id",
            request: .init(emoji: "❤️"),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func react2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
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
                        "icon": {
                          "blurhash": "blurhash",
                          "height": 1,
                          "url": "url",
                          "width": 1
                        },
                        "text": "text"
                      },
                      "image": {
                        "blurhash": "blurhash",
                        "height": 1,
                        "url": "url",
                        "width": 1
                      },
                      "thumbnail": {
                        "blurhash": "blurhash",
                        "height": 1,
                        "url": "url",
                        "width": 1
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
                        "icon": {
                          "blurhash": "blurhash",
                          "height": 1,
                          "url": "url",
                          "width": 1
                        },
                        "text": "text"
                      },
                      "image": {
                        "blurhash": "blurhash",
                        "height": 1,
                        "url": "url",
                        "width": 1
                      },
                      "thumbnail": {
                        "blurhash": "blurhash",
                        "height": 1,
                        "url": "url",
                        "width": 1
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
                        "description": "description",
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
                        "description": "description",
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
                          "icon": {
                            "blurhash": null,
                            "height": null,
                            "url": "url",
                            "width": null
                          },
                          "text": "text"
                        },
                        "image": {
                          "blurhash": "blurhash",
                          "height": 1,
                          "url": "url",
                          "width": 1
                        },
                        "thumbnail": {
                          "blurhash": "blurhash",
                          "height": 1,
                          "url": "url",
                          "width": 1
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
                          "icon": {
                            "blurhash": null,
                            "height": null,
                            "url": "url",
                            "width": null
                          },
                          "text": "text"
                        },
                        "image": {
                          "blurhash": "blurhash",
                          "height": 1,
                          "url": "url",
                          "width": 1
                        },
                        "thumbnail": {
                          "blurhash": "blurhash",
                          "height": 1,
                          "url": "url",
                          "width": 1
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
                          "description": "description",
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
                          "description": "description",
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
                      "author_user_id": null,
                      "automation": null,
                      "channel_id": "channel_id",
                      "content": null,
                      "created_at": "created_at",
                      "custom_author": null,
                      "deleted_at": null,
                      "edited": true,
                      "embeds": [],
                      "external_message": null,
                      "gifs": [],
                      "id": "id",
                      "link_previews": [],
                      "mentioned_user_ids": [],
                      "message_type": "regular",
                      "pinned": true,
                      "plain_content": null,
                      "poll": null,
                      "reaction_counts": [],
                      "reply_count": 1,
                      "replying_to_message_id": null,
                      "replying_to_user_id": null,
                      "updated_at": "updated_at",
                      "view_count": null
                    },
                    "replying_to_message_id": "replying_to_message_id",
                    "replying_to_user_id": "replying_to_user_id",
                    "updated_at": "updated_at",
                    "view_count": 1
                  },
                  "replying_to_message_id": "replying_to_message_id",
                  "replying_to_user_id": "replying_to_user_id",
                  "updated_at": "updated_at",
                  "view_count": 1
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = ChatMessage(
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
                        icon: Nullable<EmbedImage>.value(EmbedImage(
                            blurhash: Nullable<String>.value("blurhash"),
                            height: Nullable<Int>.value(1),
                            url: "url",
                            width: Nullable<Int>.value(1)
                        )),
                        text: "text"
                    )),
                    image: Nullable<EmbedImage>.value(EmbedImage(
                        blurhash: Nullable<String>.value("blurhash"),
                        height: Nullable<Int>.value(1),
                        url: "url",
                        width: Nullable<Int>.value(1)
                    )),
                    thumbnail: Nullable<EmbedImage>.value(EmbedImage(
                        blurhash: Nullable<String>.value("blurhash"),
                        height: Nullable<Int>.value(1),
                        url: "url",
                        width: Nullable<Int>.value(1)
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
                        icon: Nullable<EmbedImage>.value(EmbedImage(
                            blurhash: Nullable<String>.value("blurhash"),
                            height: Nullable<Int>.value(1),
                            url: "url",
                            width: Nullable<Int>.value(1)
                        )),
                        text: "text"
                    )),
                    image: Nullable<EmbedImage>.value(EmbedImage(
                        blurhash: Nullable<String>.value("blurhash"),
                        height: Nullable<Int>.value(1),
                        url: "url",
                        width: Nullable<Int>.value(1)
                    )),
                    thumbnail: Nullable<EmbedImage>.value(EmbedImage(
                        blurhash: Nullable<String>.value("blurhash"),
                        height: Nullable<Int>.value(1),
                        url: "url",
                        width: Nullable<Int>.value(1)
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
                        description: Nullable<String>.value("description"),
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
                        description: Nullable<String>.value("description"),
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
                            icon: Nullable<EmbedImage>.value(EmbedImage(
                                blurhash: .null,
                                height: .null,
                                url: "url",
                                width: .null
                            )),
                            text: "text"
                        )),
                        image: Nullable<EmbedImage>.value(EmbedImage(
                            blurhash: Nullable<String>.value("blurhash"),
                            height: Nullable<Int>.value(1),
                            url: "url",
                            width: Nullable<Int>.value(1)
                        )),
                        thumbnail: Nullable<EmbedImage>.value(EmbedImage(
                            blurhash: Nullable<String>.value("blurhash"),
                            height: Nullable<Int>.value(1),
                            url: "url",
                            width: Nullable<Int>.value(1)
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
                            icon: Nullable<EmbedImage>.value(EmbedImage(
                                blurhash: .null,
                                height: .null,
                                url: "url",
                                width: .null
                            )),
                            text: "text"
                        )),
                        image: Nullable<EmbedImage>.value(EmbedImage(
                            blurhash: Nullable<String>.value("blurhash"),
                            height: Nullable<Int>.value(1),
                            url: "url",
                            width: Nullable<Int>.value(1)
                        )),
                        thumbnail: Nullable<EmbedImage>.value(EmbedImage(
                            blurhash: Nullable<String>.value("blurhash"),
                            height: Nullable<Int>.value(1),
                            url: "url",
                            width: Nullable<Int>.value(1)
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
                            description: Nullable<String>.value("description"),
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
                            description: Nullable<String>.value("description"),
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
                    authorUserId: .null,
                    automation: .null,
                    channelId: "channel_id",
                    content: .null,
                    createdAt: "created_at",
                    customAuthor: .null,
                    deletedAt: .null,
                    edited: true,
                    embeds: [],
                    externalMessage: .null,
                    gifs: [],
                    id: "id",
                    linkPreviews: [],
                    mentionedUserIds: [],
                    messageType: ChatMessageMessageType.regular,
                    pinned: true,
                    plainContent: .null,
                    poll: .null,
                    reactionCounts: [],
                    replyCount: 1,
                    replyingToMessageId: .null,
                    replyingToUserId: .null,
                    updatedAt: "updated_at",
                    viewCount: .null
                ))),
                replyingToMessageId: Nullable<String>.value("replying_to_message_id"),
                replyingToUserId: Nullable<String>.value("replying_to_user_id"),
                updatedAt: "updated_at",
                viewCount: Nullable<Int>.value(1)
            ))),
            replyingToMessageId: Nullable<String>.value("replying_to_message_id"),
            replyingToUserId: Nullable<String>.value("replying_to_user_id"),
            updatedAt: "updated_at",
            viewCount: Nullable<Int>.value(1)
        )
        let response = try await client.messages.react(
            id: "id",
            request: .init(emoji: "emoji"),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func listReactions1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "data": [
                    {
                      "created_at": "2026-01-01T12:00:00.000Z",
                      "emoji": "👍",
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
                      },
                      "user_id": "user_xxxxxxxxxxxxxx"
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
        let expectedResponse = ListReactionsMessagesResponse(
            data: [
                ChatReaction(
                    createdAt: "2026-01-01T12:00:00.000Z",
                    emoji: "👍",
                    user: UserSummary(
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
                    userId: "user_xxxxxxxxxxxxxx"
                )
            ],
            pageInfo: ListReactionsMessagesResponsePageInfo(
                endCursor: Nullable<String>.value("end_cursor"),
                hasNextPage: false,
                hasPreviousPage: false,
                startCursor: Nullable<String>.value("WyJjdXJzb3IiLDFd")
            )
        )
        let response = try await client.messages.listReactions(
            id: "id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func listReactions2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "data": [
                    {
                      "created_at": "created_at",
                      "emoji": "emoji",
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
                      },
                      "user_id": "user_id"
                    },
                    {
                      "created_at": "created_at",
                      "emoji": "emoji",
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
                      },
                      "user_id": "user_id"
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
        let expectedResponse = ListReactionsMessagesResponse(
            data: [
                ChatReaction(
                    createdAt: "created_at",
                    emoji: "emoji",
                    user: UserSummary(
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
                    userId: "user_id"
                ),
                ChatReaction(
                    createdAt: "created_at",
                    emoji: "emoji",
                    user: UserSummary(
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
                    userId: "user_id"
                )
            ],
            pageInfo: ListReactionsMessagesResponsePageInfo(
                endCursor: Nullable<String>.value("end_cursor"),
                hasNextPage: true,
                hasPreviousPage: true,
                startCursor: Nullable<String>.value("start_cursor")
            )
        )
        let response = try await client.messages.listReactions(
            id: "id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func unpin1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "attachments": [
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
                    "display_name": "display_name",
                    "profile_picture": {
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
                  },
                  "deleted_at": "deleted_at",
                  "edited": false,
                  "embeds": [
                    {
                      "color": 1,
                      "description": "description",
                      "fields": [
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
                    "clicked_at": "clicked_at",
                    "from_address": "from_address",
                    "id": "id",
                    "opened_at": "opened_at",
                    "status": "received",
                    "subject": "subject",
                    "to_address": "to_address",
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
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = ChatMessage(
            attachments: [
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
                displayName: Nullable<String>.value("display_name"),
                profilePicture: Nullable<File>.value(File(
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
                ))
            )),
            deletedAt: Nullable<String>.value("deleted_at"),
            edited: false,
            embeds: [
                Embed(
                    color: Nullable<Int>.value(1),
                    description: Nullable<String>.value("description"),
                    fields: [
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
                )
            ],
            id: "post_xxxxxxxxxxxxxxxxxxxxxx",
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
        )
        let response = try await client.messages.unpin(
            id: "id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func unpin2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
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
                        "icon": {
                          "blurhash": "blurhash",
                          "height": 1,
                          "url": "url",
                          "width": 1
                        },
                        "text": "text"
                      },
                      "image": {
                        "blurhash": "blurhash",
                        "height": 1,
                        "url": "url",
                        "width": 1
                      },
                      "thumbnail": {
                        "blurhash": "blurhash",
                        "height": 1,
                        "url": "url",
                        "width": 1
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
                        "icon": {
                          "blurhash": "blurhash",
                          "height": 1,
                          "url": "url",
                          "width": 1
                        },
                        "text": "text"
                      },
                      "image": {
                        "blurhash": "blurhash",
                        "height": 1,
                        "url": "url",
                        "width": 1
                      },
                      "thumbnail": {
                        "blurhash": "blurhash",
                        "height": 1,
                        "url": "url",
                        "width": 1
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
                        "description": "description",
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
                        "description": "description",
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
                          "icon": {
                            "blurhash": null,
                            "height": null,
                            "url": "url",
                            "width": null
                          },
                          "text": "text"
                        },
                        "image": {
                          "blurhash": "blurhash",
                          "height": 1,
                          "url": "url",
                          "width": 1
                        },
                        "thumbnail": {
                          "blurhash": "blurhash",
                          "height": 1,
                          "url": "url",
                          "width": 1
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
                          "icon": {
                            "blurhash": null,
                            "height": null,
                            "url": "url",
                            "width": null
                          },
                          "text": "text"
                        },
                        "image": {
                          "blurhash": "blurhash",
                          "height": 1,
                          "url": "url",
                          "width": 1
                        },
                        "thumbnail": {
                          "blurhash": "blurhash",
                          "height": 1,
                          "url": "url",
                          "width": 1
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
                          "description": "description",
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
                          "description": "description",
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
                      "author_user_id": null,
                      "automation": null,
                      "channel_id": "channel_id",
                      "content": null,
                      "created_at": "created_at",
                      "custom_author": null,
                      "deleted_at": null,
                      "edited": true,
                      "embeds": [],
                      "external_message": null,
                      "gifs": [],
                      "id": "id",
                      "link_previews": [],
                      "mentioned_user_ids": [],
                      "message_type": "regular",
                      "pinned": true,
                      "plain_content": null,
                      "poll": null,
                      "reaction_counts": [],
                      "reply_count": 1,
                      "replying_to_message_id": null,
                      "replying_to_user_id": null,
                      "updated_at": "updated_at",
                      "view_count": null
                    },
                    "replying_to_message_id": "replying_to_message_id",
                    "replying_to_user_id": "replying_to_user_id",
                    "updated_at": "updated_at",
                    "view_count": 1
                  },
                  "replying_to_message_id": "replying_to_message_id",
                  "replying_to_user_id": "replying_to_user_id",
                  "updated_at": "updated_at",
                  "view_count": 1
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = ChatMessage(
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
                        icon: Nullable<EmbedImage>.value(EmbedImage(
                            blurhash: Nullable<String>.value("blurhash"),
                            height: Nullable<Int>.value(1),
                            url: "url",
                            width: Nullable<Int>.value(1)
                        )),
                        text: "text"
                    )),
                    image: Nullable<EmbedImage>.value(EmbedImage(
                        blurhash: Nullable<String>.value("blurhash"),
                        height: Nullable<Int>.value(1),
                        url: "url",
                        width: Nullable<Int>.value(1)
                    )),
                    thumbnail: Nullable<EmbedImage>.value(EmbedImage(
                        blurhash: Nullable<String>.value("blurhash"),
                        height: Nullable<Int>.value(1),
                        url: "url",
                        width: Nullable<Int>.value(1)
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
                        icon: Nullable<EmbedImage>.value(EmbedImage(
                            blurhash: Nullable<String>.value("blurhash"),
                            height: Nullable<Int>.value(1),
                            url: "url",
                            width: Nullable<Int>.value(1)
                        )),
                        text: "text"
                    )),
                    image: Nullable<EmbedImage>.value(EmbedImage(
                        blurhash: Nullable<String>.value("blurhash"),
                        height: Nullable<Int>.value(1),
                        url: "url",
                        width: Nullable<Int>.value(1)
                    )),
                    thumbnail: Nullable<EmbedImage>.value(EmbedImage(
                        blurhash: Nullable<String>.value("blurhash"),
                        height: Nullable<Int>.value(1),
                        url: "url",
                        width: Nullable<Int>.value(1)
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
                        description: Nullable<String>.value("description"),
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
                        description: Nullable<String>.value("description"),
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
                            icon: Nullable<EmbedImage>.value(EmbedImage(
                                blurhash: .null,
                                height: .null,
                                url: "url",
                                width: .null
                            )),
                            text: "text"
                        )),
                        image: Nullable<EmbedImage>.value(EmbedImage(
                            blurhash: Nullable<String>.value("blurhash"),
                            height: Nullable<Int>.value(1),
                            url: "url",
                            width: Nullable<Int>.value(1)
                        )),
                        thumbnail: Nullable<EmbedImage>.value(EmbedImage(
                            blurhash: Nullable<String>.value("blurhash"),
                            height: Nullable<Int>.value(1),
                            url: "url",
                            width: Nullable<Int>.value(1)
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
                            icon: Nullable<EmbedImage>.value(EmbedImage(
                                blurhash: .null,
                                height: .null,
                                url: "url",
                                width: .null
                            )),
                            text: "text"
                        )),
                        image: Nullable<EmbedImage>.value(EmbedImage(
                            blurhash: Nullable<String>.value("blurhash"),
                            height: Nullable<Int>.value(1),
                            url: "url",
                            width: Nullable<Int>.value(1)
                        )),
                        thumbnail: Nullable<EmbedImage>.value(EmbedImage(
                            blurhash: Nullable<String>.value("blurhash"),
                            height: Nullable<Int>.value(1),
                            url: "url",
                            width: Nullable<Int>.value(1)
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
                            description: Nullable<String>.value("description"),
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
                            description: Nullable<String>.value("description"),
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
                    authorUserId: .null,
                    automation: .null,
                    channelId: "channel_id",
                    content: .null,
                    createdAt: "created_at",
                    customAuthor: .null,
                    deletedAt: .null,
                    edited: true,
                    embeds: [],
                    externalMessage: .null,
                    gifs: [],
                    id: "id",
                    linkPreviews: [],
                    mentionedUserIds: [],
                    messageType: ChatMessageMessageType.regular,
                    pinned: true,
                    plainContent: .null,
                    poll: .null,
                    reactionCounts: [],
                    replyCount: 1,
                    replyingToMessageId: .null,
                    replyingToUserId: .null,
                    updatedAt: "updated_at",
                    viewCount: .null
                ))),
                replyingToMessageId: Nullable<String>.value("replying_to_message_id"),
                replyingToUserId: Nullable<String>.value("replying_to_user_id"),
                updatedAt: "updated_at",
                viewCount: Nullable<Int>.value(1)
            ))),
            replyingToMessageId: Nullable<String>.value("replying_to_message_id"),
            replyingToUserId: Nullable<String>.value("replying_to_user_id"),
            updatedAt: "updated_at",
            viewCount: Nullable<Int>.value(1)
        )
        let response = try await client.messages.unpin(
            id: "id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func unreact1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "attachments": [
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
                    "display_name": "display_name",
                    "profile_picture": {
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
                  },
                  "deleted_at": "deleted_at",
                  "edited": false,
                  "embeds": [
                    {
                      "color": 1,
                      "description": "description",
                      "fields": [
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
                    "clicked_at": "clicked_at",
                    "from_address": "from_address",
                    "id": "id",
                    "opened_at": "opened_at",
                    "status": "received",
                    "subject": "subject",
                    "to_address": "to_address",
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
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = ChatMessage(
            attachments: [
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
                displayName: Nullable<String>.value("display_name"),
                profilePicture: Nullable<File>.value(File(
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
                ))
            )),
            deletedAt: Nullable<String>.value("deleted_at"),
            edited: false,
            embeds: [
                Embed(
                    color: Nullable<Int>.value(1),
                    description: Nullable<String>.value("description"),
                    fields: [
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
                )
            ],
            id: "post_xxxxxxxxxxxxxxxxxxxxxx",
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
        )
        let response = try await client.messages.unreact(
            id: "id",
            request: .init(emoji: "❤️"),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func unreact2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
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
                        "icon": {
                          "blurhash": "blurhash",
                          "height": 1,
                          "url": "url",
                          "width": 1
                        },
                        "text": "text"
                      },
                      "image": {
                        "blurhash": "blurhash",
                        "height": 1,
                        "url": "url",
                        "width": 1
                      },
                      "thumbnail": {
                        "blurhash": "blurhash",
                        "height": 1,
                        "url": "url",
                        "width": 1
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
                        "icon": {
                          "blurhash": "blurhash",
                          "height": 1,
                          "url": "url",
                          "width": 1
                        },
                        "text": "text"
                      },
                      "image": {
                        "blurhash": "blurhash",
                        "height": 1,
                        "url": "url",
                        "width": 1
                      },
                      "thumbnail": {
                        "blurhash": "blurhash",
                        "height": 1,
                        "url": "url",
                        "width": 1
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
                        "description": "description",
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
                        "description": "description",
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
                          "icon": {
                            "blurhash": null,
                            "height": null,
                            "url": "url",
                            "width": null
                          },
                          "text": "text"
                        },
                        "image": {
                          "blurhash": "blurhash",
                          "height": 1,
                          "url": "url",
                          "width": 1
                        },
                        "thumbnail": {
                          "blurhash": "blurhash",
                          "height": 1,
                          "url": "url",
                          "width": 1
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
                          "icon": {
                            "blurhash": null,
                            "height": null,
                            "url": "url",
                            "width": null
                          },
                          "text": "text"
                        },
                        "image": {
                          "blurhash": "blurhash",
                          "height": 1,
                          "url": "url",
                          "width": 1
                        },
                        "thumbnail": {
                          "blurhash": "blurhash",
                          "height": 1,
                          "url": "url",
                          "width": 1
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
                          "description": "description",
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
                          "description": "description",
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
                      "author_user_id": null,
                      "automation": null,
                      "channel_id": "channel_id",
                      "content": null,
                      "created_at": "created_at",
                      "custom_author": null,
                      "deleted_at": null,
                      "edited": true,
                      "embeds": [],
                      "external_message": null,
                      "gifs": [],
                      "id": "id",
                      "link_previews": [],
                      "mentioned_user_ids": [],
                      "message_type": "regular",
                      "pinned": true,
                      "plain_content": null,
                      "poll": null,
                      "reaction_counts": [],
                      "reply_count": 1,
                      "replying_to_message_id": null,
                      "replying_to_user_id": null,
                      "updated_at": "updated_at",
                      "view_count": null
                    },
                    "replying_to_message_id": "replying_to_message_id",
                    "replying_to_user_id": "replying_to_user_id",
                    "updated_at": "updated_at",
                    "view_count": 1
                  },
                  "replying_to_message_id": "replying_to_message_id",
                  "replying_to_user_id": "replying_to_user_id",
                  "updated_at": "updated_at",
                  "view_count": 1
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = ChatMessage(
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
                        icon: Nullable<EmbedImage>.value(EmbedImage(
                            blurhash: Nullable<String>.value("blurhash"),
                            height: Nullable<Int>.value(1),
                            url: "url",
                            width: Nullable<Int>.value(1)
                        )),
                        text: "text"
                    )),
                    image: Nullable<EmbedImage>.value(EmbedImage(
                        blurhash: Nullable<String>.value("blurhash"),
                        height: Nullable<Int>.value(1),
                        url: "url",
                        width: Nullable<Int>.value(1)
                    )),
                    thumbnail: Nullable<EmbedImage>.value(EmbedImage(
                        blurhash: Nullable<String>.value("blurhash"),
                        height: Nullable<Int>.value(1),
                        url: "url",
                        width: Nullable<Int>.value(1)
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
                        icon: Nullable<EmbedImage>.value(EmbedImage(
                            blurhash: Nullable<String>.value("blurhash"),
                            height: Nullable<Int>.value(1),
                            url: "url",
                            width: Nullable<Int>.value(1)
                        )),
                        text: "text"
                    )),
                    image: Nullable<EmbedImage>.value(EmbedImage(
                        blurhash: Nullable<String>.value("blurhash"),
                        height: Nullable<Int>.value(1),
                        url: "url",
                        width: Nullable<Int>.value(1)
                    )),
                    thumbnail: Nullable<EmbedImage>.value(EmbedImage(
                        blurhash: Nullable<String>.value("blurhash"),
                        height: Nullable<Int>.value(1),
                        url: "url",
                        width: Nullable<Int>.value(1)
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
                        description: Nullable<String>.value("description"),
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
                        description: Nullable<String>.value("description"),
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
                            icon: Nullable<EmbedImage>.value(EmbedImage(
                                blurhash: .null,
                                height: .null,
                                url: "url",
                                width: .null
                            )),
                            text: "text"
                        )),
                        image: Nullable<EmbedImage>.value(EmbedImage(
                            blurhash: Nullable<String>.value("blurhash"),
                            height: Nullable<Int>.value(1),
                            url: "url",
                            width: Nullable<Int>.value(1)
                        )),
                        thumbnail: Nullable<EmbedImage>.value(EmbedImage(
                            blurhash: Nullable<String>.value("blurhash"),
                            height: Nullable<Int>.value(1),
                            url: "url",
                            width: Nullable<Int>.value(1)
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
                            icon: Nullable<EmbedImage>.value(EmbedImage(
                                blurhash: .null,
                                height: .null,
                                url: "url",
                                width: .null
                            )),
                            text: "text"
                        )),
                        image: Nullable<EmbedImage>.value(EmbedImage(
                            blurhash: Nullable<String>.value("blurhash"),
                            height: Nullable<Int>.value(1),
                            url: "url",
                            width: Nullable<Int>.value(1)
                        )),
                        thumbnail: Nullable<EmbedImage>.value(EmbedImage(
                            blurhash: Nullable<String>.value("blurhash"),
                            height: Nullable<Int>.value(1),
                            url: "url",
                            width: Nullable<Int>.value(1)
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
                            description: Nullable<String>.value("description"),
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
                            description: Nullable<String>.value("description"),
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
                    authorUserId: .null,
                    automation: .null,
                    channelId: "channel_id",
                    content: .null,
                    createdAt: "created_at",
                    customAuthor: .null,
                    deletedAt: .null,
                    edited: true,
                    embeds: [],
                    externalMessage: .null,
                    gifs: [],
                    id: "id",
                    linkPreviews: [],
                    mentionedUserIds: [],
                    messageType: ChatMessageMessageType.regular,
                    pinned: true,
                    plainContent: .null,
                    poll: .null,
                    reactionCounts: [],
                    replyCount: 1,
                    replyingToMessageId: .null,
                    replyingToUserId: .null,
                    updatedAt: "updated_at",
                    viewCount: .null
                ))),
                replyingToMessageId: Nullable<String>.value("replying_to_message_id"),
                replyingToUserId: Nullable<String>.value("replying_to_user_id"),
                updatedAt: "updated_at",
                viewCount: Nullable<Int>.value(1)
            ))),
            replyingToMessageId: Nullable<String>.value("replying_to_message_id"),
            replyingToUserId: Nullable<String>.value("replying_to_user_id"),
            updatedAt: "updated_at",
            viewCount: Nullable<Int>.value(1)
        )
        let response = try await client.messages.unreact(
            id: "id",
            request: .init(emoji: "emoji"),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func vote1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "attachments": [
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
                    "display_name": "display_name",
                    "profile_picture": {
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
                  },
                  "deleted_at": "deleted_at",
                  "edited": false,
                  "embeds": [
                    {
                      "color": 1,
                      "description": "description",
                      "fields": [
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
                    "clicked_at": "clicked_at",
                    "from_address": "from_address",
                    "id": "id",
                    "opened_at": "opened_at",
                    "status": "received",
                    "subject": "subject",
                    "to_address": "to_address",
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
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = ChatMessage(
            attachments: [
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
                displayName: Nullable<String>.value("display_name"),
                profilePicture: Nullable<File>.value(File(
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
                ))
            )),
            deletedAt: Nullable<String>.value("deleted_at"),
            edited: false,
            embeds: [
                Embed(
                    color: Nullable<Int>.value(1),
                    description: Nullable<String>.value("description"),
                    fields: [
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
                )
            ],
            id: "post_xxxxxxxxxxxxxxxxxxxxxx",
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
        )
        let response = try await client.messages.vote(
            id: "id",
            request: .init(pollOptionId: "2"),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func vote2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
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
                        "icon": {
                          "blurhash": "blurhash",
                          "height": 1,
                          "url": "url",
                          "width": 1
                        },
                        "text": "text"
                      },
                      "image": {
                        "blurhash": "blurhash",
                        "height": 1,
                        "url": "url",
                        "width": 1
                      },
                      "thumbnail": {
                        "blurhash": "blurhash",
                        "height": 1,
                        "url": "url",
                        "width": 1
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
                        "icon": {
                          "blurhash": "blurhash",
                          "height": 1,
                          "url": "url",
                          "width": 1
                        },
                        "text": "text"
                      },
                      "image": {
                        "blurhash": "blurhash",
                        "height": 1,
                        "url": "url",
                        "width": 1
                      },
                      "thumbnail": {
                        "blurhash": "blurhash",
                        "height": 1,
                        "url": "url",
                        "width": 1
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
                        "description": "description",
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
                        "description": "description",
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
                          "icon": {
                            "blurhash": null,
                            "height": null,
                            "url": "url",
                            "width": null
                          },
                          "text": "text"
                        },
                        "image": {
                          "blurhash": "blurhash",
                          "height": 1,
                          "url": "url",
                          "width": 1
                        },
                        "thumbnail": {
                          "blurhash": "blurhash",
                          "height": 1,
                          "url": "url",
                          "width": 1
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
                          "icon": {
                            "blurhash": null,
                            "height": null,
                            "url": "url",
                            "width": null
                          },
                          "text": "text"
                        },
                        "image": {
                          "blurhash": "blurhash",
                          "height": 1,
                          "url": "url",
                          "width": 1
                        },
                        "thumbnail": {
                          "blurhash": "blurhash",
                          "height": 1,
                          "url": "url",
                          "width": 1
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
                          "description": "description",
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
                          "description": "description",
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
                      "author_user_id": null,
                      "automation": null,
                      "channel_id": "channel_id",
                      "content": null,
                      "created_at": "created_at",
                      "custom_author": null,
                      "deleted_at": null,
                      "edited": true,
                      "embeds": [],
                      "external_message": null,
                      "gifs": [],
                      "id": "id",
                      "link_previews": [],
                      "mentioned_user_ids": [],
                      "message_type": "regular",
                      "pinned": true,
                      "plain_content": null,
                      "poll": null,
                      "reaction_counts": [],
                      "reply_count": 1,
                      "replying_to_message_id": null,
                      "replying_to_user_id": null,
                      "updated_at": "updated_at",
                      "view_count": null
                    },
                    "replying_to_message_id": "replying_to_message_id",
                    "replying_to_user_id": "replying_to_user_id",
                    "updated_at": "updated_at",
                    "view_count": 1
                  },
                  "replying_to_message_id": "replying_to_message_id",
                  "replying_to_user_id": "replying_to_user_id",
                  "updated_at": "updated_at",
                  "view_count": 1
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = ChatMessage(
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
                        icon: Nullable<EmbedImage>.value(EmbedImage(
                            blurhash: Nullable<String>.value("blurhash"),
                            height: Nullable<Int>.value(1),
                            url: "url",
                            width: Nullable<Int>.value(1)
                        )),
                        text: "text"
                    )),
                    image: Nullable<EmbedImage>.value(EmbedImage(
                        blurhash: Nullable<String>.value("blurhash"),
                        height: Nullable<Int>.value(1),
                        url: "url",
                        width: Nullable<Int>.value(1)
                    )),
                    thumbnail: Nullable<EmbedImage>.value(EmbedImage(
                        blurhash: Nullable<String>.value("blurhash"),
                        height: Nullable<Int>.value(1),
                        url: "url",
                        width: Nullable<Int>.value(1)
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
                        icon: Nullable<EmbedImage>.value(EmbedImage(
                            blurhash: Nullable<String>.value("blurhash"),
                            height: Nullable<Int>.value(1),
                            url: "url",
                            width: Nullable<Int>.value(1)
                        )),
                        text: "text"
                    )),
                    image: Nullable<EmbedImage>.value(EmbedImage(
                        blurhash: Nullable<String>.value("blurhash"),
                        height: Nullable<Int>.value(1),
                        url: "url",
                        width: Nullable<Int>.value(1)
                    )),
                    thumbnail: Nullable<EmbedImage>.value(EmbedImage(
                        blurhash: Nullable<String>.value("blurhash"),
                        height: Nullable<Int>.value(1),
                        url: "url",
                        width: Nullable<Int>.value(1)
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
                        description: Nullable<String>.value("description"),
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
                        description: Nullable<String>.value("description"),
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
                            icon: Nullable<EmbedImage>.value(EmbedImage(
                                blurhash: .null,
                                height: .null,
                                url: "url",
                                width: .null
                            )),
                            text: "text"
                        )),
                        image: Nullable<EmbedImage>.value(EmbedImage(
                            blurhash: Nullable<String>.value("blurhash"),
                            height: Nullable<Int>.value(1),
                            url: "url",
                            width: Nullable<Int>.value(1)
                        )),
                        thumbnail: Nullable<EmbedImage>.value(EmbedImage(
                            blurhash: Nullable<String>.value("blurhash"),
                            height: Nullable<Int>.value(1),
                            url: "url",
                            width: Nullable<Int>.value(1)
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
                            icon: Nullable<EmbedImage>.value(EmbedImage(
                                blurhash: .null,
                                height: .null,
                                url: "url",
                                width: .null
                            )),
                            text: "text"
                        )),
                        image: Nullable<EmbedImage>.value(EmbedImage(
                            blurhash: Nullable<String>.value("blurhash"),
                            height: Nullable<Int>.value(1),
                            url: "url",
                            width: Nullable<Int>.value(1)
                        )),
                        thumbnail: Nullable<EmbedImage>.value(EmbedImage(
                            blurhash: Nullable<String>.value("blurhash"),
                            height: Nullable<Int>.value(1),
                            url: "url",
                            width: Nullable<Int>.value(1)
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
                            description: Nullable<String>.value("description"),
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
                            description: Nullable<String>.value("description"),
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
                    authorUserId: .null,
                    automation: .null,
                    channelId: "channel_id",
                    content: .null,
                    createdAt: "created_at",
                    customAuthor: .null,
                    deletedAt: .null,
                    edited: true,
                    embeds: [],
                    externalMessage: .null,
                    gifs: [],
                    id: "id",
                    linkPreviews: [],
                    mentionedUserIds: [],
                    messageType: ChatMessageMessageType.regular,
                    pinned: true,
                    plainContent: .null,
                    poll: .null,
                    reactionCounts: [],
                    replyCount: 1,
                    replyingToMessageId: .null,
                    replyingToUserId: .null,
                    updatedAt: "updated_at",
                    viewCount: .null
                ))),
                replyingToMessageId: Nullable<String>.value("replying_to_message_id"),
                replyingToUserId: Nullable<String>.value("replying_to_user_id"),
                updatedAt: "updated_at",
                viewCount: Nullable<Int>.value(1)
            ))),
            replyingToMessageId: Nullable<String>.value("replying_to_message_id"),
            replyingToUserId: Nullable<String>.value("replying_to_user_id"),
            updatedAt: "updated_at",
            viewCount: Nullable<Int>.value(1)
        )
        let response = try await client.messages.vote(
            id: "id",
            request: .init(pollOptionId: "poll_option_id"),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }
}
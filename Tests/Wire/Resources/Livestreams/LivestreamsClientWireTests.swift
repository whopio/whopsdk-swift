import Foundation
import Testing
import WhopSDK

@Suite("LivestreamsClient Wire Tests") struct LivestreamsClientWireTests {
    @Test func list1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "data": [
                    {
                      "bounty_submission_id": "bounty_submission_id",
                      "created_at": "2026-01-01T12:00:00.000Z",
                      "ended_at": "2026-01-01T12:00:00.000Z",
                      "experience_id": "exp_xxxxxxxxxxxxxx",
                      "host": {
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
                      "id": "lfeed_xxxxxxxxxxxxxxxxxxxxxx",
                      "live_reactions_enabled": true,
                      "opens_at": "2026-01-01T12:00:00.000Z",
                      "pinned_at": "2026-01-01T12:00:00.000Z",
                      "recap": {
                        "chat": {
                          "chatter_count": 87,
                          "message_count": 412,
                          "per_minute": [
                            4
                          ]
                        },
                        "moments": [
                          {
                            "description": "Marcus demonstrated a ceramic coating and answered questions about booking a detail.",
                            "end_offset_seconds": 1461,
                            "message": {
                              "content": "How do I book a ceramic coating?",
                              "id": "post_xxxxxxxxxxxxxxxxxxxxxx",
                              "user_name": "Dana Whitfield"
                            },
                            "offset_seconds": 1412,
                            "thumbnail_url": "https://img.whop.com/livestream-moment.jpeg",
                            "title": "Marcus demonstrates the ceramic coating process"
                          }
                        ],
                        "status": "pending"
                      },
                      "recording_started_at": "2026-01-01T12:00:00.000Z",
                      "recording_status": "recording",
                      "recording_url": "https://whop-livestreams-example.s3.amazonaws.com/room/lfeed_xxxxxxxxxxxxxxxxxxxxxx.mp4",
                      "scheduled_at": "2026-01-01T12:00:00.000Z",
                      "started_at": "2026-01-01T12:00:00.000Z",
                      "status": "scheduled",
                      "thumbnail_url": "https://img.whop.com/livestreams/lfeed_xxxxxxxxxxxxxxxxxxxxxx.jpg",
                      "title": "Live detail: ceramic coating"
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
        let expectedResponse = ListLivestreamsResponse(
            data: [
                Livestream(
                    bountySubmissionId: Nullable<String>.value("bounty_submission_id"),
                    createdAt: "2026-01-01T12:00:00.000Z",
                    endedAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
                    experienceId: Nullable<String>.value("exp_xxxxxxxxxxxxxx"),
                    host: Nullable<UserSummary>.value(UserSummary(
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
                    id: "lfeed_xxxxxxxxxxxxxxxxxxxxxx",
                    liveReactionsEnabled: true,
                    opensAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
                    pinnedAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
                    recap: Optional(LivestreamRecap(
                        chat: Nullable<LivestreamRecapChat>.value(LivestreamRecapChat(
                            chatterCount: 87,
                            messageCount: 412,
                            perMinute: [
                                4
                            ]
                        )),
                        moments: [
                            LivestreamRecapMoment(
                                description: "Marcus demonstrated a ceramic coating and answered questions about booking a detail.",
                                endOffsetSeconds: 1461,
                                message: LivestreamRecapMessage(
                                    content: "How do I book a ceramic coating?",
                                    id: "post_xxxxxxxxxxxxxxxxxxxxxx",
                                    userName: Nullable<String>.value("Dana Whitfield")
                                ),
                                offsetSeconds: 1412,
                                thumbnailUrl: Nullable<String>.value("https://img.whop.com/livestream-moment.jpeg"),
                                title: "Marcus demonstrates the ceramic coating process"
                            )
                        ],
                        status: LivestreamRecapStatus.pending
                    )),
                    recordingStartedAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
                    recordingStatus: Nullable<LivestreamRecordingStatus>.value(LivestreamRecordingStatus.recording),
                    recordingUrl: Nullable<String>.value("https://whop-livestreams-example.s3.amazonaws.com/room/lfeed_xxxxxxxxxxxxxxxxxxxxxx.mp4"),
                    scheduledAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
                    startedAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
                    status: LivestreamStatus.scheduled,
                    thumbnailUrl: Nullable<String>.value("https://img.whop.com/livestreams/lfeed_xxxxxxxxxxxxxxxxxxxxxx.jpg"),
                    title: "Live detail: ceramic coating"
                )
            ],
            pageInfo: ListLivestreamsResponsePageInfo(
                endCursor: Nullable<String>.value("end_cursor"),
                hasNextPage: false,
                hasPreviousPage: false,
                startCursor: Nullable<String>.value("WyJjdXJzb3IiLDFd"),
                totalCount: Nullable<Int>.value(1),
                totalCountCapped: true
            )
        )
        let response = try await client.livestreams.list(requestOptions: RequestOptions(additionalHeaders: stub.headers))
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
                      "bounty_submission_id": "bounty_submission_id",
                      "created_at": "created_at",
                      "ended_at": "ended_at",
                      "experience_id": "experience_id",
                      "host": {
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
                      "id": "id",
                      "live_reactions_enabled": true,
                      "opens_at": "opens_at",
                      "pinned_at": "pinned_at",
                      "recap": {
                        "chat": {
                          "chatter_count": 1,
                          "message_count": 1,
                          "per_minute": [
                            1,
                            1
                          ]
                        },
                        "moments": [
                          {
                            "description": "description",
                            "end_offset_seconds": 1,
                            "message": {
                              "content": "content",
                              "id": "id",
                              "user_name": "user_name"
                            },
                            "offset_seconds": 1,
                            "thumbnail_url": "thumbnail_url",
                            "title": "title"
                          },
                          {
                            "description": "description",
                            "end_offset_seconds": 1,
                            "message": {
                              "content": "content",
                              "id": "id",
                              "user_name": "user_name"
                            },
                            "offset_seconds": 1,
                            "thumbnail_url": "thumbnail_url",
                            "title": "title"
                          }
                        ],
                        "status": "pending"
                      },
                      "recording_started_at": "recording_started_at",
                      "recording_status": "recording",
                      "recording_url": "recording_url",
                      "scheduled_at": "scheduled_at",
                      "started_at": "started_at",
                      "status": "scheduled",
                      "thumbnail_url": "thumbnail_url",
                      "title": "title"
                    },
                    {
                      "bounty_submission_id": "bounty_submission_id",
                      "created_at": "created_at",
                      "ended_at": "ended_at",
                      "experience_id": "experience_id",
                      "host": {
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
                      "id": "id",
                      "live_reactions_enabled": true,
                      "opens_at": "opens_at",
                      "pinned_at": "pinned_at",
                      "recap": {
                        "chat": {
                          "chatter_count": 1,
                          "message_count": 1,
                          "per_minute": [
                            1,
                            1
                          ]
                        },
                        "moments": [
                          {
                            "description": "description",
                            "end_offset_seconds": 1,
                            "message": {
                              "content": "content",
                              "id": "id",
                              "user_name": "user_name"
                            },
                            "offset_seconds": 1,
                            "thumbnail_url": "thumbnail_url",
                            "title": "title"
                          },
                          {
                            "description": "description",
                            "end_offset_seconds": 1,
                            "message": {
                              "content": "content",
                              "id": "id",
                              "user_name": "user_name"
                            },
                            "offset_seconds": 1,
                            "thumbnail_url": "thumbnail_url",
                            "title": "title"
                          }
                        ],
                        "status": "pending"
                      },
                      "recording_started_at": "recording_started_at",
                      "recording_status": "recording",
                      "recording_url": "recording_url",
                      "scheduled_at": "scheduled_at",
                      "started_at": "started_at",
                      "status": "scheduled",
                      "thumbnail_url": "thumbnail_url",
                      "title": "title"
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
        let expectedResponse = ListLivestreamsResponse(
            data: [
                Livestream(
                    bountySubmissionId: Nullable<String>.value("bounty_submission_id"),
                    createdAt: "created_at",
                    endedAt: Nullable<String>.value("ended_at"),
                    experienceId: Nullable<String>.value("experience_id"),
                    host: Nullable<UserSummary>.value(UserSummary(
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
                    id: "id",
                    liveReactionsEnabled: true,
                    opensAt: Nullable<String>.value("opens_at"),
                    pinnedAt: Nullable<String>.value("pinned_at"),
                    recap: Optional(LivestreamRecap(
                        chat: Nullable<LivestreamRecapChat>.value(LivestreamRecapChat(
                            chatterCount: 1,
                            messageCount: 1,
                            perMinute: [
                                1,
                                1
                            ]
                        )),
                        moments: [
                            LivestreamRecapMoment(
                                description: "description",
                                endOffsetSeconds: 1,
                                message: LivestreamRecapMessage(
                                    content: "content",
                                    id: "id",
                                    userName: Nullable<String>.value("user_name")
                                ),
                                offsetSeconds: 1,
                                thumbnailUrl: Nullable<String>.value("thumbnail_url"),
                                title: "title"
                            ),
                            LivestreamRecapMoment(
                                description: "description",
                                endOffsetSeconds: 1,
                                message: LivestreamRecapMessage(
                                    content: "content",
                                    id: "id",
                                    userName: Nullable<String>.value("user_name")
                                ),
                                offsetSeconds: 1,
                                thumbnailUrl: Nullable<String>.value("thumbnail_url"),
                                title: "title"
                            )
                        ],
                        status: LivestreamRecapStatus.pending
                    )),
                    recordingStartedAt: Nullable<String>.value("recording_started_at"),
                    recordingStatus: Nullable<LivestreamRecordingStatus>.value(LivestreamRecordingStatus.recording),
                    recordingUrl: Nullable<String>.value("recording_url"),
                    scheduledAt: Nullable<String>.value("scheduled_at"),
                    startedAt: Nullable<String>.value("started_at"),
                    status: LivestreamStatus.scheduled,
                    thumbnailUrl: Nullable<String>.value("thumbnail_url"),
                    title: "title"
                ),
                Livestream(
                    bountySubmissionId: Nullable<String>.value("bounty_submission_id"),
                    createdAt: "created_at",
                    endedAt: Nullable<String>.value("ended_at"),
                    experienceId: Nullable<String>.value("experience_id"),
                    host: Nullable<UserSummary>.value(UserSummary(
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
                    id: "id",
                    liveReactionsEnabled: true,
                    opensAt: Nullable<String>.value("opens_at"),
                    pinnedAt: Nullable<String>.value("pinned_at"),
                    recap: Optional(LivestreamRecap(
                        chat: Nullable<LivestreamRecapChat>.value(LivestreamRecapChat(
                            chatterCount: 1,
                            messageCount: 1,
                            perMinute: [
                                1,
                                1
                            ]
                        )),
                        moments: [
                            LivestreamRecapMoment(
                                description: "description",
                                endOffsetSeconds: 1,
                                message: LivestreamRecapMessage(
                                    content: "content",
                                    id: "id",
                                    userName: Nullable<String>.value("user_name")
                                ),
                                offsetSeconds: 1,
                                thumbnailUrl: Nullable<String>.value("thumbnail_url"),
                                title: "title"
                            ),
                            LivestreamRecapMoment(
                                description: "description",
                                endOffsetSeconds: 1,
                                message: LivestreamRecapMessage(
                                    content: "content",
                                    id: "id",
                                    userName: Nullable<String>.value("user_name")
                                ),
                                offsetSeconds: 1,
                                thumbnailUrl: Nullable<String>.value("thumbnail_url"),
                                title: "title"
                            )
                        ],
                        status: LivestreamRecapStatus.pending
                    )),
                    recordingStartedAt: Nullable<String>.value("recording_started_at"),
                    recordingStatus: Nullable<LivestreamRecordingStatus>.value(LivestreamRecordingStatus.recording),
                    recordingUrl: Nullable<String>.value("recording_url"),
                    scheduledAt: Nullable<String>.value("scheduled_at"),
                    startedAt: Nullable<String>.value("started_at"),
                    status: LivestreamStatus.scheduled,
                    thumbnailUrl: Nullable<String>.value("thumbnail_url"),
                    title: "title"
                )
            ],
            pageInfo: ListLivestreamsResponsePageInfo(
                endCursor: Nullable<String>.value("end_cursor"),
                hasNextPage: true,
                hasPreviousPage: true,
                startCursor: Nullable<String>.value("start_cursor"),
                totalCount: Nullable<Int>.value(1),
                totalCountCapped: true
            )
        )
        let response = try await client.livestreams.list(requestOptions: RequestOptions(additionalHeaders: stub.headers))
        try #require(response == expectedResponse)
    }

    @Test func create1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "bounty_submission_id": "bounty_submission_id",
                  "created_at": "2026-01-01T12:00:00.000Z",
                  "ended_at": "2026-01-01T12:00:00.000Z",
                  "experience_id": "exp_xxxxxxxxxxxxxx",
                  "host": {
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
                  "id": "lfeed_xxxxxxxxxxxxxxxxxxxxxx",
                  "live_reactions_enabled": true,
                  "opens_at": "2026-01-01T12:00:00.000Z",
                  "pinned_at": "2026-01-01T12:00:00.000Z",
                  "recap": {
                    "chat": {
                      "chatter_count": 87,
                      "message_count": 412,
                      "per_minute": [
                        4
                      ]
                    },
                    "moments": [
                      {
                        "description": "Marcus demonstrated a ceramic coating and answered questions about booking a detail.",
                        "end_offset_seconds": 1461,
                        "message": {
                          "content": "How do I book a ceramic coating?",
                          "id": "post_xxxxxxxxxxxxxxxxxxxxxx",
                          "user_name": "Dana Whitfield"
                        },
                        "offset_seconds": 1412,
                        "thumbnail_url": "https://img.whop.com/livestream-moment.jpeg",
                        "title": "Marcus demonstrates the ceramic coating process"
                      }
                    ],
                    "status": "pending"
                  },
                  "recording_started_at": "2026-01-01T12:00:00.000Z",
                  "recording_status": "recording",
                  "recording_url": "https://whop-livestreams-example.s3.amazonaws.com/room/lfeed_xxxxxxxxxxxxxxxxxxxxxx.mp4",
                  "scheduled_at": "2026-01-01T12:00:00.000Z",
                  "started_at": "2026-01-01T12:00:00.000Z",
                  "status": "scheduled",
                  "thumbnail_url": "https://img.whop.com/livestreams/lfeed_xxxxxxxxxxxxxxxxxxxxxx.jpg",
                  "title": "Live detail: ceramic coating"
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = Livestream(
            bountySubmissionId: Nullable<String>.value("bounty_submission_id"),
            createdAt: "2026-01-01T12:00:00.000Z",
            endedAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            experienceId: Nullable<String>.value("exp_xxxxxxxxxxxxxx"),
            host: Nullable<UserSummary>.value(UserSummary(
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
            id: "lfeed_xxxxxxxxxxxxxxxxxxxxxx",
            liveReactionsEnabled: true,
            opensAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            pinnedAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            recap: Optional(LivestreamRecap(
                chat: Nullable<LivestreamRecapChat>.value(LivestreamRecapChat(
                    chatterCount: 87,
                    messageCount: 412,
                    perMinute: [
                        4
                    ]
                )),
                moments: [
                    LivestreamRecapMoment(
                        description: "Marcus demonstrated a ceramic coating and answered questions about booking a detail.",
                        endOffsetSeconds: 1461,
                        message: LivestreamRecapMessage(
                            content: "How do I book a ceramic coating?",
                            id: "post_xxxxxxxxxxxxxxxxxxxxxx",
                            userName: Nullable<String>.value("Dana Whitfield")
                        ),
                        offsetSeconds: 1412,
                        thumbnailUrl: Nullable<String>.value("https://img.whop.com/livestream-moment.jpeg"),
                        title: "Marcus demonstrates the ceramic coating process"
                    )
                ],
                status: LivestreamRecapStatus.pending
            )),
            recordingStartedAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            recordingStatus: Nullable<LivestreamRecordingStatus>.value(LivestreamRecordingStatus.recording),
            recordingUrl: Nullable<String>.value("https://whop-livestreams-example.s3.amazonaws.com/room/lfeed_xxxxxxxxxxxxxxxxxxxxxx.mp4"),
            scheduledAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            startedAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            status: LivestreamStatus.scheduled,
            thumbnailUrl: Nullable<String>.value("https://img.whop.com/livestreams/lfeed_xxxxxxxxxxxxxxxxxxxxxx.jpg"),
            title: "Live detail: ceramic coating"
        )
        let response = try await client.livestreams.create(
            request: .init(
                experienceId: "exp_xxxxxxxxxxxxxx",
                title: "Ceramic coating walkthrough"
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
                  "bounty_submission_id": "bounty_submission_id",
                  "created_at": "created_at",
                  "ended_at": "ended_at",
                  "experience_id": "experience_id",
                  "host": {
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
                  "id": "id",
                  "live_reactions_enabled": true,
                  "opens_at": "opens_at",
                  "pinned_at": "pinned_at",
                  "recap": {
                    "chat": {
                      "chatter_count": 1,
                      "message_count": 1,
                      "per_minute": [
                        1,
                        1
                      ]
                    },
                    "moments": [
                      {
                        "description": "description",
                        "end_offset_seconds": 1,
                        "message": {
                          "content": "content",
                          "id": "id",
                          "user_name": "user_name"
                        },
                        "offset_seconds": 1,
                        "thumbnail_url": "thumbnail_url",
                        "title": "title"
                      },
                      {
                        "description": "description",
                        "end_offset_seconds": 1,
                        "message": {
                          "content": "content",
                          "id": "id",
                          "user_name": "user_name"
                        },
                        "offset_seconds": 1,
                        "thumbnail_url": "thumbnail_url",
                        "title": "title"
                      }
                    ],
                    "status": "pending"
                  },
                  "recording_started_at": "recording_started_at",
                  "recording_status": "recording",
                  "recording_url": "recording_url",
                  "scheduled_at": "scheduled_at",
                  "started_at": "started_at",
                  "status": "scheduled",
                  "thumbnail_url": "thumbnail_url",
                  "title": "title"
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = Livestream(
            bountySubmissionId: Nullable<String>.value("bounty_submission_id"),
            createdAt: "created_at",
            endedAt: Nullable<String>.value("ended_at"),
            experienceId: Nullable<String>.value("experience_id"),
            host: Nullable<UserSummary>.value(UserSummary(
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
            id: "id",
            liveReactionsEnabled: true,
            opensAt: Nullable<String>.value("opens_at"),
            pinnedAt: Nullable<String>.value("pinned_at"),
            recap: Optional(LivestreamRecap(
                chat: Nullable<LivestreamRecapChat>.value(LivestreamRecapChat(
                    chatterCount: 1,
                    messageCount: 1,
                    perMinute: [
                        1,
                        1
                    ]
                )),
                moments: [
                    LivestreamRecapMoment(
                        description: "description",
                        endOffsetSeconds: 1,
                        message: LivestreamRecapMessage(
                            content: "content",
                            id: "id",
                            userName: Nullable<String>.value("user_name")
                        ),
                        offsetSeconds: 1,
                        thumbnailUrl: Nullable<String>.value("thumbnail_url"),
                        title: "title"
                    ),
                    LivestreamRecapMoment(
                        description: "description",
                        endOffsetSeconds: 1,
                        message: LivestreamRecapMessage(
                            content: "content",
                            id: "id",
                            userName: Nullable<String>.value("user_name")
                        ),
                        offsetSeconds: 1,
                        thumbnailUrl: Nullable<String>.value("thumbnail_url"),
                        title: "title"
                    )
                ],
                status: LivestreamRecapStatus.pending
            )),
            recordingStartedAt: Nullable<String>.value("recording_started_at"),
            recordingStatus: Nullable<LivestreamRecordingStatus>.value(LivestreamRecordingStatus.recording),
            recordingUrl: Nullable<String>.value("recording_url"),
            scheduledAt: Nullable<String>.value("scheduled_at"),
            startedAt: Nullable<String>.value("started_at"),
            status: LivestreamStatus.scheduled,
            thumbnailUrl: Nullable<String>.value("thumbnail_url"),
            title: "title"
        )
        let response = try await client.livestreams.create(
            request: .init(
                experienceId: "experience_id",
                title: "title"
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
                  "bounty_submission_id": "bounty_submission_id",
                  "created_at": "2026-01-01T12:00:00.000Z",
                  "ended_at": "2026-01-01T12:00:00.000Z",
                  "experience_id": "exp_xxxxxxxxxxxxxx",
                  "host": {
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
                  "id": "lfeed_xxxxxxxxxxxxxxxxxxxxxx",
                  "live_reactions_enabled": true,
                  "opens_at": "2026-01-01T12:00:00.000Z",
                  "pinned_at": "2026-01-01T12:00:00.000Z",
                  "recap": {
                    "chat": {
                      "chatter_count": 87,
                      "message_count": 412,
                      "per_minute": [
                        4
                      ]
                    },
                    "moments": [
                      {
                        "description": "Marcus demonstrated a ceramic coating and answered questions about booking a detail.",
                        "end_offset_seconds": 1461,
                        "message": {
                          "content": "How do I book a ceramic coating?",
                          "id": "post_xxxxxxxxxxxxxxxxxxxxxx",
                          "user_name": "Dana Whitfield"
                        },
                        "offset_seconds": 1412,
                        "thumbnail_url": "https://img.whop.com/livestream-moment.jpeg",
                        "title": "Marcus demonstrates the ceramic coating process"
                      }
                    ],
                    "status": "pending"
                  },
                  "recording_started_at": "2026-01-01T12:00:00.000Z",
                  "recording_status": "recording",
                  "recording_url": "https://whop-livestreams-example.s3.amazonaws.com/room/lfeed_xxxxxxxxxxxxxxxxxxxxxx.mp4",
                  "scheduled_at": "2026-01-01T12:00:00.000Z",
                  "started_at": "2026-01-01T12:00:00.000Z",
                  "status": "scheduled",
                  "thumbnail_url": "https://img.whop.com/livestreams/lfeed_xxxxxxxxxxxxxxxxxxxxxx.jpg",
                  "title": "Live detail: ceramic coating"
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = Livestream(
            bountySubmissionId: Nullable<String>.value("bounty_submission_id"),
            createdAt: "2026-01-01T12:00:00.000Z",
            endedAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            experienceId: Nullable<String>.value("exp_xxxxxxxxxxxxxx"),
            host: Nullable<UserSummary>.value(UserSummary(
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
            id: "lfeed_xxxxxxxxxxxxxxxxxxxxxx",
            liveReactionsEnabled: true,
            opensAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            pinnedAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            recap: Optional(LivestreamRecap(
                chat: Nullable<LivestreamRecapChat>.value(LivestreamRecapChat(
                    chatterCount: 87,
                    messageCount: 412,
                    perMinute: [
                        4
                    ]
                )),
                moments: [
                    LivestreamRecapMoment(
                        description: "Marcus demonstrated a ceramic coating and answered questions about booking a detail.",
                        endOffsetSeconds: 1461,
                        message: LivestreamRecapMessage(
                            content: "How do I book a ceramic coating?",
                            id: "post_xxxxxxxxxxxxxxxxxxxxxx",
                            userName: Nullable<String>.value("Dana Whitfield")
                        ),
                        offsetSeconds: 1412,
                        thumbnailUrl: Nullable<String>.value("https://img.whop.com/livestream-moment.jpeg"),
                        title: "Marcus demonstrates the ceramic coating process"
                    )
                ],
                status: LivestreamRecapStatus.pending
            )),
            recordingStartedAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            recordingStatus: Nullable<LivestreamRecordingStatus>.value(LivestreamRecordingStatus.recording),
            recordingUrl: Nullable<String>.value("https://whop-livestreams-example.s3.amazonaws.com/room/lfeed_xxxxxxxxxxxxxxxxxxxxxx.mp4"),
            scheduledAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            startedAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            status: LivestreamStatus.scheduled,
            thumbnailUrl: Nullable<String>.value("https://img.whop.com/livestreams/lfeed_xxxxxxxxxxxxxxxxxxxxxx.jpg"),
            title: "Live detail: ceramic coating"
        )
        let response = try await client.livestreams.retrieve(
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
                  "bounty_submission_id": "bounty_submission_id",
                  "created_at": "created_at",
                  "ended_at": "ended_at",
                  "experience_id": "experience_id",
                  "host": {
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
                  "id": "id",
                  "live_reactions_enabled": true,
                  "opens_at": "opens_at",
                  "pinned_at": "pinned_at",
                  "recap": {
                    "chat": {
                      "chatter_count": 1,
                      "message_count": 1,
                      "per_minute": [
                        1,
                        1
                      ]
                    },
                    "moments": [
                      {
                        "description": "description",
                        "end_offset_seconds": 1,
                        "message": {
                          "content": "content",
                          "id": "id",
                          "user_name": "user_name"
                        },
                        "offset_seconds": 1,
                        "thumbnail_url": "thumbnail_url",
                        "title": "title"
                      },
                      {
                        "description": "description",
                        "end_offset_seconds": 1,
                        "message": {
                          "content": "content",
                          "id": "id",
                          "user_name": "user_name"
                        },
                        "offset_seconds": 1,
                        "thumbnail_url": "thumbnail_url",
                        "title": "title"
                      }
                    ],
                    "status": "pending"
                  },
                  "recording_started_at": "recording_started_at",
                  "recording_status": "recording",
                  "recording_url": "recording_url",
                  "scheduled_at": "scheduled_at",
                  "started_at": "started_at",
                  "status": "scheduled",
                  "thumbnail_url": "thumbnail_url",
                  "title": "title"
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = Livestream(
            bountySubmissionId: Nullable<String>.value("bounty_submission_id"),
            createdAt: "created_at",
            endedAt: Nullable<String>.value("ended_at"),
            experienceId: Nullable<String>.value("experience_id"),
            host: Nullable<UserSummary>.value(UserSummary(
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
            id: "id",
            liveReactionsEnabled: true,
            opensAt: Nullable<String>.value("opens_at"),
            pinnedAt: Nullable<String>.value("pinned_at"),
            recap: Optional(LivestreamRecap(
                chat: Nullable<LivestreamRecapChat>.value(LivestreamRecapChat(
                    chatterCount: 1,
                    messageCount: 1,
                    perMinute: [
                        1,
                        1
                    ]
                )),
                moments: [
                    LivestreamRecapMoment(
                        description: "description",
                        endOffsetSeconds: 1,
                        message: LivestreamRecapMessage(
                            content: "content",
                            id: "id",
                            userName: Nullable<String>.value("user_name")
                        ),
                        offsetSeconds: 1,
                        thumbnailUrl: Nullable<String>.value("thumbnail_url"),
                        title: "title"
                    ),
                    LivestreamRecapMoment(
                        description: "description",
                        endOffsetSeconds: 1,
                        message: LivestreamRecapMessage(
                            content: "content",
                            id: "id",
                            userName: Nullable<String>.value("user_name")
                        ),
                        offsetSeconds: 1,
                        thumbnailUrl: Nullable<String>.value("thumbnail_url"),
                        title: "title"
                    )
                ],
                status: LivestreamRecapStatus.pending
            )),
            recordingStartedAt: Nullable<String>.value("recording_started_at"),
            recordingStatus: Nullable<LivestreamRecordingStatus>.value(LivestreamRecordingStatus.recording),
            recordingUrl: Nullable<String>.value("recording_url"),
            scheduledAt: Nullable<String>.value("scheduled_at"),
            startedAt: Nullable<String>.value("started_at"),
            status: LivestreamStatus.scheduled,
            thumbnailUrl: Nullable<String>.value("thumbnail_url"),
            title: "title"
        )
        let response = try await client.livestreams.retrieve(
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
                  "id": "lfeed_xxxxxxxxxxxxxxxxxxxxxx"
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = DeleteLivestreamsResponse(
            deleted: true,
            id: "lfeed_xxxxxxxxxxxxxxxxxxxxxx"
        )
        let response = try await client.livestreams.delete(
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
        let expectedResponse = DeleteLivestreamsResponse(
            deleted: true,
            id: "id"
        )
        let response = try await client.livestreams.delete(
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
                  "bounty_submission_id": "bounty_submission_id",
                  "created_at": "2026-01-01T12:00:00.000Z",
                  "ended_at": "2026-01-01T12:00:00.000Z",
                  "experience_id": "exp_xxxxxxxxxxxxxx",
                  "host": {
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
                  "id": "lfeed_xxxxxxxxxxxxxxxxxxxxxx",
                  "live_reactions_enabled": true,
                  "opens_at": "2026-01-01T12:00:00.000Z",
                  "pinned_at": "2026-01-01T12:00:00.000Z",
                  "recap": {
                    "chat": {
                      "chatter_count": 87,
                      "message_count": 412,
                      "per_minute": [
                        4
                      ]
                    },
                    "moments": [
                      {
                        "description": "Marcus demonstrated a ceramic coating and answered questions about booking a detail.",
                        "end_offset_seconds": 1461,
                        "message": {
                          "content": "How do I book a ceramic coating?",
                          "id": "post_xxxxxxxxxxxxxxxxxxxxxx",
                          "user_name": "Dana Whitfield"
                        },
                        "offset_seconds": 1412,
                        "thumbnail_url": "https://img.whop.com/livestream-moment.jpeg",
                        "title": "Marcus demonstrates the ceramic coating process"
                      }
                    ],
                    "status": "pending"
                  },
                  "recording_started_at": "2026-01-01T12:00:00.000Z",
                  "recording_status": "recording",
                  "recording_url": "https://whop-livestreams-example.s3.amazonaws.com/room/lfeed_xxxxxxxxxxxxxxxxxxxxxx.mp4",
                  "scheduled_at": "2026-01-01T12:00:00.000Z",
                  "started_at": "2026-01-01T12:00:00.000Z",
                  "status": "scheduled",
                  "thumbnail_url": "https://img.whop.com/livestreams/lfeed_xxxxxxxxxxxxxxxxxxxxxx.jpg",
                  "title": "Live detail: ceramic coating"
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = Livestream(
            bountySubmissionId: Nullable<String>.value("bounty_submission_id"),
            createdAt: "2026-01-01T12:00:00.000Z",
            endedAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            experienceId: Nullable<String>.value("exp_xxxxxxxxxxxxxx"),
            host: Nullable<UserSummary>.value(UserSummary(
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
            id: "lfeed_xxxxxxxxxxxxxxxxxxxxxx",
            liveReactionsEnabled: true,
            opensAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            pinnedAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            recap: Optional(LivestreamRecap(
                chat: Nullable<LivestreamRecapChat>.value(LivestreamRecapChat(
                    chatterCount: 87,
                    messageCount: 412,
                    perMinute: [
                        4
                    ]
                )),
                moments: [
                    LivestreamRecapMoment(
                        description: "Marcus demonstrated a ceramic coating and answered questions about booking a detail.",
                        endOffsetSeconds: 1461,
                        message: LivestreamRecapMessage(
                            content: "How do I book a ceramic coating?",
                            id: "post_xxxxxxxxxxxxxxxxxxxxxx",
                            userName: Nullable<String>.value("Dana Whitfield")
                        ),
                        offsetSeconds: 1412,
                        thumbnailUrl: Nullable<String>.value("https://img.whop.com/livestream-moment.jpeg"),
                        title: "Marcus demonstrates the ceramic coating process"
                    )
                ],
                status: LivestreamRecapStatus.pending
            )),
            recordingStartedAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            recordingStatus: Nullable<LivestreamRecordingStatus>.value(LivestreamRecordingStatus.recording),
            recordingUrl: Nullable<String>.value("https://whop-livestreams-example.s3.amazonaws.com/room/lfeed_xxxxxxxxxxxxxxxxxxxxxx.mp4"),
            scheduledAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            startedAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            status: LivestreamStatus.scheduled,
            thumbnailUrl: Nullable<String>.value("https://img.whop.com/livestreams/lfeed_xxxxxxxxxxxxxxxxxxxxxx.jpg"),
            title: "Live detail: ceramic coating"
        )
        let response = try await client.livestreams.update(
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
                  "bounty_submission_id": "bounty_submission_id",
                  "created_at": "created_at",
                  "ended_at": "ended_at",
                  "experience_id": "experience_id",
                  "host": {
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
                  "id": "id",
                  "live_reactions_enabled": true,
                  "opens_at": "opens_at",
                  "pinned_at": "pinned_at",
                  "recap": {
                    "chat": {
                      "chatter_count": 1,
                      "message_count": 1,
                      "per_minute": [
                        1,
                        1
                      ]
                    },
                    "moments": [
                      {
                        "description": "description",
                        "end_offset_seconds": 1,
                        "message": {
                          "content": "content",
                          "id": "id",
                          "user_name": "user_name"
                        },
                        "offset_seconds": 1,
                        "thumbnail_url": "thumbnail_url",
                        "title": "title"
                      },
                      {
                        "description": "description",
                        "end_offset_seconds": 1,
                        "message": {
                          "content": "content",
                          "id": "id",
                          "user_name": "user_name"
                        },
                        "offset_seconds": 1,
                        "thumbnail_url": "thumbnail_url",
                        "title": "title"
                      }
                    ],
                    "status": "pending"
                  },
                  "recording_started_at": "recording_started_at",
                  "recording_status": "recording",
                  "recording_url": "recording_url",
                  "scheduled_at": "scheduled_at",
                  "started_at": "started_at",
                  "status": "scheduled",
                  "thumbnail_url": "thumbnail_url",
                  "title": "title"
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = Livestream(
            bountySubmissionId: Nullable<String>.value("bounty_submission_id"),
            createdAt: "created_at",
            endedAt: Nullable<String>.value("ended_at"),
            experienceId: Nullable<String>.value("experience_id"),
            host: Nullable<UserSummary>.value(UserSummary(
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
            id: "id",
            liveReactionsEnabled: true,
            opensAt: Nullable<String>.value("opens_at"),
            pinnedAt: Nullable<String>.value("pinned_at"),
            recap: Optional(LivestreamRecap(
                chat: Nullable<LivestreamRecapChat>.value(LivestreamRecapChat(
                    chatterCount: 1,
                    messageCount: 1,
                    perMinute: [
                        1,
                        1
                    ]
                )),
                moments: [
                    LivestreamRecapMoment(
                        description: "description",
                        endOffsetSeconds: 1,
                        message: LivestreamRecapMessage(
                            content: "content",
                            id: "id",
                            userName: Nullable<String>.value("user_name")
                        ),
                        offsetSeconds: 1,
                        thumbnailUrl: Nullable<String>.value("thumbnail_url"),
                        title: "title"
                    ),
                    LivestreamRecapMoment(
                        description: "description",
                        endOffsetSeconds: 1,
                        message: LivestreamRecapMessage(
                            content: "content",
                            id: "id",
                            userName: Nullable<String>.value("user_name")
                        ),
                        offsetSeconds: 1,
                        thumbnailUrl: Nullable<String>.value("thumbnail_url"),
                        title: "title"
                    )
                ],
                status: LivestreamRecapStatus.pending
            )),
            recordingStartedAt: Nullable<String>.value("recording_started_at"),
            recordingStatus: Nullable<LivestreamRecordingStatus>.value(LivestreamRecordingStatus.recording),
            recordingUrl: Nullable<String>.value("recording_url"),
            scheduledAt: Nullable<String>.value("scheduled_at"),
            startedAt: Nullable<String>.value("started_at"),
            status: LivestreamStatus.scheduled,
            thumbnailUrl: Nullable<String>.value("thumbnail_url"),
            title: "title"
        )
        let response = try await client.livestreams.update(
            id: "id",
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func addCoHost1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "bounty_submission_id": "bounty_submission_id",
                  "created_at": "2026-01-01T12:00:00.000Z",
                  "ended_at": "2026-01-01T12:00:00.000Z",
                  "experience_id": "exp_xxxxxxxxxxxxxx",
                  "host": {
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
                  "id": "lfeed_xxxxxxxxxxxxxxxxxxxxxx",
                  "live_reactions_enabled": true,
                  "opens_at": "2026-01-01T12:00:00.000Z",
                  "pinned_at": "2026-01-01T12:00:00.000Z",
                  "recap": {
                    "chat": {
                      "chatter_count": 87,
                      "message_count": 412,
                      "per_minute": [
                        4
                      ]
                    },
                    "moments": [
                      {
                        "description": "Marcus demonstrated a ceramic coating and answered questions about booking a detail.",
                        "end_offset_seconds": 1461,
                        "message": {
                          "content": "How do I book a ceramic coating?",
                          "id": "post_xxxxxxxxxxxxxxxxxxxxxx",
                          "user_name": "Dana Whitfield"
                        },
                        "offset_seconds": 1412,
                        "thumbnail_url": "https://img.whop.com/livestream-moment.jpeg",
                        "title": "Marcus demonstrates the ceramic coating process"
                      }
                    ],
                    "status": "pending"
                  },
                  "recording_started_at": "2026-01-01T12:00:00.000Z",
                  "recording_status": "recording",
                  "recording_url": "https://whop-livestreams-example.s3.amazonaws.com/room/lfeed_xxxxxxxxxxxxxxxxxxxxxx.mp4",
                  "scheduled_at": "2026-01-01T12:00:00.000Z",
                  "started_at": "2026-01-01T12:00:00.000Z",
                  "status": "scheduled",
                  "thumbnail_url": "https://img.whop.com/livestreams/lfeed_xxxxxxxxxxxxxxxxxxxxxx.jpg",
                  "title": "Live detail: ceramic coating"
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = Livestream(
            bountySubmissionId: Nullable<String>.value("bounty_submission_id"),
            createdAt: "2026-01-01T12:00:00.000Z",
            endedAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            experienceId: Nullable<String>.value("exp_xxxxxxxxxxxxxx"),
            host: Nullable<UserSummary>.value(UserSummary(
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
            id: "lfeed_xxxxxxxxxxxxxxxxxxxxxx",
            liveReactionsEnabled: true,
            opensAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            pinnedAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            recap: Optional(LivestreamRecap(
                chat: Nullable<LivestreamRecapChat>.value(LivestreamRecapChat(
                    chatterCount: 87,
                    messageCount: 412,
                    perMinute: [
                        4
                    ]
                )),
                moments: [
                    LivestreamRecapMoment(
                        description: "Marcus demonstrated a ceramic coating and answered questions about booking a detail.",
                        endOffsetSeconds: 1461,
                        message: LivestreamRecapMessage(
                            content: "How do I book a ceramic coating?",
                            id: "post_xxxxxxxxxxxxxxxxxxxxxx",
                            userName: Nullable<String>.value("Dana Whitfield")
                        ),
                        offsetSeconds: 1412,
                        thumbnailUrl: Nullable<String>.value("https://img.whop.com/livestream-moment.jpeg"),
                        title: "Marcus demonstrates the ceramic coating process"
                    )
                ],
                status: LivestreamRecapStatus.pending
            )),
            recordingStartedAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            recordingStatus: Nullable<LivestreamRecordingStatus>.value(LivestreamRecordingStatus.recording),
            recordingUrl: Nullable<String>.value("https://whop-livestreams-example.s3.amazonaws.com/room/lfeed_xxxxxxxxxxxxxxxxxxxxxx.mp4"),
            scheduledAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            startedAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            status: LivestreamStatus.scheduled,
            thumbnailUrl: Nullable<String>.value("https://img.whop.com/livestreams/lfeed_xxxxxxxxxxxxxxxxxxxxxx.jpg"),
            title: "Live detail: ceramic coating"
        )
        let response = try await client.livestreams.addCoHost(
            id: "id",
            request: .init(userId: "user_xxxxxxxxxxxxxx"),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func addCoHost2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "bounty_submission_id": "bounty_submission_id",
                  "created_at": "created_at",
                  "ended_at": "ended_at",
                  "experience_id": "experience_id",
                  "host": {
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
                  "id": "id",
                  "live_reactions_enabled": true,
                  "opens_at": "opens_at",
                  "pinned_at": "pinned_at",
                  "recap": {
                    "chat": {
                      "chatter_count": 1,
                      "message_count": 1,
                      "per_minute": [
                        1,
                        1
                      ]
                    },
                    "moments": [
                      {
                        "description": "description",
                        "end_offset_seconds": 1,
                        "message": {
                          "content": "content",
                          "id": "id",
                          "user_name": "user_name"
                        },
                        "offset_seconds": 1,
                        "thumbnail_url": "thumbnail_url",
                        "title": "title"
                      },
                      {
                        "description": "description",
                        "end_offset_seconds": 1,
                        "message": {
                          "content": "content",
                          "id": "id",
                          "user_name": "user_name"
                        },
                        "offset_seconds": 1,
                        "thumbnail_url": "thumbnail_url",
                        "title": "title"
                      }
                    ],
                    "status": "pending"
                  },
                  "recording_started_at": "recording_started_at",
                  "recording_status": "recording",
                  "recording_url": "recording_url",
                  "scheduled_at": "scheduled_at",
                  "started_at": "started_at",
                  "status": "scheduled",
                  "thumbnail_url": "thumbnail_url",
                  "title": "title"
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = Livestream(
            bountySubmissionId: Nullable<String>.value("bounty_submission_id"),
            createdAt: "created_at",
            endedAt: Nullable<String>.value("ended_at"),
            experienceId: Nullable<String>.value("experience_id"),
            host: Nullable<UserSummary>.value(UserSummary(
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
            id: "id",
            liveReactionsEnabled: true,
            opensAt: Nullable<String>.value("opens_at"),
            pinnedAt: Nullable<String>.value("pinned_at"),
            recap: Optional(LivestreamRecap(
                chat: Nullable<LivestreamRecapChat>.value(LivestreamRecapChat(
                    chatterCount: 1,
                    messageCount: 1,
                    perMinute: [
                        1,
                        1
                    ]
                )),
                moments: [
                    LivestreamRecapMoment(
                        description: "description",
                        endOffsetSeconds: 1,
                        message: LivestreamRecapMessage(
                            content: "content",
                            id: "id",
                            userName: Nullable<String>.value("user_name")
                        ),
                        offsetSeconds: 1,
                        thumbnailUrl: Nullable<String>.value("thumbnail_url"),
                        title: "title"
                    ),
                    LivestreamRecapMoment(
                        description: "description",
                        endOffsetSeconds: 1,
                        message: LivestreamRecapMessage(
                            content: "content",
                            id: "id",
                            userName: Nullable<String>.value("user_name")
                        ),
                        offsetSeconds: 1,
                        thumbnailUrl: Nullable<String>.value("thumbnail_url"),
                        title: "title"
                    )
                ],
                status: LivestreamRecapStatus.pending
            )),
            recordingStartedAt: Nullable<String>.value("recording_started_at"),
            recordingStatus: Nullable<LivestreamRecordingStatus>.value(LivestreamRecordingStatus.recording),
            recordingUrl: Nullable<String>.value("recording_url"),
            scheduledAt: Nullable<String>.value("scheduled_at"),
            startedAt: Nullable<String>.value("started_at"),
            status: LivestreamStatus.scheduled,
            thumbnailUrl: Nullable<String>.value("thumbnail_url"),
            title: "title"
        )
        let response = try await client.livestreams.addCoHost(
            id: "id",
            request: .init(userId: "user_id"),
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
                  "bounty_submission_id": "bounty_submission_id",
                  "created_at": "2026-01-01T12:00:00.000Z",
                  "ended_at": "2026-01-01T12:00:00.000Z",
                  "experience_id": "exp_xxxxxxxxxxxxxx",
                  "host": {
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
                  "id": "lfeed_xxxxxxxxxxxxxxxxxxxxxx",
                  "live_reactions_enabled": true,
                  "opens_at": "2026-01-01T12:00:00.000Z",
                  "pinned_at": "2026-01-01T12:00:00.000Z",
                  "recap": {
                    "chat": {
                      "chatter_count": 87,
                      "message_count": 412,
                      "per_minute": [
                        4
                      ]
                    },
                    "moments": [
                      {
                        "description": "Marcus demonstrated a ceramic coating and answered questions about booking a detail.",
                        "end_offset_seconds": 1461,
                        "message": {
                          "content": "How do I book a ceramic coating?",
                          "id": "post_xxxxxxxxxxxxxxxxxxxxxx",
                          "user_name": "Dana Whitfield"
                        },
                        "offset_seconds": 1412,
                        "thumbnail_url": "https://img.whop.com/livestream-moment.jpeg",
                        "title": "Marcus demonstrates the ceramic coating process"
                      }
                    ],
                    "status": "pending"
                  },
                  "recording_started_at": "2026-01-01T12:00:00.000Z",
                  "recording_status": "recording",
                  "recording_url": "https://whop-livestreams-example.s3.amazonaws.com/room/lfeed_xxxxxxxxxxxxxxxxxxxxxx.mp4",
                  "scheduled_at": "2026-01-01T12:00:00.000Z",
                  "started_at": "2026-01-01T12:00:00.000Z",
                  "status": "scheduled",
                  "thumbnail_url": "https://img.whop.com/livestreams/lfeed_xxxxxxxxxxxxxxxxxxxxxx.jpg",
                  "title": "Live detail: ceramic coating"
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = Livestream(
            bountySubmissionId: Nullable<String>.value("bounty_submission_id"),
            createdAt: "2026-01-01T12:00:00.000Z",
            endedAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            experienceId: Nullable<String>.value("exp_xxxxxxxxxxxxxx"),
            host: Nullable<UserSummary>.value(UserSummary(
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
            id: "lfeed_xxxxxxxxxxxxxxxxxxxxxx",
            liveReactionsEnabled: true,
            opensAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            pinnedAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            recap: Optional(LivestreamRecap(
                chat: Nullable<LivestreamRecapChat>.value(LivestreamRecapChat(
                    chatterCount: 87,
                    messageCount: 412,
                    perMinute: [
                        4
                    ]
                )),
                moments: [
                    LivestreamRecapMoment(
                        description: "Marcus demonstrated a ceramic coating and answered questions about booking a detail.",
                        endOffsetSeconds: 1461,
                        message: LivestreamRecapMessage(
                            content: "How do I book a ceramic coating?",
                            id: "post_xxxxxxxxxxxxxxxxxxxxxx",
                            userName: Nullable<String>.value("Dana Whitfield")
                        ),
                        offsetSeconds: 1412,
                        thumbnailUrl: Nullable<String>.value("https://img.whop.com/livestream-moment.jpeg"),
                        title: "Marcus demonstrates the ceramic coating process"
                    )
                ],
                status: LivestreamRecapStatus.pending
            )),
            recordingStartedAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            recordingStatus: Nullable<LivestreamRecordingStatus>.value(LivestreamRecordingStatus.recording),
            recordingUrl: Nullable<String>.value("https://whop-livestreams-example.s3.amazonaws.com/room/lfeed_xxxxxxxxxxxxxxxxxxxxxx.mp4"),
            scheduledAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            startedAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            status: LivestreamStatus.scheduled,
            thumbnailUrl: Nullable<String>.value("https://img.whop.com/livestreams/lfeed_xxxxxxxxxxxxxxxxxxxxxx.jpg"),
            title: "Live detail: ceramic coating"
        )
        let response = try await client.livestreams.end(
            id: "id",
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
                  "bounty_submission_id": "bounty_submission_id",
                  "created_at": "created_at",
                  "ended_at": "ended_at",
                  "experience_id": "experience_id",
                  "host": {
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
                  "id": "id",
                  "live_reactions_enabled": true,
                  "opens_at": "opens_at",
                  "pinned_at": "pinned_at",
                  "recap": {
                    "chat": {
                      "chatter_count": 1,
                      "message_count": 1,
                      "per_minute": [
                        1,
                        1
                      ]
                    },
                    "moments": [
                      {
                        "description": "description",
                        "end_offset_seconds": 1,
                        "message": {
                          "content": "content",
                          "id": "id",
                          "user_name": "user_name"
                        },
                        "offset_seconds": 1,
                        "thumbnail_url": "thumbnail_url",
                        "title": "title"
                      },
                      {
                        "description": "description",
                        "end_offset_seconds": 1,
                        "message": {
                          "content": "content",
                          "id": "id",
                          "user_name": "user_name"
                        },
                        "offset_seconds": 1,
                        "thumbnail_url": "thumbnail_url",
                        "title": "title"
                      }
                    ],
                    "status": "pending"
                  },
                  "recording_started_at": "recording_started_at",
                  "recording_status": "recording",
                  "recording_url": "recording_url",
                  "scheduled_at": "scheduled_at",
                  "started_at": "started_at",
                  "status": "scheduled",
                  "thumbnail_url": "thumbnail_url",
                  "title": "title"
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = Livestream(
            bountySubmissionId: Nullable<String>.value("bounty_submission_id"),
            createdAt: "created_at",
            endedAt: Nullable<String>.value("ended_at"),
            experienceId: Nullable<String>.value("experience_id"),
            host: Nullable<UserSummary>.value(UserSummary(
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
            id: "id",
            liveReactionsEnabled: true,
            opensAt: Nullable<String>.value("opens_at"),
            pinnedAt: Nullable<String>.value("pinned_at"),
            recap: Optional(LivestreamRecap(
                chat: Nullable<LivestreamRecapChat>.value(LivestreamRecapChat(
                    chatterCount: 1,
                    messageCount: 1,
                    perMinute: [
                        1,
                        1
                    ]
                )),
                moments: [
                    LivestreamRecapMoment(
                        description: "description",
                        endOffsetSeconds: 1,
                        message: LivestreamRecapMessage(
                            content: "content",
                            id: "id",
                            userName: Nullable<String>.value("user_name")
                        ),
                        offsetSeconds: 1,
                        thumbnailUrl: Nullable<String>.value("thumbnail_url"),
                        title: "title"
                    ),
                    LivestreamRecapMoment(
                        description: "description",
                        endOffsetSeconds: 1,
                        message: LivestreamRecapMessage(
                            content: "content",
                            id: "id",
                            userName: Nullable<String>.value("user_name")
                        ),
                        offsetSeconds: 1,
                        thumbnailUrl: Nullable<String>.value("thumbnail_url"),
                        title: "title"
                    )
                ],
                status: LivestreamRecapStatus.pending
            )),
            recordingStartedAt: Nullable<String>.value("recording_started_at"),
            recordingStatus: Nullable<LivestreamRecordingStatus>.value(LivestreamRecordingStatus.recording),
            recordingUrl: Nullable<String>.value("recording_url"),
            scheduledAt: Nullable<String>.value("scheduled_at"),
            startedAt: Nullable<String>.value("started_at"),
            status: LivestreamStatus.scheduled,
            thumbnailUrl: Nullable<String>.value("thumbnail_url"),
            title: "title"
        )
        let response = try await client.livestreams.end(
            id: "id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func notify1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "bounty_submission_id": "bounty_submission_id",
                  "created_at": "2026-01-01T12:00:00.000Z",
                  "ended_at": "2026-01-01T12:00:00.000Z",
                  "experience_id": "exp_xxxxxxxxxxxxxx",
                  "host": {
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
                  "id": "lfeed_xxxxxxxxxxxxxxxxxxxxxx",
                  "live_reactions_enabled": true,
                  "opens_at": "2026-01-01T12:00:00.000Z",
                  "pinned_at": "2026-01-01T12:00:00.000Z",
                  "recap": {
                    "chat": {
                      "chatter_count": 87,
                      "message_count": 412,
                      "per_minute": [
                        4
                      ]
                    },
                    "moments": [
                      {
                        "description": "Marcus demonstrated a ceramic coating and answered questions about booking a detail.",
                        "end_offset_seconds": 1461,
                        "message": {
                          "content": "How do I book a ceramic coating?",
                          "id": "post_xxxxxxxxxxxxxxxxxxxxxx",
                          "user_name": "Dana Whitfield"
                        },
                        "offset_seconds": 1412,
                        "thumbnail_url": "https://img.whop.com/livestream-moment.jpeg",
                        "title": "Marcus demonstrates the ceramic coating process"
                      }
                    ],
                    "status": "pending"
                  },
                  "recording_started_at": "2026-01-01T12:00:00.000Z",
                  "recording_status": "recording",
                  "recording_url": "https://whop-livestreams-example.s3.amazonaws.com/room/lfeed_xxxxxxxxxxxxxxxxxxxxxx.mp4",
                  "scheduled_at": "2026-01-01T12:00:00.000Z",
                  "started_at": "2026-01-01T12:00:00.000Z",
                  "status": "scheduled",
                  "thumbnail_url": "https://img.whop.com/livestreams/lfeed_xxxxxxxxxxxxxxxxxxxxxx.jpg",
                  "title": "Live detail: ceramic coating"
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = Livestream(
            bountySubmissionId: Nullable<String>.value("bounty_submission_id"),
            createdAt: "2026-01-01T12:00:00.000Z",
            endedAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            experienceId: Nullable<String>.value("exp_xxxxxxxxxxxxxx"),
            host: Nullable<UserSummary>.value(UserSummary(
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
            id: "lfeed_xxxxxxxxxxxxxxxxxxxxxx",
            liveReactionsEnabled: true,
            opensAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            pinnedAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            recap: Optional(LivestreamRecap(
                chat: Nullable<LivestreamRecapChat>.value(LivestreamRecapChat(
                    chatterCount: 87,
                    messageCount: 412,
                    perMinute: [
                        4
                    ]
                )),
                moments: [
                    LivestreamRecapMoment(
                        description: "Marcus demonstrated a ceramic coating and answered questions about booking a detail.",
                        endOffsetSeconds: 1461,
                        message: LivestreamRecapMessage(
                            content: "How do I book a ceramic coating?",
                            id: "post_xxxxxxxxxxxxxxxxxxxxxx",
                            userName: Nullable<String>.value("Dana Whitfield")
                        ),
                        offsetSeconds: 1412,
                        thumbnailUrl: Nullable<String>.value("https://img.whop.com/livestream-moment.jpeg"),
                        title: "Marcus demonstrates the ceramic coating process"
                    )
                ],
                status: LivestreamRecapStatus.pending
            )),
            recordingStartedAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            recordingStatus: Nullable<LivestreamRecordingStatus>.value(LivestreamRecordingStatus.recording),
            recordingUrl: Nullable<String>.value("https://whop-livestreams-example.s3.amazonaws.com/room/lfeed_xxxxxxxxxxxxxxxxxxxxxx.mp4"),
            scheduledAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            startedAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            status: LivestreamStatus.scheduled,
            thumbnailUrl: Nullable<String>.value("https://img.whop.com/livestreams/lfeed_xxxxxxxxxxxxxxxxxxxxxx.jpg"),
            title: "Live detail: ceramic coating"
        )
        let response = try await client.livestreams.notify(
            id: "id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func notify2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "bounty_submission_id": "bounty_submission_id",
                  "created_at": "created_at",
                  "ended_at": "ended_at",
                  "experience_id": "experience_id",
                  "host": {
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
                  "id": "id",
                  "live_reactions_enabled": true,
                  "opens_at": "opens_at",
                  "pinned_at": "pinned_at",
                  "recap": {
                    "chat": {
                      "chatter_count": 1,
                      "message_count": 1,
                      "per_minute": [
                        1,
                        1
                      ]
                    },
                    "moments": [
                      {
                        "description": "description",
                        "end_offset_seconds": 1,
                        "message": {
                          "content": "content",
                          "id": "id",
                          "user_name": "user_name"
                        },
                        "offset_seconds": 1,
                        "thumbnail_url": "thumbnail_url",
                        "title": "title"
                      },
                      {
                        "description": "description",
                        "end_offset_seconds": 1,
                        "message": {
                          "content": "content",
                          "id": "id",
                          "user_name": "user_name"
                        },
                        "offset_seconds": 1,
                        "thumbnail_url": "thumbnail_url",
                        "title": "title"
                      }
                    ],
                    "status": "pending"
                  },
                  "recording_started_at": "recording_started_at",
                  "recording_status": "recording",
                  "recording_url": "recording_url",
                  "scheduled_at": "scheduled_at",
                  "started_at": "started_at",
                  "status": "scheduled",
                  "thumbnail_url": "thumbnail_url",
                  "title": "title"
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = Livestream(
            bountySubmissionId: Nullable<String>.value("bounty_submission_id"),
            createdAt: "created_at",
            endedAt: Nullable<String>.value("ended_at"),
            experienceId: Nullable<String>.value("experience_id"),
            host: Nullable<UserSummary>.value(UserSummary(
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
            id: "id",
            liveReactionsEnabled: true,
            opensAt: Nullable<String>.value("opens_at"),
            pinnedAt: Nullable<String>.value("pinned_at"),
            recap: Optional(LivestreamRecap(
                chat: Nullable<LivestreamRecapChat>.value(LivestreamRecapChat(
                    chatterCount: 1,
                    messageCount: 1,
                    perMinute: [
                        1,
                        1
                    ]
                )),
                moments: [
                    LivestreamRecapMoment(
                        description: "description",
                        endOffsetSeconds: 1,
                        message: LivestreamRecapMessage(
                            content: "content",
                            id: "id",
                            userName: Nullable<String>.value("user_name")
                        ),
                        offsetSeconds: 1,
                        thumbnailUrl: Nullable<String>.value("thumbnail_url"),
                        title: "title"
                    ),
                    LivestreamRecapMoment(
                        description: "description",
                        endOffsetSeconds: 1,
                        message: LivestreamRecapMessage(
                            content: "content",
                            id: "id",
                            userName: Nullable<String>.value("user_name")
                        ),
                        offsetSeconds: 1,
                        thumbnailUrl: Nullable<String>.value("thumbnail_url"),
                        title: "title"
                    )
                ],
                status: LivestreamRecapStatus.pending
            )),
            recordingStartedAt: Nullable<String>.value("recording_started_at"),
            recordingStatus: Nullable<LivestreamRecordingStatus>.value(LivestreamRecordingStatus.recording),
            recordingUrl: Nullable<String>.value("recording_url"),
            scheduledAt: Nullable<String>.value("scheduled_at"),
            startedAt: Nullable<String>.value("started_at"),
            status: LivestreamStatus.scheduled,
            thumbnailUrl: Nullable<String>.value("thumbnail_url"),
            title: "title"
        )
        let response = try await client.livestreams.notify(
            id: "id",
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
                  "bounty_submission_id": "bounty_submission_id",
                  "created_at": "2026-01-01T12:00:00.000Z",
                  "ended_at": "2026-01-01T12:00:00.000Z",
                  "experience_id": "exp_xxxxxxxxxxxxxx",
                  "host": {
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
                  "id": "lfeed_xxxxxxxxxxxxxxxxxxxxxx",
                  "live_reactions_enabled": true,
                  "opens_at": "2026-01-01T12:00:00.000Z",
                  "pinned_at": "2026-01-01T12:00:00.000Z",
                  "recap": {
                    "chat": {
                      "chatter_count": 87,
                      "message_count": 412,
                      "per_minute": [
                        4
                      ]
                    },
                    "moments": [
                      {
                        "description": "Marcus demonstrated a ceramic coating and answered questions about booking a detail.",
                        "end_offset_seconds": 1461,
                        "message": {
                          "content": "How do I book a ceramic coating?",
                          "id": "post_xxxxxxxxxxxxxxxxxxxxxx",
                          "user_name": "Dana Whitfield"
                        },
                        "offset_seconds": 1412,
                        "thumbnail_url": "https://img.whop.com/livestream-moment.jpeg",
                        "title": "Marcus demonstrates the ceramic coating process"
                      }
                    ],
                    "status": "pending"
                  },
                  "recording_started_at": "2026-01-01T12:00:00.000Z",
                  "recording_status": "recording",
                  "recording_url": "https://whop-livestreams-example.s3.amazonaws.com/room/lfeed_xxxxxxxxxxxxxxxxxxxxxx.mp4",
                  "scheduled_at": "2026-01-01T12:00:00.000Z",
                  "started_at": "2026-01-01T12:00:00.000Z",
                  "status": "scheduled",
                  "thumbnail_url": "https://img.whop.com/livestreams/lfeed_xxxxxxxxxxxxxxxxxxxxxx.jpg",
                  "title": "Live detail: ceramic coating"
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = Livestream(
            bountySubmissionId: Nullable<String>.value("bounty_submission_id"),
            createdAt: "2026-01-01T12:00:00.000Z",
            endedAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            experienceId: Nullable<String>.value("exp_xxxxxxxxxxxxxx"),
            host: Nullable<UserSummary>.value(UserSummary(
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
            id: "lfeed_xxxxxxxxxxxxxxxxxxxxxx",
            liveReactionsEnabled: true,
            opensAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            pinnedAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            recap: Optional(LivestreamRecap(
                chat: Nullable<LivestreamRecapChat>.value(LivestreamRecapChat(
                    chatterCount: 87,
                    messageCount: 412,
                    perMinute: [
                        4
                    ]
                )),
                moments: [
                    LivestreamRecapMoment(
                        description: "Marcus demonstrated a ceramic coating and answered questions about booking a detail.",
                        endOffsetSeconds: 1461,
                        message: LivestreamRecapMessage(
                            content: "How do I book a ceramic coating?",
                            id: "post_xxxxxxxxxxxxxxxxxxxxxx",
                            userName: Nullable<String>.value("Dana Whitfield")
                        ),
                        offsetSeconds: 1412,
                        thumbnailUrl: Nullable<String>.value("https://img.whop.com/livestream-moment.jpeg"),
                        title: "Marcus demonstrates the ceramic coating process"
                    )
                ],
                status: LivestreamRecapStatus.pending
            )),
            recordingStartedAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            recordingStatus: Nullable<LivestreamRecordingStatus>.value(LivestreamRecordingStatus.recording),
            recordingUrl: Nullable<String>.value("https://whop-livestreams-example.s3.amazonaws.com/room/lfeed_xxxxxxxxxxxxxxxxxxxxxx.mp4"),
            scheduledAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            startedAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            status: LivestreamStatus.scheduled,
            thumbnailUrl: Nullable<String>.value("https://img.whop.com/livestreams/lfeed_xxxxxxxxxxxxxxxxxxxxxx.jpg"),
            title: "Live detail: ceramic coating"
        )
        let response = try await client.livestreams.pin(
            id: "id",
            request: .init(),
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
                  "bounty_submission_id": "bounty_submission_id",
                  "created_at": "created_at",
                  "ended_at": "ended_at",
                  "experience_id": "experience_id",
                  "host": {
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
                  "id": "id",
                  "live_reactions_enabled": true,
                  "opens_at": "opens_at",
                  "pinned_at": "pinned_at",
                  "recap": {
                    "chat": {
                      "chatter_count": 1,
                      "message_count": 1,
                      "per_minute": [
                        1,
                        1
                      ]
                    },
                    "moments": [
                      {
                        "description": "description",
                        "end_offset_seconds": 1,
                        "message": {
                          "content": "content",
                          "id": "id",
                          "user_name": "user_name"
                        },
                        "offset_seconds": 1,
                        "thumbnail_url": "thumbnail_url",
                        "title": "title"
                      },
                      {
                        "description": "description",
                        "end_offset_seconds": 1,
                        "message": {
                          "content": "content",
                          "id": "id",
                          "user_name": "user_name"
                        },
                        "offset_seconds": 1,
                        "thumbnail_url": "thumbnail_url",
                        "title": "title"
                      }
                    ],
                    "status": "pending"
                  },
                  "recording_started_at": "recording_started_at",
                  "recording_status": "recording",
                  "recording_url": "recording_url",
                  "scheduled_at": "scheduled_at",
                  "started_at": "started_at",
                  "status": "scheduled",
                  "thumbnail_url": "thumbnail_url",
                  "title": "title"
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = Livestream(
            bountySubmissionId: Nullable<String>.value("bounty_submission_id"),
            createdAt: "created_at",
            endedAt: Nullable<String>.value("ended_at"),
            experienceId: Nullable<String>.value("experience_id"),
            host: Nullable<UserSummary>.value(UserSummary(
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
            id: "id",
            liveReactionsEnabled: true,
            opensAt: Nullable<String>.value("opens_at"),
            pinnedAt: Nullable<String>.value("pinned_at"),
            recap: Optional(LivestreamRecap(
                chat: Nullable<LivestreamRecapChat>.value(LivestreamRecapChat(
                    chatterCount: 1,
                    messageCount: 1,
                    perMinute: [
                        1,
                        1
                    ]
                )),
                moments: [
                    LivestreamRecapMoment(
                        description: "description",
                        endOffsetSeconds: 1,
                        message: LivestreamRecapMessage(
                            content: "content",
                            id: "id",
                            userName: Nullable<String>.value("user_name")
                        ),
                        offsetSeconds: 1,
                        thumbnailUrl: Nullable<String>.value("thumbnail_url"),
                        title: "title"
                    ),
                    LivestreamRecapMoment(
                        description: "description",
                        endOffsetSeconds: 1,
                        message: LivestreamRecapMessage(
                            content: "content",
                            id: "id",
                            userName: Nullable<String>.value("user_name")
                        ),
                        offsetSeconds: 1,
                        thumbnailUrl: Nullable<String>.value("thumbnail_url"),
                        title: "title"
                    )
                ],
                status: LivestreamRecapStatus.pending
            )),
            recordingStartedAt: Nullable<String>.value("recording_started_at"),
            recordingStatus: Nullable<LivestreamRecordingStatus>.value(LivestreamRecordingStatus.recording),
            recordingUrl: Nullable<String>.value("recording_url"),
            scheduledAt: Nullable<String>.value("scheduled_at"),
            startedAt: Nullable<String>.value("started_at"),
            status: LivestreamStatus.scheduled,
            thumbnailUrl: Nullable<String>.value("thumbnail_url"),
            title: "title"
        )
        let response = try await client.livestreams.pin(
            id: "id",
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func removeCoHost1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "bounty_submission_id": "bounty_submission_id",
                  "created_at": "2026-01-01T12:00:00.000Z",
                  "ended_at": "2026-01-01T12:00:00.000Z",
                  "experience_id": "exp_xxxxxxxxxxxxxx",
                  "host": {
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
                  "id": "lfeed_xxxxxxxxxxxxxxxxxxxxxx",
                  "live_reactions_enabled": true,
                  "opens_at": "2026-01-01T12:00:00.000Z",
                  "pinned_at": "2026-01-01T12:00:00.000Z",
                  "recap": {
                    "chat": {
                      "chatter_count": 87,
                      "message_count": 412,
                      "per_minute": [
                        4
                      ]
                    },
                    "moments": [
                      {
                        "description": "Marcus demonstrated a ceramic coating and answered questions about booking a detail.",
                        "end_offset_seconds": 1461,
                        "message": {
                          "content": "How do I book a ceramic coating?",
                          "id": "post_xxxxxxxxxxxxxxxxxxxxxx",
                          "user_name": "Dana Whitfield"
                        },
                        "offset_seconds": 1412,
                        "thumbnail_url": "https://img.whop.com/livestream-moment.jpeg",
                        "title": "Marcus demonstrates the ceramic coating process"
                      }
                    ],
                    "status": "pending"
                  },
                  "recording_started_at": "2026-01-01T12:00:00.000Z",
                  "recording_status": "recording",
                  "recording_url": "https://whop-livestreams-example.s3.amazonaws.com/room/lfeed_xxxxxxxxxxxxxxxxxxxxxx.mp4",
                  "scheduled_at": "2026-01-01T12:00:00.000Z",
                  "started_at": "2026-01-01T12:00:00.000Z",
                  "status": "scheduled",
                  "thumbnail_url": "https://img.whop.com/livestreams/lfeed_xxxxxxxxxxxxxxxxxxxxxx.jpg",
                  "title": "Live detail: ceramic coating"
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = Livestream(
            bountySubmissionId: Nullable<String>.value("bounty_submission_id"),
            createdAt: "2026-01-01T12:00:00.000Z",
            endedAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            experienceId: Nullable<String>.value("exp_xxxxxxxxxxxxxx"),
            host: Nullable<UserSummary>.value(UserSummary(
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
            id: "lfeed_xxxxxxxxxxxxxxxxxxxxxx",
            liveReactionsEnabled: true,
            opensAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            pinnedAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            recap: Optional(LivestreamRecap(
                chat: Nullable<LivestreamRecapChat>.value(LivestreamRecapChat(
                    chatterCount: 87,
                    messageCount: 412,
                    perMinute: [
                        4
                    ]
                )),
                moments: [
                    LivestreamRecapMoment(
                        description: "Marcus demonstrated a ceramic coating and answered questions about booking a detail.",
                        endOffsetSeconds: 1461,
                        message: LivestreamRecapMessage(
                            content: "How do I book a ceramic coating?",
                            id: "post_xxxxxxxxxxxxxxxxxxxxxx",
                            userName: Nullable<String>.value("Dana Whitfield")
                        ),
                        offsetSeconds: 1412,
                        thumbnailUrl: Nullable<String>.value("https://img.whop.com/livestream-moment.jpeg"),
                        title: "Marcus demonstrates the ceramic coating process"
                    )
                ],
                status: LivestreamRecapStatus.pending
            )),
            recordingStartedAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            recordingStatus: Nullable<LivestreamRecordingStatus>.value(LivestreamRecordingStatus.recording),
            recordingUrl: Nullable<String>.value("https://whop-livestreams-example.s3.amazonaws.com/room/lfeed_xxxxxxxxxxxxxxxxxxxxxx.mp4"),
            scheduledAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            startedAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            status: LivestreamStatus.scheduled,
            thumbnailUrl: Nullable<String>.value("https://img.whop.com/livestreams/lfeed_xxxxxxxxxxxxxxxxxxxxxx.jpg"),
            title: "Live detail: ceramic coating"
        )
        let response = try await client.livestreams.removeCoHost(
            id: "id",
            request: .init(userId: "user_xxxxxxxxxxxxxx"),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func removeCoHost2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "bounty_submission_id": "bounty_submission_id",
                  "created_at": "created_at",
                  "ended_at": "ended_at",
                  "experience_id": "experience_id",
                  "host": {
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
                  "id": "id",
                  "live_reactions_enabled": true,
                  "opens_at": "opens_at",
                  "pinned_at": "pinned_at",
                  "recap": {
                    "chat": {
                      "chatter_count": 1,
                      "message_count": 1,
                      "per_minute": [
                        1,
                        1
                      ]
                    },
                    "moments": [
                      {
                        "description": "description",
                        "end_offset_seconds": 1,
                        "message": {
                          "content": "content",
                          "id": "id",
                          "user_name": "user_name"
                        },
                        "offset_seconds": 1,
                        "thumbnail_url": "thumbnail_url",
                        "title": "title"
                      },
                      {
                        "description": "description",
                        "end_offset_seconds": 1,
                        "message": {
                          "content": "content",
                          "id": "id",
                          "user_name": "user_name"
                        },
                        "offset_seconds": 1,
                        "thumbnail_url": "thumbnail_url",
                        "title": "title"
                      }
                    ],
                    "status": "pending"
                  },
                  "recording_started_at": "recording_started_at",
                  "recording_status": "recording",
                  "recording_url": "recording_url",
                  "scheduled_at": "scheduled_at",
                  "started_at": "started_at",
                  "status": "scheduled",
                  "thumbnail_url": "thumbnail_url",
                  "title": "title"
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = Livestream(
            bountySubmissionId: Nullable<String>.value("bounty_submission_id"),
            createdAt: "created_at",
            endedAt: Nullable<String>.value("ended_at"),
            experienceId: Nullable<String>.value("experience_id"),
            host: Nullable<UserSummary>.value(UserSummary(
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
            id: "id",
            liveReactionsEnabled: true,
            opensAt: Nullable<String>.value("opens_at"),
            pinnedAt: Nullable<String>.value("pinned_at"),
            recap: Optional(LivestreamRecap(
                chat: Nullable<LivestreamRecapChat>.value(LivestreamRecapChat(
                    chatterCount: 1,
                    messageCount: 1,
                    perMinute: [
                        1,
                        1
                    ]
                )),
                moments: [
                    LivestreamRecapMoment(
                        description: "description",
                        endOffsetSeconds: 1,
                        message: LivestreamRecapMessage(
                            content: "content",
                            id: "id",
                            userName: Nullable<String>.value("user_name")
                        ),
                        offsetSeconds: 1,
                        thumbnailUrl: Nullable<String>.value("thumbnail_url"),
                        title: "title"
                    ),
                    LivestreamRecapMoment(
                        description: "description",
                        endOffsetSeconds: 1,
                        message: LivestreamRecapMessage(
                            content: "content",
                            id: "id",
                            userName: Nullable<String>.value("user_name")
                        ),
                        offsetSeconds: 1,
                        thumbnailUrl: Nullable<String>.value("thumbnail_url"),
                        title: "title"
                    )
                ],
                status: LivestreamRecapStatus.pending
            )),
            recordingStartedAt: Nullable<String>.value("recording_started_at"),
            recordingStatus: Nullable<LivestreamRecordingStatus>.value(LivestreamRecordingStatus.recording),
            recordingUrl: Nullable<String>.value("recording_url"),
            scheduledAt: Nullable<String>.value("scheduled_at"),
            startedAt: Nullable<String>.value("started_at"),
            status: LivestreamStatus.scheduled,
            thumbnailUrl: Nullable<String>.value("thumbnail_url"),
            title: "title"
        )
        let response = try await client.livestreams.removeCoHost(
            id: "id",
            request: .init(userId: "user_id"),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func start1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "bounty_submission_id": "bounty_submission_id",
                  "created_at": "2026-01-01T12:00:00.000Z",
                  "ended_at": "2026-01-01T12:00:00.000Z",
                  "experience_id": "exp_xxxxxxxxxxxxxx",
                  "host": {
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
                  "id": "lfeed_xxxxxxxxxxxxxxxxxxxxxx",
                  "live_reactions_enabled": true,
                  "opens_at": "2026-01-01T12:00:00.000Z",
                  "pinned_at": "2026-01-01T12:00:00.000Z",
                  "recap": {
                    "chat": {
                      "chatter_count": 87,
                      "message_count": 412,
                      "per_minute": [
                        4
                      ]
                    },
                    "moments": [
                      {
                        "description": "Marcus demonstrated a ceramic coating and answered questions about booking a detail.",
                        "end_offset_seconds": 1461,
                        "message": {
                          "content": "How do I book a ceramic coating?",
                          "id": "post_xxxxxxxxxxxxxxxxxxxxxx",
                          "user_name": "Dana Whitfield"
                        },
                        "offset_seconds": 1412,
                        "thumbnail_url": "https://img.whop.com/livestream-moment.jpeg",
                        "title": "Marcus demonstrates the ceramic coating process"
                      }
                    ],
                    "status": "pending"
                  },
                  "recording_started_at": "2026-01-01T12:00:00.000Z",
                  "recording_status": "recording",
                  "recording_url": "https://whop-livestreams-example.s3.amazonaws.com/room/lfeed_xxxxxxxxxxxxxxxxxxxxxx.mp4",
                  "scheduled_at": "2026-01-01T12:00:00.000Z",
                  "started_at": "2026-01-01T12:00:00.000Z",
                  "status": "scheduled",
                  "thumbnail_url": "https://img.whop.com/livestreams/lfeed_xxxxxxxxxxxxxxxxxxxxxx.jpg",
                  "title": "Live detail: ceramic coating"
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = Livestream(
            bountySubmissionId: Nullable<String>.value("bounty_submission_id"),
            createdAt: "2026-01-01T12:00:00.000Z",
            endedAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            experienceId: Nullable<String>.value("exp_xxxxxxxxxxxxxx"),
            host: Nullable<UserSummary>.value(UserSummary(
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
            id: "lfeed_xxxxxxxxxxxxxxxxxxxxxx",
            liveReactionsEnabled: true,
            opensAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            pinnedAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            recap: Optional(LivestreamRecap(
                chat: Nullable<LivestreamRecapChat>.value(LivestreamRecapChat(
                    chatterCount: 87,
                    messageCount: 412,
                    perMinute: [
                        4
                    ]
                )),
                moments: [
                    LivestreamRecapMoment(
                        description: "Marcus demonstrated a ceramic coating and answered questions about booking a detail.",
                        endOffsetSeconds: 1461,
                        message: LivestreamRecapMessage(
                            content: "How do I book a ceramic coating?",
                            id: "post_xxxxxxxxxxxxxxxxxxxxxx",
                            userName: Nullable<String>.value("Dana Whitfield")
                        ),
                        offsetSeconds: 1412,
                        thumbnailUrl: Nullable<String>.value("https://img.whop.com/livestream-moment.jpeg"),
                        title: "Marcus demonstrates the ceramic coating process"
                    )
                ],
                status: LivestreamRecapStatus.pending
            )),
            recordingStartedAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            recordingStatus: Nullable<LivestreamRecordingStatus>.value(LivestreamRecordingStatus.recording),
            recordingUrl: Nullable<String>.value("https://whop-livestreams-example.s3.amazonaws.com/room/lfeed_xxxxxxxxxxxxxxxxxxxxxx.mp4"),
            scheduledAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            startedAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            status: LivestreamStatus.scheduled,
            thumbnailUrl: Nullable<String>.value("https://img.whop.com/livestreams/lfeed_xxxxxxxxxxxxxxxxxxxxxx.jpg"),
            title: "Live detail: ceramic coating"
        )
        let response = try await client.livestreams.start(
            id: "id",
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func start2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "bounty_submission_id": "bounty_submission_id",
                  "created_at": "created_at",
                  "ended_at": "ended_at",
                  "experience_id": "experience_id",
                  "host": {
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
                  "id": "id",
                  "live_reactions_enabled": true,
                  "opens_at": "opens_at",
                  "pinned_at": "pinned_at",
                  "recap": {
                    "chat": {
                      "chatter_count": 1,
                      "message_count": 1,
                      "per_minute": [
                        1,
                        1
                      ]
                    },
                    "moments": [
                      {
                        "description": "description",
                        "end_offset_seconds": 1,
                        "message": {
                          "content": "content",
                          "id": "id",
                          "user_name": "user_name"
                        },
                        "offset_seconds": 1,
                        "thumbnail_url": "thumbnail_url",
                        "title": "title"
                      },
                      {
                        "description": "description",
                        "end_offset_seconds": 1,
                        "message": {
                          "content": "content",
                          "id": "id",
                          "user_name": "user_name"
                        },
                        "offset_seconds": 1,
                        "thumbnail_url": "thumbnail_url",
                        "title": "title"
                      }
                    ],
                    "status": "pending"
                  },
                  "recording_started_at": "recording_started_at",
                  "recording_status": "recording",
                  "recording_url": "recording_url",
                  "scheduled_at": "scheduled_at",
                  "started_at": "started_at",
                  "status": "scheduled",
                  "thumbnail_url": "thumbnail_url",
                  "title": "title"
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = Livestream(
            bountySubmissionId: Nullable<String>.value("bounty_submission_id"),
            createdAt: "created_at",
            endedAt: Nullable<String>.value("ended_at"),
            experienceId: Nullable<String>.value("experience_id"),
            host: Nullable<UserSummary>.value(UserSummary(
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
            id: "id",
            liveReactionsEnabled: true,
            opensAt: Nullable<String>.value("opens_at"),
            pinnedAt: Nullable<String>.value("pinned_at"),
            recap: Optional(LivestreamRecap(
                chat: Nullable<LivestreamRecapChat>.value(LivestreamRecapChat(
                    chatterCount: 1,
                    messageCount: 1,
                    perMinute: [
                        1,
                        1
                    ]
                )),
                moments: [
                    LivestreamRecapMoment(
                        description: "description",
                        endOffsetSeconds: 1,
                        message: LivestreamRecapMessage(
                            content: "content",
                            id: "id",
                            userName: Nullable<String>.value("user_name")
                        ),
                        offsetSeconds: 1,
                        thumbnailUrl: Nullable<String>.value("thumbnail_url"),
                        title: "title"
                    ),
                    LivestreamRecapMoment(
                        description: "description",
                        endOffsetSeconds: 1,
                        message: LivestreamRecapMessage(
                            content: "content",
                            id: "id",
                            userName: Nullable<String>.value("user_name")
                        ),
                        offsetSeconds: 1,
                        thumbnailUrl: Nullable<String>.value("thumbnail_url"),
                        title: "title"
                    )
                ],
                status: LivestreamRecapStatus.pending
            )),
            recordingStartedAt: Nullable<String>.value("recording_started_at"),
            recordingStatus: Nullable<LivestreamRecordingStatus>.value(LivestreamRecordingStatus.recording),
            recordingUrl: Nullable<String>.value("recording_url"),
            scheduledAt: Nullable<String>.value("scheduled_at"),
            startedAt: Nullable<String>.value("started_at"),
            status: LivestreamStatus.scheduled,
            thumbnailUrl: Nullable<String>.value("thumbnail_url"),
            title: "title"
        )
        let response = try await client.livestreams.start(
            id: "id",
            request: .init(),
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
                  "bounty_submission_id": "bounty_submission_id",
                  "created_at": "2026-01-01T12:00:00.000Z",
                  "ended_at": "2026-01-01T12:00:00.000Z",
                  "experience_id": "exp_xxxxxxxxxxxxxx",
                  "host": {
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
                  "id": "lfeed_xxxxxxxxxxxxxxxxxxxxxx",
                  "live_reactions_enabled": true,
                  "opens_at": "2026-01-01T12:00:00.000Z",
                  "pinned_at": "2026-01-01T12:00:00.000Z",
                  "recap": {
                    "chat": {
                      "chatter_count": 87,
                      "message_count": 412,
                      "per_minute": [
                        4
                      ]
                    },
                    "moments": [
                      {
                        "description": "Marcus demonstrated a ceramic coating and answered questions about booking a detail.",
                        "end_offset_seconds": 1461,
                        "message": {
                          "content": "How do I book a ceramic coating?",
                          "id": "post_xxxxxxxxxxxxxxxxxxxxxx",
                          "user_name": "Dana Whitfield"
                        },
                        "offset_seconds": 1412,
                        "thumbnail_url": "https://img.whop.com/livestream-moment.jpeg",
                        "title": "Marcus demonstrates the ceramic coating process"
                      }
                    ],
                    "status": "pending"
                  },
                  "recording_started_at": "2026-01-01T12:00:00.000Z",
                  "recording_status": "recording",
                  "recording_url": "https://whop-livestreams-example.s3.amazonaws.com/room/lfeed_xxxxxxxxxxxxxxxxxxxxxx.mp4",
                  "scheduled_at": "2026-01-01T12:00:00.000Z",
                  "started_at": "2026-01-01T12:00:00.000Z",
                  "status": "scheduled",
                  "thumbnail_url": "https://img.whop.com/livestreams/lfeed_xxxxxxxxxxxxxxxxxxxxxx.jpg",
                  "title": "Live detail: ceramic coating"
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = Livestream(
            bountySubmissionId: Nullable<String>.value("bounty_submission_id"),
            createdAt: "2026-01-01T12:00:00.000Z",
            endedAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            experienceId: Nullable<String>.value("exp_xxxxxxxxxxxxxx"),
            host: Nullable<UserSummary>.value(UserSummary(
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
            id: "lfeed_xxxxxxxxxxxxxxxxxxxxxx",
            liveReactionsEnabled: true,
            opensAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            pinnedAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            recap: Optional(LivestreamRecap(
                chat: Nullable<LivestreamRecapChat>.value(LivestreamRecapChat(
                    chatterCount: 87,
                    messageCount: 412,
                    perMinute: [
                        4
                    ]
                )),
                moments: [
                    LivestreamRecapMoment(
                        description: "Marcus demonstrated a ceramic coating and answered questions about booking a detail.",
                        endOffsetSeconds: 1461,
                        message: LivestreamRecapMessage(
                            content: "How do I book a ceramic coating?",
                            id: "post_xxxxxxxxxxxxxxxxxxxxxx",
                            userName: Nullable<String>.value("Dana Whitfield")
                        ),
                        offsetSeconds: 1412,
                        thumbnailUrl: Nullable<String>.value("https://img.whop.com/livestream-moment.jpeg"),
                        title: "Marcus demonstrates the ceramic coating process"
                    )
                ],
                status: LivestreamRecapStatus.pending
            )),
            recordingStartedAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            recordingStatus: Nullable<LivestreamRecordingStatus>.value(LivestreamRecordingStatus.recording),
            recordingUrl: Nullable<String>.value("https://whop-livestreams-example.s3.amazonaws.com/room/lfeed_xxxxxxxxxxxxxxxxxxxxxx.mp4"),
            scheduledAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            startedAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            status: LivestreamStatus.scheduled,
            thumbnailUrl: Nullable<String>.value("https://img.whop.com/livestreams/lfeed_xxxxxxxxxxxxxxxxxxxxxx.jpg"),
            title: "Live detail: ceramic coating"
        )
        let response = try await client.livestreams.unpin(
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
                  "bounty_submission_id": "bounty_submission_id",
                  "created_at": "created_at",
                  "ended_at": "ended_at",
                  "experience_id": "experience_id",
                  "host": {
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
                  "id": "id",
                  "live_reactions_enabled": true,
                  "opens_at": "opens_at",
                  "pinned_at": "pinned_at",
                  "recap": {
                    "chat": {
                      "chatter_count": 1,
                      "message_count": 1,
                      "per_minute": [
                        1,
                        1
                      ]
                    },
                    "moments": [
                      {
                        "description": "description",
                        "end_offset_seconds": 1,
                        "message": {
                          "content": "content",
                          "id": "id",
                          "user_name": "user_name"
                        },
                        "offset_seconds": 1,
                        "thumbnail_url": "thumbnail_url",
                        "title": "title"
                      },
                      {
                        "description": "description",
                        "end_offset_seconds": 1,
                        "message": {
                          "content": "content",
                          "id": "id",
                          "user_name": "user_name"
                        },
                        "offset_seconds": 1,
                        "thumbnail_url": "thumbnail_url",
                        "title": "title"
                      }
                    ],
                    "status": "pending"
                  },
                  "recording_started_at": "recording_started_at",
                  "recording_status": "recording",
                  "recording_url": "recording_url",
                  "scheduled_at": "scheduled_at",
                  "started_at": "started_at",
                  "status": "scheduled",
                  "thumbnail_url": "thumbnail_url",
                  "title": "title"
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = Livestream(
            bountySubmissionId: Nullable<String>.value("bounty_submission_id"),
            createdAt: "created_at",
            endedAt: Nullable<String>.value("ended_at"),
            experienceId: Nullable<String>.value("experience_id"),
            host: Nullable<UserSummary>.value(UserSummary(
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
            id: "id",
            liveReactionsEnabled: true,
            opensAt: Nullable<String>.value("opens_at"),
            pinnedAt: Nullable<String>.value("pinned_at"),
            recap: Optional(LivestreamRecap(
                chat: Nullable<LivestreamRecapChat>.value(LivestreamRecapChat(
                    chatterCount: 1,
                    messageCount: 1,
                    perMinute: [
                        1,
                        1
                    ]
                )),
                moments: [
                    LivestreamRecapMoment(
                        description: "description",
                        endOffsetSeconds: 1,
                        message: LivestreamRecapMessage(
                            content: "content",
                            id: "id",
                            userName: Nullable<String>.value("user_name")
                        ),
                        offsetSeconds: 1,
                        thumbnailUrl: Nullable<String>.value("thumbnail_url"),
                        title: "title"
                    ),
                    LivestreamRecapMoment(
                        description: "description",
                        endOffsetSeconds: 1,
                        message: LivestreamRecapMessage(
                            content: "content",
                            id: "id",
                            userName: Nullable<String>.value("user_name")
                        ),
                        offsetSeconds: 1,
                        thumbnailUrl: Nullable<String>.value("thumbnail_url"),
                        title: "title"
                    )
                ],
                status: LivestreamRecapStatus.pending
            )),
            recordingStartedAt: Nullable<String>.value("recording_started_at"),
            recordingStatus: Nullable<LivestreamRecordingStatus>.value(LivestreamRecordingStatus.recording),
            recordingUrl: Nullable<String>.value("recording_url"),
            scheduledAt: Nullable<String>.value("scheduled_at"),
            startedAt: Nullable<String>.value("started_at"),
            status: LivestreamStatus.scheduled,
            thumbnailUrl: Nullable<String>.value("thumbnail_url"),
            title: "title"
        )
        let response = try await client.livestreams.unpin(
            id: "id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func retrieveViewership1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "average_viewers": 31.1,
                  "new_members": 1,
                  "peak_viewers": 164,
                  "peak_viewers_at": "2026-01-01T12:00:00.000Z",
                  "tracked": true,
                  "unique_viewers": 182,
                  "viewers": [
                    {
                      "offset_seconds": 0,
                      "viewers": 38
                    }
                  ],
                  "watch_time_seconds": 197340
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = LivestreamViewership(
            averageViewers: 31.1,
            newMembers: 1,
            peakViewers: 164,
            peakViewersAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            tracked: true,
            uniqueViewers: 182,
            viewers: [
                LivestreamViewersPoint(
                    offsetSeconds: 0,
                    viewers: 38
                )
            ],
            watchTimeSeconds: 197340
        )
        let response = try await client.livestreams.retrieveViewership(
            id: "id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func retrieveViewership2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "average_viewers": 1.1,
                  "new_members": 1,
                  "peak_viewers": 1,
                  "peak_viewers_at": "peak_viewers_at",
                  "tracked": true,
                  "unique_viewers": 1,
                  "viewers": [
                    {
                      "offset_seconds": 1,
                      "viewers": 1
                    },
                    {
                      "offset_seconds": 1,
                      "viewers": 1
                    }
                  ],
                  "watch_time_seconds": 1
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = LivestreamViewership(
            averageViewers: 1.1,
            newMembers: 1,
            peakViewers: 1,
            peakViewersAt: Nullable<String>.value("peak_viewers_at"),
            tracked: true,
            uniqueViewers: 1,
            viewers: [
                LivestreamViewersPoint(
                    offsetSeconds: 1,
                    viewers: 1
                ),
                LivestreamViewersPoint(
                    offsetSeconds: 1,
                    viewers: 1
                )
            ],
            watchTimeSeconds: 1
        )
        let response = try await client.livestreams.retrieveViewership(
            id: "id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }
}
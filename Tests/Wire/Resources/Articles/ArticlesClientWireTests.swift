import Foundation
import Testing
import WhopSDK

@Suite("ArticlesClient Wire Tests") struct ArticlesClientWireTests {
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
                      "body": "1. Wash\n2. Clay\n3. Polish",
                      "categories": [
                        "Checklists"
                      ],
                      "color": "green",
                      "created_at": "2026-01-01T12:00:00.000Z",
                      "created_by_user_id": "created_by_user_id",
                      "description": "The three stages we use.",
                      "experience_id": "exp_xxxxxxxxxxxxxx",
                      "external_id": "wx_4821",
                      "icon": "book20",
                      "id": "art_xxxxxxxxxxxxxx",
                      "links": [
                        "https://example.com/polish"
                      ],
                      "thumbnail": {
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
                      },
                      "title": "Paint correction steps",
                      "updated_at": "2026-01-01T12:00:00.000Z"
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
        let expectedResponse = ListArticlesResponse(
            data: [
                Article(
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
                    body: Nullable<String>.value("1. Wash\n2. Clay\n3. Polish"),
                    categories: [
                        "Checklists"
                    ],
                    color: Nullable<String>.value("green"),
                    createdAt: "2026-01-01T12:00:00.000Z",
                    createdByUserId: Nullable<String>.value("created_by_user_id"),
                    description: Nullable<String>.value("The three stages we use."),
                    experienceId: "exp_xxxxxxxxxxxxxx",
                    externalId: Nullable<String>.value("wx_4821"),
                    icon: Nullable<String>.value("book20"),
                    id: "art_xxxxxxxxxxxxxx",
                    links: [
                        "https://example.com/polish"
                    ],
                    thumbnail: Nullable<File>.value(File(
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
                    )),
                    title: "Paint correction steps",
                    updatedAt: "2026-01-01T12:00:00.000Z"
                )
            ],
            pageInfo: ListArticlesResponsePageInfo(
                endCursor: Nullable<String>.value("end_cursor"),
                hasNextPage: false,
                hasPreviousPage: false,
                startCursor: Nullable<String>.value("WyJjdXJzb3IiLDFd")
            )
        )
        let response = try await client.articles.list(requestOptions: RequestOptions(additionalHeaders: stub.headers))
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
                      "body": "body",
                      "categories": [
                        "categories",
                        "categories"
                      ],
                      "color": "color",
                      "created_at": "created_at",
                      "created_by_user_id": "created_by_user_id",
                      "description": "description",
                      "experience_id": "experience_id",
                      "external_id": "external_id",
                      "icon": "icon",
                      "id": "id",
                      "links": [
                        "links",
                        "links"
                      ],
                      "thumbnail": {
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
                      "title": "title",
                      "updated_at": "updated_at"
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
                      "body": "body",
                      "categories": [
                        "categories",
                        "categories"
                      ],
                      "color": "color",
                      "created_at": "created_at",
                      "created_by_user_id": "created_by_user_id",
                      "description": "description",
                      "experience_id": "experience_id",
                      "external_id": "external_id",
                      "icon": "icon",
                      "id": "id",
                      "links": [
                        "links",
                        "links"
                      ],
                      "thumbnail": {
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
                      "title": "title",
                      "updated_at": "updated_at"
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
        let expectedResponse = ListArticlesResponse(
            data: [
                Article(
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
                    body: Nullable<String>.value("body"),
                    categories: [
                        "categories",
                        "categories"
                    ],
                    color: Nullable<String>.value("color"),
                    createdAt: "created_at",
                    createdByUserId: Nullable<String>.value("created_by_user_id"),
                    description: Nullable<String>.value("description"),
                    experienceId: "experience_id",
                    externalId: Nullable<String>.value("external_id"),
                    icon: Nullable<String>.value("icon"),
                    id: "id",
                    links: [
                        "links",
                        "links"
                    ],
                    thumbnail: Nullable<File>.value(File(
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
                    )),
                    title: "title",
                    updatedAt: "updated_at"
                ),
                Article(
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
                    body: Nullable<String>.value("body"),
                    categories: [
                        "categories",
                        "categories"
                    ],
                    color: Nullable<String>.value("color"),
                    createdAt: "created_at",
                    createdByUserId: Nullable<String>.value("created_by_user_id"),
                    description: Nullable<String>.value("description"),
                    experienceId: "experience_id",
                    externalId: Nullable<String>.value("external_id"),
                    icon: Nullable<String>.value("icon"),
                    id: "id",
                    links: [
                        "links",
                        "links"
                    ],
                    thumbnail: Nullable<File>.value(File(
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
                    )),
                    title: "title",
                    updatedAt: "updated_at"
                )
            ],
            pageInfo: ListArticlesResponsePageInfo(
                endCursor: Nullable<String>.value("end_cursor"),
                hasNextPage: true,
                hasPreviousPage: true,
                startCursor: Nullable<String>.value("start_cursor")
            )
        )
        let response = try await client.articles.list(requestOptions: RequestOptions(additionalHeaders: stub.headers))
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
                  "body": "1. Wash\n2. Clay\n3. Polish",
                  "categories": [
                    "Checklists"
                  ],
                  "color": "green",
                  "created_at": "2026-01-01T12:00:00.000Z",
                  "created_by_user_id": "created_by_user_id",
                  "description": "The three stages we use.",
                  "experience_id": "exp_xxxxxxxxxxxxxx",
                  "external_id": "wx_4821",
                  "icon": "book20",
                  "id": "art_xxxxxxxxxxxxxx",
                  "links": [
                    "https://example.com/polish"
                  ],
                  "thumbnail": {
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
                  },
                  "title": "Paint correction steps",
                  "updated_at": "2026-01-01T12:00:00.000Z"
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = Article(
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
            body: Nullable<String>.value("1. Wash\n2. Clay\n3. Polish"),
            categories: [
                "Checklists"
            ],
            color: Nullable<String>.value("green"),
            createdAt: "2026-01-01T12:00:00.000Z",
            createdByUserId: Nullable<String>.value("created_by_user_id"),
            description: Nullable<String>.value("The three stages we use."),
            experienceId: "exp_xxxxxxxxxxxxxx",
            externalId: Nullable<String>.value("wx_4821"),
            icon: Nullable<String>.value("book20"),
            id: "art_xxxxxxxxxxxxxx",
            links: [
                "https://example.com/polish"
            ],
            thumbnail: Nullable<File>.value(File(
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
            )),
            title: "Paint correction steps",
            updatedAt: "2026-01-01T12:00:00.000Z"
        )
        let response = try await client.articles.create(
            request: .init(
                experienceId: "exp_xxxxxxxxxxxxxx",
                title: "Wheel cleaning"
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
                  "body": "body",
                  "categories": [
                    "categories",
                    "categories"
                  ],
                  "color": "color",
                  "created_at": "created_at",
                  "created_by_user_id": "created_by_user_id",
                  "description": "description",
                  "experience_id": "experience_id",
                  "external_id": "external_id",
                  "icon": "icon",
                  "id": "id",
                  "links": [
                    "links",
                    "links"
                  ],
                  "thumbnail": {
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
                  "title": "title",
                  "updated_at": "updated_at"
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = Article(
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
            body: Nullable<String>.value("body"),
            categories: [
                "categories",
                "categories"
            ],
            color: Nullable<String>.value("color"),
            createdAt: "created_at",
            createdByUserId: Nullable<String>.value("created_by_user_id"),
            description: Nullable<String>.value("description"),
            experienceId: "experience_id",
            externalId: Nullable<String>.value("external_id"),
            icon: Nullable<String>.value("icon"),
            id: "id",
            links: [
                "links",
                "links"
            ],
            thumbnail: Nullable<File>.value(File(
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
            )),
            title: "title",
            updatedAt: "updated_at"
        )
        let response = try await client.articles.create(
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
                  "body": "1. Wash\n2. Clay\n3. Polish",
                  "categories": [
                    "Checklists"
                  ],
                  "color": "green",
                  "created_at": "2026-01-01T12:00:00.000Z",
                  "created_by_user_id": "created_by_user_id",
                  "description": "The three stages we use.",
                  "experience_id": "exp_xxxxxxxxxxxxxx",
                  "external_id": "wx_4821",
                  "icon": "book20",
                  "id": "art_xxxxxxxxxxxxxx",
                  "links": [
                    "https://example.com/polish"
                  ],
                  "thumbnail": {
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
                  },
                  "title": "Paint correction steps",
                  "updated_at": "2026-01-01T12:00:00.000Z"
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = Article(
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
            body: Nullable<String>.value("1. Wash\n2. Clay\n3. Polish"),
            categories: [
                "Checklists"
            ],
            color: Nullable<String>.value("green"),
            createdAt: "2026-01-01T12:00:00.000Z",
            createdByUserId: Nullable<String>.value("created_by_user_id"),
            description: Nullable<String>.value("The three stages we use."),
            experienceId: "exp_xxxxxxxxxxxxxx",
            externalId: Nullable<String>.value("wx_4821"),
            icon: Nullable<String>.value("book20"),
            id: "art_xxxxxxxxxxxxxx",
            links: [
                "https://example.com/polish"
            ],
            thumbnail: Nullable<File>.value(File(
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
            )),
            title: "Paint correction steps",
            updatedAt: "2026-01-01T12:00:00.000Z"
        )
        let response = try await client.articles.retrieve(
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
                  "body": "body",
                  "categories": [
                    "categories",
                    "categories"
                  ],
                  "color": "color",
                  "created_at": "created_at",
                  "created_by_user_id": "created_by_user_id",
                  "description": "description",
                  "experience_id": "experience_id",
                  "external_id": "external_id",
                  "icon": "icon",
                  "id": "id",
                  "links": [
                    "links",
                    "links"
                  ],
                  "thumbnail": {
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
                  "title": "title",
                  "updated_at": "updated_at"
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = Article(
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
            body: Nullable<String>.value("body"),
            categories: [
                "categories",
                "categories"
            ],
            color: Nullable<String>.value("color"),
            createdAt: "created_at",
            createdByUserId: Nullable<String>.value("created_by_user_id"),
            description: Nullable<String>.value("description"),
            experienceId: "experience_id",
            externalId: Nullable<String>.value("external_id"),
            icon: Nullable<String>.value("icon"),
            id: "id",
            links: [
                "links",
                "links"
            ],
            thumbnail: Nullable<File>.value(File(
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
            )),
            title: "title",
            updatedAt: "updated_at"
        )
        let response = try await client.articles.retrieve(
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
                  "id": "art_xxxxxxxxxxxxxx"
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = DeleteArticlesResponse(
            deleted: true,
            id: "art_xxxxxxxxxxxxxx"
        )
        let response = try await client.articles.delete(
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
        let expectedResponse = DeleteArticlesResponse(
            deleted: true,
            id: "id"
        )
        let response = try await client.articles.delete(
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
                  "body": "1. Wash\n2. Clay\n3. Polish",
                  "categories": [
                    "Checklists"
                  ],
                  "color": "green",
                  "created_at": "2026-01-01T12:00:00.000Z",
                  "created_by_user_id": "created_by_user_id",
                  "description": "The three stages we use.",
                  "experience_id": "exp_xxxxxxxxxxxxxx",
                  "external_id": "wx_4821",
                  "icon": "book20",
                  "id": "art_xxxxxxxxxxxxxx",
                  "links": [
                    "https://example.com/polish"
                  ],
                  "thumbnail": {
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
                  },
                  "title": "Paint correction steps",
                  "updated_at": "2026-01-01T12:00:00.000Z"
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = Article(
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
            body: Nullable<String>.value("1. Wash\n2. Clay\n3. Polish"),
            categories: [
                "Checklists"
            ],
            color: Nullable<String>.value("green"),
            createdAt: "2026-01-01T12:00:00.000Z",
            createdByUserId: Nullable<String>.value("created_by_user_id"),
            description: Nullable<String>.value("The three stages we use."),
            experienceId: "exp_xxxxxxxxxxxxxx",
            externalId: Nullable<String>.value("wx_4821"),
            icon: Nullable<String>.value("book20"),
            id: "art_xxxxxxxxxxxxxx",
            links: [
                "https://example.com/polish"
            ],
            thumbnail: Nullable<File>.value(File(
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
            )),
            title: "Paint correction steps",
            updatedAt: "2026-01-01T12:00:00.000Z"
        )
        let response = try await client.articles.update(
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
                  "body": "body",
                  "categories": [
                    "categories",
                    "categories"
                  ],
                  "color": "color",
                  "created_at": "created_at",
                  "created_by_user_id": "created_by_user_id",
                  "description": "description",
                  "experience_id": "experience_id",
                  "external_id": "external_id",
                  "icon": "icon",
                  "id": "id",
                  "links": [
                    "links",
                    "links"
                  ],
                  "thumbnail": {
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
                  "title": "title",
                  "updated_at": "updated_at"
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = Article(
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
            body: Nullable<String>.value("body"),
            categories: [
                "categories",
                "categories"
            ],
            color: Nullable<String>.value("color"),
            createdAt: "created_at",
            createdByUserId: Nullable<String>.value("created_by_user_id"),
            description: Nullable<String>.value("description"),
            experienceId: "experience_id",
            externalId: Nullable<String>.value("external_id"),
            icon: Nullable<String>.value("icon"),
            id: "id",
            links: [
                "links",
                "links"
            ],
            thumbnail: Nullable<File>.value(File(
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
            )),
            title: "title",
            updatedAt: "updated_at"
        )
        let response = try await client.articles.update(
            id: "id",
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }
}
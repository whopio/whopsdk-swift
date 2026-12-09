import Foundation
import Testing
import WhopSDK

@Suite("ImportsClient Wire Tests") struct ImportsClientWireTests {
    @Test func list1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "data": [
                    {
                      "account_id": "biz_xxxxxxxxxxxxxx",
                      "completed_at": "completed_at",
                      "created_at": "2026-01-01T12:00:00.000Z",
                      "error_count": 0,
                      "error_message": "error_message",
                      "errors": [
                        {
                          "message": "Bad price",
                          "source_id": "p2",
                          "type": "customers"
                        }
                      ],
                      "id": "imp_xxxxxxxxxxxxxx",
                      "preview": [
                        {
                          "total": 2,
                          "type": "customers"
                        }
                      ],
                      "results": [
                        {
                          "created": 1,
                          "failed": 1,
                          "skipped": 0,
                          "total": 3,
                          "type": "customers",
                          "updated": 0
                        }
                      ],
                      "source": "jobber",
                      "started_at": "2026-01-01T12:00:00.000Z",
                      "status": "previewing",
                      "types": [
                        "customers"
                      ],
                      "updated_at": "2026-01-01T12:00:00.000Z",
                      "url": "https://shop.example.com"
                    }
                  ],
                  "page_info": {
                    "end_cursor": "WyJjdXJzb3IiLDFd",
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
        let expectedResponse = ListImportsResponse(
            data: [
                Import(
                    accountId: "biz_xxxxxxxxxxxxxx",
                    completedAt: Nullable<String>.value("completed_at"),
                    createdAt: "2026-01-01T12:00:00.000Z",
                    errorCount: 0,
                    errorMessage: Nullable<String>.value("error_message"),
                    errors: [
                        ImportFailure(
                            message: "Bad price",
                            sourceId: "p2",
                            type: ImportFailureType.customers
                        )
                    ],
                    id: "imp_xxxxxxxxxxxxxx",
                    preview: [
                        ImportPreview(
                            total: 2,
                            type: ImportPreviewType.customers
                        )
                    ],
                    results: [
                        ImportCount(
                            created: 1,
                            failed: 1,
                            skipped: 0,
                            total: 3,
                            type: ImportCountType.customers,
                            updated: 0
                        )
                    ],
                    source: ImportSource.jobber,
                    startedAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
                    status: ImportStatus.previewing,
                    types: [
                        ImportTypesItem.customers
                    ],
                    updatedAt: "2026-01-01T12:00:00.000Z",
                    url: Nullable<String>.value("https://shop.example.com")
                )
            ],
            pageInfo: ListImportsResponsePageInfo(
                endCursor: Nullable<String>.value("WyJjdXJzb3IiLDFd"),
                hasNextPage: false,
                hasPreviousPage: false,
                startCursor: Nullable<String>.value("WyJjdXJzb3IiLDFd")
            )
        )
        let response = try await client.imports.list(
            accountId: "account_id",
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
                      "account_id": "account_id",
                      "completed_at": "completed_at",
                      "created_at": "created_at",
                      "error_count": 1,
                      "error_message": "error_message",
                      "errors": [
                        {
                          "message": "message",
                          "source_id": "source_id",
                          "type": "customers"
                        },
                        {
                          "message": "message",
                          "source_id": "source_id",
                          "type": "customers"
                        }
                      ],
                      "id": "id",
                      "preview": [
                        {
                          "total": 1,
                          "type": "customers"
                        },
                        {
                          "total": 1,
                          "type": "customers"
                        }
                      ],
                      "results": [
                        {
                          "created": 1,
                          "failed": 1,
                          "skipped": 1,
                          "total": 1,
                          "type": "customers",
                          "updated": 1
                        },
                        {
                          "created": 1,
                          "failed": 1,
                          "skipped": 1,
                          "total": 1,
                          "type": "customers",
                          "updated": 1
                        }
                      ],
                      "source": "jobber",
                      "started_at": "started_at",
                      "status": "previewing",
                      "types": [
                        "customers",
                        "customers"
                      ],
                      "updated_at": "updated_at",
                      "url": "url"
                    },
                    {
                      "account_id": "account_id",
                      "completed_at": "completed_at",
                      "created_at": "created_at",
                      "error_count": 1,
                      "error_message": "error_message",
                      "errors": [
                        {
                          "message": "message",
                          "source_id": "source_id",
                          "type": "customers"
                        },
                        {
                          "message": "message",
                          "source_id": "source_id",
                          "type": "customers"
                        }
                      ],
                      "id": "id",
                      "preview": [
                        {
                          "total": 1,
                          "type": "customers"
                        },
                        {
                          "total": 1,
                          "type": "customers"
                        }
                      ],
                      "results": [
                        {
                          "created": 1,
                          "failed": 1,
                          "skipped": 1,
                          "total": 1,
                          "type": "customers",
                          "updated": 1
                        },
                        {
                          "created": 1,
                          "failed": 1,
                          "skipped": 1,
                          "total": 1,
                          "type": "customers",
                          "updated": 1
                        }
                      ],
                      "source": "jobber",
                      "started_at": "started_at",
                      "status": "previewing",
                      "types": [
                        "customers",
                        "customers"
                      ],
                      "updated_at": "updated_at",
                      "url": "url"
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
        let expectedResponse = ListImportsResponse(
            data: [
                Import(
                    accountId: "account_id",
                    completedAt: Nullable<String>.value("completed_at"),
                    createdAt: "created_at",
                    errorCount: 1,
                    errorMessage: Nullable<String>.value("error_message"),
                    errors: [
                        ImportFailure(
                            message: "message",
                            sourceId: "source_id",
                            type: ImportFailureType.customers
                        ),
                        ImportFailure(
                            message: "message",
                            sourceId: "source_id",
                            type: ImportFailureType.customers
                        )
                    ],
                    id: "id",
                    preview: [
                        ImportPreview(
                            total: 1,
                            type: ImportPreviewType.customers
                        ),
                        ImportPreview(
                            total: 1,
                            type: ImportPreviewType.customers
                        )
                    ],
                    results: [
                        ImportCount(
                            created: 1,
                            failed: 1,
                            skipped: 1,
                            total: 1,
                            type: ImportCountType.customers,
                            updated: 1
                        ),
                        ImportCount(
                            created: 1,
                            failed: 1,
                            skipped: 1,
                            total: 1,
                            type: ImportCountType.customers,
                            updated: 1
                        )
                    ],
                    source: ImportSource.jobber,
                    startedAt: Nullable<String>.value("started_at"),
                    status: ImportStatus.previewing,
                    types: [
                        ImportTypesItem.customers,
                        ImportTypesItem.customers
                    ],
                    updatedAt: "updated_at",
                    url: Nullable<String>.value("url")
                ),
                Import(
                    accountId: "account_id",
                    completedAt: Nullable<String>.value("completed_at"),
                    createdAt: "created_at",
                    errorCount: 1,
                    errorMessage: Nullable<String>.value("error_message"),
                    errors: [
                        ImportFailure(
                            message: "message",
                            sourceId: "source_id",
                            type: ImportFailureType.customers
                        ),
                        ImportFailure(
                            message: "message",
                            sourceId: "source_id",
                            type: ImportFailureType.customers
                        )
                    ],
                    id: "id",
                    preview: [
                        ImportPreview(
                            total: 1,
                            type: ImportPreviewType.customers
                        ),
                        ImportPreview(
                            total: 1,
                            type: ImportPreviewType.customers
                        )
                    ],
                    results: [
                        ImportCount(
                            created: 1,
                            failed: 1,
                            skipped: 1,
                            total: 1,
                            type: ImportCountType.customers,
                            updated: 1
                        ),
                        ImportCount(
                            created: 1,
                            failed: 1,
                            skipped: 1,
                            total: 1,
                            type: ImportCountType.customers,
                            updated: 1
                        )
                    ],
                    source: ImportSource.jobber,
                    startedAt: Nullable<String>.value("started_at"),
                    status: ImportStatus.previewing,
                    types: [
                        ImportTypesItem.customers,
                        ImportTypesItem.customers
                    ],
                    updatedAt: "updated_at",
                    url: Nullable<String>.value("url")
                )
            ],
            pageInfo: ListImportsResponsePageInfo(
                endCursor: Nullable<String>.value("end_cursor"),
                hasNextPage: true,
                hasPreviousPage: true,
                startCursor: Nullable<String>.value("start_cursor")
            )
        )
        let response = try await client.imports.list(
            accountId: "account_id",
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
                  "account_id": "biz_xxxxxxxxxxxxxx",
                  "completed_at": "completed_at",
                  "created_at": "2026-01-01T12:00:00.000Z",
                  "error_count": 0,
                  "error_message": "error_message",
                  "errors": [
                    {
                      "message": "Bad price",
                      "source_id": "p2",
                      "type": "customers"
                    }
                  ],
                  "id": "imp_xxxxxxxxxxxxxx",
                  "preview": [
                    {
                      "total": 2,
                      "type": "customers"
                    }
                  ],
                  "results": [
                    {
                      "created": 1,
                      "failed": 1,
                      "skipped": 0,
                      "total": 3,
                      "type": "customers",
                      "updated": 0
                    }
                  ],
                  "source": "jobber",
                  "started_at": "2026-01-01T12:00:00.000Z",
                  "status": "previewing",
                  "types": [
                    "customers"
                  ],
                  "updated_at": "2026-01-01T12:00:00.000Z",
                  "url": "https://shop.example.com"
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = Import(
            accountId: "biz_xxxxxxxxxxxxxx",
            completedAt: Nullable<String>.value("completed_at"),
            createdAt: "2026-01-01T12:00:00.000Z",
            errorCount: 0,
            errorMessage: Nullable<String>.value("error_message"),
            errors: [
                ImportFailure(
                    message: "Bad price",
                    sourceId: "p2",
                    type: ImportFailureType.customers
                )
            ],
            id: "imp_xxxxxxxxxxxxxx",
            preview: [
                ImportPreview(
                    total: 2,
                    type: ImportPreviewType.customers
                )
            ],
            results: [
                ImportCount(
                    created: 1,
                    failed: 1,
                    skipped: 0,
                    total: 3,
                    type: ImportCountType.customers,
                    updated: 0
                )
            ],
            source: ImportSource.jobber,
            startedAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            status: ImportStatus.previewing,
            types: [
                ImportTypesItem.customers
            ],
            updatedAt: "2026-01-01T12:00:00.000Z",
            url: Nullable<String>.value("https://shop.example.com")
        )
        let response = try await client.imports.create(
            request: .init(
                accountId: "biz_xxxxxxxxxxxxxx",
                source: .jobber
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
                  "completed_at": "completed_at",
                  "created_at": "created_at",
                  "error_count": 1,
                  "error_message": "error_message",
                  "errors": [
                    {
                      "message": "message",
                      "source_id": "source_id",
                      "type": "customers"
                    },
                    {
                      "message": "message",
                      "source_id": "source_id",
                      "type": "customers"
                    }
                  ],
                  "id": "id",
                  "preview": [
                    {
                      "total": 1,
                      "type": "customers"
                    },
                    {
                      "total": 1,
                      "type": "customers"
                    }
                  ],
                  "results": [
                    {
                      "created": 1,
                      "failed": 1,
                      "skipped": 1,
                      "total": 1,
                      "type": "customers",
                      "updated": 1
                    },
                    {
                      "created": 1,
                      "failed": 1,
                      "skipped": 1,
                      "total": 1,
                      "type": "customers",
                      "updated": 1
                    }
                  ],
                  "source": "jobber",
                  "started_at": "started_at",
                  "status": "previewing",
                  "types": [
                    "customers",
                    "customers"
                  ],
                  "updated_at": "updated_at",
                  "url": "url"
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = Import(
            accountId: "account_id",
            completedAt: Nullable<String>.value("completed_at"),
            createdAt: "created_at",
            errorCount: 1,
            errorMessage: Nullable<String>.value("error_message"),
            errors: [
                ImportFailure(
                    message: "message",
                    sourceId: "source_id",
                    type: ImportFailureType.customers
                ),
                ImportFailure(
                    message: "message",
                    sourceId: "source_id",
                    type: ImportFailureType.customers
                )
            ],
            id: "id",
            preview: [
                ImportPreview(
                    total: 1,
                    type: ImportPreviewType.customers
                ),
                ImportPreview(
                    total: 1,
                    type: ImportPreviewType.customers
                )
            ],
            results: [
                ImportCount(
                    created: 1,
                    failed: 1,
                    skipped: 1,
                    total: 1,
                    type: ImportCountType.customers,
                    updated: 1
                ),
                ImportCount(
                    created: 1,
                    failed: 1,
                    skipped: 1,
                    total: 1,
                    type: ImportCountType.customers,
                    updated: 1
                )
            ],
            source: ImportSource.jobber,
            startedAt: Nullable<String>.value("started_at"),
            status: ImportStatus.previewing,
            types: [
                ImportTypesItem.customers,
                ImportTypesItem.customers
            ],
            updatedAt: "updated_at",
            url: Nullable<String>.value("url")
        )
        let response = try await client.imports.create(
            request: .init(
                accountId: "account_id",
                source: .jobber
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
                  "account_id": "biz_xxxxxxxxxxxxxx",
                  "completed_at": "completed_at",
                  "created_at": "2026-01-01T12:00:00.000Z",
                  "error_count": 0,
                  "error_message": "error_message",
                  "errors": [
                    {
                      "message": "Bad price",
                      "source_id": "p2",
                      "type": "customers"
                    }
                  ],
                  "id": "imp_xxxxxxxxxxxxxx",
                  "preview": [
                    {
                      "total": 2,
                      "type": "customers"
                    }
                  ],
                  "results": [
                    {
                      "created": 1,
                      "failed": 1,
                      "skipped": 0,
                      "total": 3,
                      "type": "customers",
                      "updated": 0
                    }
                  ],
                  "source": "jobber",
                  "started_at": "2026-01-01T12:00:00.000Z",
                  "status": "previewing",
                  "types": [
                    "customers"
                  ],
                  "updated_at": "2026-01-01T12:00:00.000Z",
                  "url": "https://shop.example.com"
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = Import(
            accountId: "biz_xxxxxxxxxxxxxx",
            completedAt: Nullable<String>.value("completed_at"),
            createdAt: "2026-01-01T12:00:00.000Z",
            errorCount: 0,
            errorMessage: Nullable<String>.value("error_message"),
            errors: [
                ImportFailure(
                    message: "Bad price",
                    sourceId: "p2",
                    type: ImportFailureType.customers
                )
            ],
            id: "imp_xxxxxxxxxxxxxx",
            preview: [
                ImportPreview(
                    total: 2,
                    type: ImportPreviewType.customers
                )
            ],
            results: [
                ImportCount(
                    created: 1,
                    failed: 1,
                    skipped: 0,
                    total: 3,
                    type: ImportCountType.customers,
                    updated: 0
                )
            ],
            source: ImportSource.jobber,
            startedAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            status: ImportStatus.previewing,
            types: [
                ImportTypesItem.customers
            ],
            updatedAt: "2026-01-01T12:00:00.000Z",
            url: Nullable<String>.value("https://shop.example.com")
        )
        let response = try await client.imports.retrieve(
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
                  "completed_at": "completed_at",
                  "created_at": "created_at",
                  "error_count": 1,
                  "error_message": "error_message",
                  "errors": [
                    {
                      "message": "message",
                      "source_id": "source_id",
                      "type": "customers"
                    },
                    {
                      "message": "message",
                      "source_id": "source_id",
                      "type": "customers"
                    }
                  ],
                  "id": "id",
                  "preview": [
                    {
                      "total": 1,
                      "type": "customers"
                    },
                    {
                      "total": 1,
                      "type": "customers"
                    }
                  ],
                  "results": [
                    {
                      "created": 1,
                      "failed": 1,
                      "skipped": 1,
                      "total": 1,
                      "type": "customers",
                      "updated": 1
                    },
                    {
                      "created": 1,
                      "failed": 1,
                      "skipped": 1,
                      "total": 1,
                      "type": "customers",
                      "updated": 1
                    }
                  ],
                  "source": "jobber",
                  "started_at": "started_at",
                  "status": "previewing",
                  "types": [
                    "customers",
                    "customers"
                  ],
                  "updated_at": "updated_at",
                  "url": "url"
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = Import(
            accountId: "account_id",
            completedAt: Nullable<String>.value("completed_at"),
            createdAt: "created_at",
            errorCount: 1,
            errorMessage: Nullable<String>.value("error_message"),
            errors: [
                ImportFailure(
                    message: "message",
                    sourceId: "source_id",
                    type: ImportFailureType.customers
                ),
                ImportFailure(
                    message: "message",
                    sourceId: "source_id",
                    type: ImportFailureType.customers
                )
            ],
            id: "id",
            preview: [
                ImportPreview(
                    total: 1,
                    type: ImportPreviewType.customers
                ),
                ImportPreview(
                    total: 1,
                    type: ImportPreviewType.customers
                )
            ],
            results: [
                ImportCount(
                    created: 1,
                    failed: 1,
                    skipped: 1,
                    total: 1,
                    type: ImportCountType.customers,
                    updated: 1
                ),
                ImportCount(
                    created: 1,
                    failed: 1,
                    skipped: 1,
                    total: 1,
                    type: ImportCountType.customers,
                    updated: 1
                )
            ],
            source: ImportSource.jobber,
            startedAt: Nullable<String>.value("started_at"),
            status: ImportStatus.previewing,
            types: [
                ImportTypesItem.customers,
                ImportTypesItem.customers
            ],
            updatedAt: "updated_at",
            url: Nullable<String>.value("url")
        )
        let response = try await client.imports.retrieve(
            id: "id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func confirm1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "account_id": "biz_xxxxxxxxxxxxxx",
                  "completed_at": "completed_at",
                  "created_at": "2026-01-01T12:00:00.000Z",
                  "error_count": 0,
                  "error_message": "error_message",
                  "errors": [
                    {
                      "message": "Bad price",
                      "source_id": "p2",
                      "type": "customers"
                    }
                  ],
                  "id": "imp_xxxxxxxxxxxxxx",
                  "preview": [
                    {
                      "total": 2,
                      "type": "customers"
                    }
                  ],
                  "results": [
                    {
                      "created": 1,
                      "failed": 1,
                      "skipped": 0,
                      "total": 3,
                      "type": "customers",
                      "updated": 0
                    }
                  ],
                  "source": "jobber",
                  "started_at": "2026-01-01T12:00:00.000Z",
                  "status": "previewing",
                  "types": [
                    "customers"
                  ],
                  "updated_at": "2026-01-01T12:00:00.000Z",
                  "url": "https://shop.example.com"
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = Import(
            accountId: "biz_xxxxxxxxxxxxxx",
            completedAt: Nullable<String>.value("completed_at"),
            createdAt: "2026-01-01T12:00:00.000Z",
            errorCount: 0,
            errorMessage: Nullable<String>.value("error_message"),
            errors: [
                ImportFailure(
                    message: "Bad price",
                    sourceId: "p2",
                    type: ImportFailureType.customers
                )
            ],
            id: "imp_xxxxxxxxxxxxxx",
            preview: [
                ImportPreview(
                    total: 2,
                    type: ImportPreviewType.customers
                )
            ],
            results: [
                ImportCount(
                    created: 1,
                    failed: 1,
                    skipped: 0,
                    total: 3,
                    type: ImportCountType.customers,
                    updated: 0
                )
            ],
            source: ImportSource.jobber,
            startedAt: Nullable<String>.value("2026-01-01T12:00:00.000Z"),
            status: ImportStatus.previewing,
            types: [
                ImportTypesItem.customers
            ],
            updatedAt: "2026-01-01T12:00:00.000Z",
            url: Nullable<String>.value("https://shop.example.com")
        )
        let response = try await client.imports.confirm(
            id: "id",
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func confirm2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "account_id": "account_id",
                  "completed_at": "completed_at",
                  "created_at": "created_at",
                  "error_count": 1,
                  "error_message": "error_message",
                  "errors": [
                    {
                      "message": "message",
                      "source_id": "source_id",
                      "type": "customers"
                    },
                    {
                      "message": "message",
                      "source_id": "source_id",
                      "type": "customers"
                    }
                  ],
                  "id": "id",
                  "preview": [
                    {
                      "total": 1,
                      "type": "customers"
                    },
                    {
                      "total": 1,
                      "type": "customers"
                    }
                  ],
                  "results": [
                    {
                      "created": 1,
                      "failed": 1,
                      "skipped": 1,
                      "total": 1,
                      "type": "customers",
                      "updated": 1
                    },
                    {
                      "created": 1,
                      "failed": 1,
                      "skipped": 1,
                      "total": 1,
                      "type": "customers",
                      "updated": 1
                    }
                  ],
                  "source": "jobber",
                  "started_at": "started_at",
                  "status": "previewing",
                  "types": [
                    "customers",
                    "customers"
                  ],
                  "updated_at": "updated_at",
                  "url": "url"
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = Import(
            accountId: "account_id",
            completedAt: Nullable<String>.value("completed_at"),
            createdAt: "created_at",
            errorCount: 1,
            errorMessage: Nullable<String>.value("error_message"),
            errors: [
                ImportFailure(
                    message: "message",
                    sourceId: "source_id",
                    type: ImportFailureType.customers
                ),
                ImportFailure(
                    message: "message",
                    sourceId: "source_id",
                    type: ImportFailureType.customers
                )
            ],
            id: "id",
            preview: [
                ImportPreview(
                    total: 1,
                    type: ImportPreviewType.customers
                ),
                ImportPreview(
                    total: 1,
                    type: ImportPreviewType.customers
                )
            ],
            results: [
                ImportCount(
                    created: 1,
                    failed: 1,
                    skipped: 1,
                    total: 1,
                    type: ImportCountType.customers,
                    updated: 1
                ),
                ImportCount(
                    created: 1,
                    failed: 1,
                    skipped: 1,
                    total: 1,
                    type: ImportCountType.customers,
                    updated: 1
                )
            ],
            source: ImportSource.jobber,
            startedAt: Nullable<String>.value("started_at"),
            status: ImportStatus.previewing,
            types: [
                ImportTypesItem.customers,
                ImportTypesItem.customers
            ],
            updatedAt: "updated_at",
            url: Nullable<String>.value("url")
        )
        let response = try await client.imports.confirm(
            id: "id",
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }
}
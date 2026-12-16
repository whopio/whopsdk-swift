import Foundation
import Testing
import WhopSDK

@Suite("AutomationStepsClient Wire Tests") struct AutomationStepsClientWireTests {
    @Test func list1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "data": [
                    {
                      "action_type": "wait",
                      "automation_id": "ato_xxxxxxxxxxxxxx",
                      "config": {
                        "delay_seconds": 86400
                      },
                      "created_at": "2026-01-01T12:00:00.000Z",
                      "id": "atos_xxxxxxxxxxxxxx",
                      "issues": [
                        "issues"
                      ],
                      "key": 2,
                      "previous_step_branch": "previous_step_branch",
                      "previous_step_id": "atos_xxxxxxxxxxxxxx",
                      "purpose": "transactional",
                      "sender": {
                        "address": "address",
                        "id": "id",
                        "type": "email_address"
                      },
                      "source_code": "import { message } from \"whop:message\";\nexport const example = {};\nexport const load = () => example;\nexport default () => message.send({ subject: \"Hi\", text: \"Hello\" });\n",
                      "updated_at": "2026-01-01T12:00:00.000Z",
                      "version": 1,
                      "waiting_enrollments_count": 0
                    }
                  ],
                  "page_info": {
                    "end_cursor": "end_cursor",
                    "has_next_page": false,
                    "has_previous_page": false,
                    "start_cursor": "MQ"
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
        let expectedResponse = ListAutomationStepsResponse(
            data: [
                AutomationStep(
                    actionType: AutomationStepActionType.wait,
                    automationId: "ato_xxxxxxxxxxxxxx",
                    config: AutomationStepConfig.automationStepWaitConfig(
                        AutomationStepWaitConfig(
                            delaySeconds: 86400
                        )
                    ),
                    createdAt: "2026-01-01T12:00:00.000Z",
                    id: "atos_xxxxxxxxxxxxxx",
                    issues: [
                        "issues"
                    ],
                    key: 2,
                    previousStepBranch: Nullable<String>.value("previous_step_branch"),
                    previousStepId: Nullable<String>.value("atos_xxxxxxxxxxxxxx"),
                    purpose: Nullable<AutomationStepPurpose>.value(AutomationStepPurpose.transactional),
                    sender: Nullable<AutomationStepSender>.value(AutomationStepSender.emailAddress(
                        .init(
                            address: "address",
                            id: "id",
                            additionalProperties: [
                                "type": JSONValue.string("email_address")
                            ]
                        )
                    )),
                    sourceCode: Nullable<String>.value("import { message } from \"whop:message\";\nexport const example = {};\nexport const load = () => example;\nexport default () => message.send({ subject: \"Hi\", text: \"Hello\" });\n"),
                    updatedAt: "2026-01-01T12:00:00.000Z",
                    version: 1,
                    waitingEnrollmentsCount: 0
                )
            ],
            pageInfo: ListAutomationStepsResponsePageInfo(
                endCursor: Nullable<String>.value("end_cursor"),
                hasNextPage: false,
                hasPreviousPage: false,
                startCursor: Nullable<String>.value("MQ")
            )
        )
        let response = try await client.automationSteps.list(requestOptions: RequestOptions(additionalHeaders: stub.headers))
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
                      "action_type": "wait",
                      "automation_id": "automation_id",
                      "config": {
                        "delay_seconds": 1
                      },
                      "created_at": "created_at",
                      "id": "id",
                      "issues": [
                        "issues",
                        "issues"
                      ],
                      "key": 1,
                      "previous_step_branch": "previous_step_branch",
                      "previous_step_id": "previous_step_id",
                      "purpose": "transactional",
                      "sender": {
                        "type": "email_address",
                        "address": "address",
                        "id": "id"
                      },
                      "source_code": "source_code",
                      "updated_at": "updated_at",
                      "version": 1,
                      "waiting_enrollments_count": 1
                    },
                    {
                      "action_type": "wait",
                      "automation_id": "automation_id",
                      "config": {
                        "delay_seconds": 1
                      },
                      "created_at": "created_at",
                      "id": "id",
                      "issues": [
                        "issues",
                        "issues"
                      ],
                      "key": 1,
                      "previous_step_branch": "previous_step_branch",
                      "previous_step_id": "previous_step_id",
                      "purpose": "transactional",
                      "sender": {
                        "type": "email_address",
                        "address": "address",
                        "id": "id"
                      },
                      "source_code": "source_code",
                      "updated_at": "updated_at",
                      "version": 1,
                      "waiting_enrollments_count": 1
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
        let expectedResponse = ListAutomationStepsResponse(
            data: [
                AutomationStep(
                    actionType: AutomationStepActionType.wait,
                    automationId: "automation_id",
                    config: AutomationStepConfig.automationStepWaitConfig(
                        AutomationStepWaitConfig(
                            delaySeconds: 1
                        )
                    ),
                    createdAt: "created_at",
                    id: "id",
                    issues: [
                        "issues",
                        "issues"
                    ],
                    key: 1,
                    previousStepBranch: Nullable<String>.value("previous_step_branch"),
                    previousStepId: Nullable<String>.value("previous_step_id"),
                    purpose: Nullable<AutomationStepPurpose>.value(AutomationStepPurpose.transactional),
                    sender: Nullable<AutomationStepSender>.value(AutomationStepSender.emailAddress(
                        .init(
                            address: "address",
                            id: "id",
                            additionalProperties: [
                                "type": JSONValue.string("email_address")
                            ]
                        )
                    )),
                    sourceCode: Nullable<String>.value("source_code"),
                    updatedAt: "updated_at",
                    version: 1,
                    waitingEnrollmentsCount: 1
                ),
                AutomationStep(
                    actionType: AutomationStepActionType.wait,
                    automationId: "automation_id",
                    config: AutomationStepConfig.automationStepWaitConfig(
                        AutomationStepWaitConfig(
                            delaySeconds: 1
                        )
                    ),
                    createdAt: "created_at",
                    id: "id",
                    issues: [
                        "issues",
                        "issues"
                    ],
                    key: 1,
                    previousStepBranch: Nullable<String>.value("previous_step_branch"),
                    previousStepId: Nullable<String>.value("previous_step_id"),
                    purpose: Nullable<AutomationStepPurpose>.value(AutomationStepPurpose.transactional),
                    sender: Nullable<AutomationStepSender>.value(AutomationStepSender.emailAddress(
                        .init(
                            address: "address",
                            id: "id",
                            additionalProperties: [
                                "type": JSONValue.string("email_address")
                            ]
                        )
                    )),
                    sourceCode: Nullable<String>.value("source_code"),
                    updatedAt: "updated_at",
                    version: 1,
                    waitingEnrollmentsCount: 1
                )
            ],
            pageInfo: ListAutomationStepsResponsePageInfo(
                endCursor: Nullable<String>.value("end_cursor"),
                hasNextPage: true,
                hasPreviousPage: true,
                startCursor: Nullable<String>.value("start_cursor")
            )
        )
        let response = try await client.automationSteps.list(requestOptions: RequestOptions(additionalHeaders: stub.headers))
        try #require(response == expectedResponse)
    }

    @Test func create1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "action_type": "wait",
                  "automation_id": "ato_xxxxxxxxxxxxxx",
                  "config": {
                    "delay_seconds": 86400
                  },
                  "created_at": "2026-01-01T12:00:00.000Z",
                  "id": "atos_xxxxxxxxxxxxxx",
                  "issues": [
                    "issues"
                  ],
                  "key": 2,
                  "previous_step_branch": "previous_step_branch",
                  "previous_step_id": "atos_xxxxxxxxxxxxxx",
                  "purpose": "transactional",
                  "sender": {
                    "address": "address",
                    "id": "id",
                    "type": "email_address"
                  },
                  "source_code": "import { message } from \"whop:message\";\nexport const example = {};\nexport const load = () => example;\nexport default () => message.send({ subject: \"Hi\", text: \"Hello\" });\n",
                  "updated_at": "2026-01-01T12:00:00.000Z",
                  "version": 1,
                  "waiting_enrollments_count": 0
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = AutomationStep(
            actionType: AutomationStepActionType.wait,
            automationId: "ato_xxxxxxxxxxxxxx",
            config: AutomationStepConfig.automationStepWaitConfig(
                AutomationStepWaitConfig(
                    delaySeconds: 86400
                )
            ),
            createdAt: "2026-01-01T12:00:00.000Z",
            id: "atos_xxxxxxxxxxxxxx",
            issues: [
                "issues"
            ],
            key: 2,
            previousStepBranch: Nullable<String>.value("previous_step_branch"),
            previousStepId: Nullable<String>.value("atos_xxxxxxxxxxxxxx"),
            purpose: Nullable<AutomationStepPurpose>.value(AutomationStepPurpose.transactional),
            sender: Nullable<AutomationStepSender>.value(AutomationStepSender.emailAddress(
                .init(
                    address: "address",
                    id: "id",
                    additionalProperties: [
                        "type": JSONValue.string("email_address")
                    ]
                )
            )),
            sourceCode: Nullable<String>.value("import { message } from \"whop:message\";\nexport const example = {};\nexport const load = () => example;\nexport default () => message.send({ subject: \"Hi\", text: \"Hello\" });\n"),
            updatedAt: "2026-01-01T12:00:00.000Z",
            version: 1,
            waitingEnrollmentsCount: 0
        )
        let response = try await client.automationSteps.create(
            request: .init(
                actionType: .wait,
                automationId: "ato_xxxxxxxxxxxxxx"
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
                  "action_type": "wait",
                  "automation_id": "automation_id",
                  "config": {
                    "delay_seconds": 1
                  },
                  "created_at": "created_at",
                  "id": "id",
                  "issues": [
                    "issues",
                    "issues"
                  ],
                  "key": 1,
                  "previous_step_branch": "previous_step_branch",
                  "previous_step_id": "previous_step_id",
                  "purpose": "transactional",
                  "sender": {
                    "type": "email_address",
                    "address": "address",
                    "id": "id"
                  },
                  "source_code": "source_code",
                  "updated_at": "updated_at",
                  "version": 1,
                  "waiting_enrollments_count": 1
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = AutomationStep(
            actionType: AutomationStepActionType.wait,
            automationId: "automation_id",
            config: AutomationStepConfig.automationStepWaitConfig(
                AutomationStepWaitConfig(
                    delaySeconds: 1
                )
            ),
            createdAt: "created_at",
            id: "id",
            issues: [
                "issues",
                "issues"
            ],
            key: 1,
            previousStepBranch: Nullable<String>.value("previous_step_branch"),
            previousStepId: Nullable<String>.value("previous_step_id"),
            purpose: Nullable<AutomationStepPurpose>.value(AutomationStepPurpose.transactional),
            sender: Nullable<AutomationStepSender>.value(AutomationStepSender.emailAddress(
                .init(
                    address: "address",
                    id: "id",
                    additionalProperties: [
                        "type": JSONValue.string("email_address")
                    ]
                )
            )),
            sourceCode: Nullable<String>.value("source_code"),
            updatedAt: "updated_at",
            version: 1,
            waitingEnrollmentsCount: 1
        )
        let response = try await client.automationSteps.create(
            request: .init(
                actionType: .wait,
                automationId: "automation_id"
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
                  "action_type": "wait",
                  "automation_id": "ato_xxxxxxxxxxxxxx",
                  "config": {
                    "delay_seconds": 86400
                  },
                  "created_at": "2026-01-01T12:00:00.000Z",
                  "id": "atos_xxxxxxxxxxxxxx",
                  "issues": [
                    "issues"
                  ],
                  "key": 2,
                  "previous_step_branch": "previous_step_branch",
                  "previous_step_id": "atos_xxxxxxxxxxxxxx",
                  "purpose": "transactional",
                  "sender": {
                    "address": "address",
                    "id": "id",
                    "type": "email_address"
                  },
                  "source_code": "import { message } from \"whop:message\";\nexport const example = {};\nexport const load = () => example;\nexport default () => message.send({ subject: \"Hi\", text: \"Hello\" });\n",
                  "updated_at": "2026-01-01T12:00:00.000Z",
                  "version": 1,
                  "waiting_enrollments_count": 0
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = AutomationStep(
            actionType: AutomationStepActionType.wait,
            automationId: "ato_xxxxxxxxxxxxxx",
            config: AutomationStepConfig.automationStepWaitConfig(
                AutomationStepWaitConfig(
                    delaySeconds: 86400
                )
            ),
            createdAt: "2026-01-01T12:00:00.000Z",
            id: "atos_xxxxxxxxxxxxxx",
            issues: [
                "issues"
            ],
            key: 2,
            previousStepBranch: Nullable<String>.value("previous_step_branch"),
            previousStepId: Nullable<String>.value("atos_xxxxxxxxxxxxxx"),
            purpose: Nullable<AutomationStepPurpose>.value(AutomationStepPurpose.transactional),
            sender: Nullable<AutomationStepSender>.value(AutomationStepSender.emailAddress(
                .init(
                    address: "address",
                    id: "id",
                    additionalProperties: [
                        "type": JSONValue.string("email_address")
                    ]
                )
            )),
            sourceCode: Nullable<String>.value("import { message } from \"whop:message\";\nexport const example = {};\nexport const load = () => example;\nexport default () => message.send({ subject: \"Hi\", text: \"Hello\" });\n"),
            updatedAt: "2026-01-01T12:00:00.000Z",
            version: 1,
            waitingEnrollmentsCount: 0
        )
        let response = try await client.automationSteps.retrieve(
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
                  "action_type": "wait",
                  "automation_id": "automation_id",
                  "config": {
                    "delay_seconds": 1
                  },
                  "created_at": "created_at",
                  "id": "id",
                  "issues": [
                    "issues",
                    "issues"
                  ],
                  "key": 1,
                  "previous_step_branch": "previous_step_branch",
                  "previous_step_id": "previous_step_id",
                  "purpose": "transactional",
                  "sender": {
                    "type": "email_address",
                    "address": "address",
                    "id": "id"
                  },
                  "source_code": "source_code",
                  "updated_at": "updated_at",
                  "version": 1,
                  "waiting_enrollments_count": 1
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = AutomationStep(
            actionType: AutomationStepActionType.wait,
            automationId: "automation_id",
            config: AutomationStepConfig.automationStepWaitConfig(
                AutomationStepWaitConfig(
                    delaySeconds: 1
                )
            ),
            createdAt: "created_at",
            id: "id",
            issues: [
                "issues",
                "issues"
            ],
            key: 1,
            previousStepBranch: Nullable<String>.value("previous_step_branch"),
            previousStepId: Nullable<String>.value("previous_step_id"),
            purpose: Nullable<AutomationStepPurpose>.value(AutomationStepPurpose.transactional),
            sender: Nullable<AutomationStepSender>.value(AutomationStepSender.emailAddress(
                .init(
                    address: "address",
                    id: "id",
                    additionalProperties: [
                        "type": JSONValue.string("email_address")
                    ]
                )
            )),
            sourceCode: Nullable<String>.value("source_code"),
            updatedAt: "updated_at",
            version: 1,
            waitingEnrollmentsCount: 1
        )
        let response = try await client.automationSteps.retrieve(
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
                  "action_type": "wait",
                  "automation_id": "ato_xxxxxxxxxxxxxx",
                  "config": {
                    "delay_seconds": 86400
                  },
                  "created_at": "2026-01-01T12:00:00.000Z",
                  "id": "atos_xxxxxxxxxxxxxx",
                  "issues": [
                    "issues"
                  ],
                  "key": 2,
                  "previous_step_branch": "previous_step_branch",
                  "previous_step_id": "atos_xxxxxxxxxxxxxx",
                  "purpose": "transactional",
                  "sender": {
                    "address": "address",
                    "id": "id",
                    "type": "email_address"
                  },
                  "source_code": "import { message } from \"whop:message\";\nexport const example = {};\nexport const load = () => example;\nexport default () => message.send({ subject: \"Hi\", text: \"Hello\" });\n",
                  "updated_at": "2026-01-01T12:00:00.000Z",
                  "version": 1,
                  "waiting_enrollments_count": 0
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = AutomationStep(
            actionType: AutomationStepActionType.wait,
            automationId: "ato_xxxxxxxxxxxxxx",
            config: AutomationStepConfig.automationStepWaitConfig(
                AutomationStepWaitConfig(
                    delaySeconds: 86400
                )
            ),
            createdAt: "2026-01-01T12:00:00.000Z",
            id: "atos_xxxxxxxxxxxxxx",
            issues: [
                "issues"
            ],
            key: 2,
            previousStepBranch: Nullable<String>.value("previous_step_branch"),
            previousStepId: Nullable<String>.value("atos_xxxxxxxxxxxxxx"),
            purpose: Nullable<AutomationStepPurpose>.value(AutomationStepPurpose.transactional),
            sender: Nullable<AutomationStepSender>.value(AutomationStepSender.emailAddress(
                .init(
                    address: "address",
                    id: "id",
                    additionalProperties: [
                        "type": JSONValue.string("email_address")
                    ]
                )
            )),
            sourceCode: Nullable<String>.value("import { message } from \"whop:message\";\nexport const example = {};\nexport const load = () => example;\nexport default () => message.send({ subject: \"Hi\", text: \"Hello\" });\n"),
            updatedAt: "2026-01-01T12:00:00.000Z",
            version: 1,
            waitingEnrollmentsCount: 0
        )
        let response = try await client.automationSteps.delete(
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
                  "action_type": "wait",
                  "automation_id": "automation_id",
                  "config": {
                    "delay_seconds": 1
                  },
                  "created_at": "created_at",
                  "id": "id",
                  "issues": [
                    "issues",
                    "issues"
                  ],
                  "key": 1,
                  "previous_step_branch": "previous_step_branch",
                  "previous_step_id": "previous_step_id",
                  "purpose": "transactional",
                  "sender": {
                    "type": "email_address",
                    "address": "address",
                    "id": "id"
                  },
                  "source_code": "source_code",
                  "updated_at": "updated_at",
                  "version": 1,
                  "waiting_enrollments_count": 1
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = AutomationStep(
            actionType: AutomationStepActionType.wait,
            automationId: "automation_id",
            config: AutomationStepConfig.automationStepWaitConfig(
                AutomationStepWaitConfig(
                    delaySeconds: 1
                )
            ),
            createdAt: "created_at",
            id: "id",
            issues: [
                "issues",
                "issues"
            ],
            key: 1,
            previousStepBranch: Nullable<String>.value("previous_step_branch"),
            previousStepId: Nullable<String>.value("previous_step_id"),
            purpose: Nullable<AutomationStepPurpose>.value(AutomationStepPurpose.transactional),
            sender: Nullable<AutomationStepSender>.value(AutomationStepSender.emailAddress(
                .init(
                    address: "address",
                    id: "id",
                    additionalProperties: [
                        "type": JSONValue.string("email_address")
                    ]
                )
            )),
            sourceCode: Nullable<String>.value("source_code"),
            updatedAt: "updated_at",
            version: 1,
            waitingEnrollmentsCount: 1
        )
        let response = try await client.automationSteps.delete(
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
                  "action_type": "wait",
                  "automation_id": "ato_xxxxxxxxxxxxxx",
                  "config": {
                    "delay_seconds": 86400
                  },
                  "created_at": "2026-01-01T12:00:00.000Z",
                  "id": "atos_xxxxxxxxxxxxxx",
                  "issues": [
                    "issues"
                  ],
                  "key": 2,
                  "previous_step_branch": "previous_step_branch",
                  "previous_step_id": "atos_xxxxxxxxxxxxxx",
                  "purpose": "transactional",
                  "sender": {
                    "address": "address",
                    "id": "id",
                    "type": "email_address"
                  },
                  "source_code": "import { message } from \"whop:message\";\nexport const example = {};\nexport const load = () => example;\nexport default () => message.send({ subject: \"Hi\", text: \"Hello\" });\n",
                  "updated_at": "2026-01-01T12:00:00.000Z",
                  "version": 1,
                  "waiting_enrollments_count": 0
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = AutomationStep(
            actionType: AutomationStepActionType.wait,
            automationId: "ato_xxxxxxxxxxxxxx",
            config: AutomationStepConfig.automationStepWaitConfig(
                AutomationStepWaitConfig(
                    delaySeconds: 86400
                )
            ),
            createdAt: "2026-01-01T12:00:00.000Z",
            id: "atos_xxxxxxxxxxxxxx",
            issues: [
                "issues"
            ],
            key: 2,
            previousStepBranch: Nullable<String>.value("previous_step_branch"),
            previousStepId: Nullable<String>.value("atos_xxxxxxxxxxxxxx"),
            purpose: Nullable<AutomationStepPurpose>.value(AutomationStepPurpose.transactional),
            sender: Nullable<AutomationStepSender>.value(AutomationStepSender.emailAddress(
                .init(
                    address: "address",
                    id: "id",
                    additionalProperties: [
                        "type": JSONValue.string("email_address")
                    ]
                )
            )),
            sourceCode: Nullable<String>.value("import { message } from \"whop:message\";\nexport const example = {};\nexport const load = () => example;\nexport default () => message.send({ subject: \"Hi\", text: \"Hello\" });\n"),
            updatedAt: "2026-01-01T12:00:00.000Z",
            version: 1,
            waitingEnrollmentsCount: 0
        )
        let response = try await client.automationSteps.update(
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
                  "action_type": "wait",
                  "automation_id": "automation_id",
                  "config": {
                    "delay_seconds": 1
                  },
                  "created_at": "created_at",
                  "id": "id",
                  "issues": [
                    "issues",
                    "issues"
                  ],
                  "key": 1,
                  "previous_step_branch": "previous_step_branch",
                  "previous_step_id": "previous_step_id",
                  "purpose": "transactional",
                  "sender": {
                    "type": "email_address",
                    "address": "address",
                    "id": "id"
                  },
                  "source_code": "source_code",
                  "updated_at": "updated_at",
                  "version": 1,
                  "waiting_enrollments_count": 1
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = AutomationStep(
            actionType: AutomationStepActionType.wait,
            automationId: "automation_id",
            config: AutomationStepConfig.automationStepWaitConfig(
                AutomationStepWaitConfig(
                    delaySeconds: 1
                )
            ),
            createdAt: "created_at",
            id: "id",
            issues: [
                "issues",
                "issues"
            ],
            key: 1,
            previousStepBranch: Nullable<String>.value("previous_step_branch"),
            previousStepId: Nullable<String>.value("previous_step_id"),
            purpose: Nullable<AutomationStepPurpose>.value(AutomationStepPurpose.transactional),
            sender: Nullable<AutomationStepSender>.value(AutomationStepSender.emailAddress(
                .init(
                    address: "address",
                    id: "id",
                    additionalProperties: [
                        "type": JSONValue.string("email_address")
                    ]
                )
            )),
            sourceCode: Nullable<String>.value("source_code"),
            updatedAt: "updated_at",
            version: 1,
            waitingEnrollmentsCount: 1
        )
        let response = try await client.automationSteps.update(
            id: "id",
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func preview1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "action_type": "email",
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
                  "branch": "branch",
                  "html": "<html><body><p>Hi there</p><table role=\"presentation\" data-whop-footer width=\"100%\" cellpadding=\"0\" cellspacing=\"0\" style=\"margin:32px 0 0;border-top:1px solid #e6e6e6;\">\n<tr><td style=\"padding:20px 16px;text-align:center;font-family:-apple-system,BlinkMacSystemFont,'Segoe UI',Helvetica,Arial,sans-serif;font-size:12px;line-height:18px;color:#6f6f6f;\">\n<p style=\"margin:0;\">You&#39;re receiving this because you&#39;re a member of Shine Time Auto Detailing on <a href=\"https://whop.com\" style=\"color:#6f6f6f;text-decoration:underline;\">Whop</a>. <a href=\"{{whop_unsubscribe_url}}\" style=\"color:#6f6f6f;text-decoration:underline;\">Unsubscribe</a></p>\n<!--whop:open-pixel-->\n</td></tr>\n</table>\n\n</body></html>",
                  "outcome": "sent",
                  "preheader": "preheader",
                  "reason": "reason",
                  "subject": "How is your ceramic coating?",
                  "text": "Hi there\n\n--\nYou're receiving this because you're a member of Shine Time Auto Detailing on Whop (https://whop.com). Unsubscribe: {{whop_unsubscribe_url}}"
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = AutomationStepPreview(
            actionType: AutomationStepPreviewActionType.email,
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
            branch: Nullable<String>.value("branch"),
            html: Nullable<String>.value("<html><body><p>Hi there</p><table role=\"presentation\" data-whop-footer width=\"100%\" cellpadding=\"0\" cellspacing=\"0\" style=\"margin:32px 0 0;border-top:1px solid #e6e6e6;\">\n<tr><td style=\"padding:20px 16px;text-align:center;font-family:-apple-system,BlinkMacSystemFont,'Segoe UI',Helvetica,Arial,sans-serif;font-size:12px;line-height:18px;color:#6f6f6f;\">\n<p style=\"margin:0;\">You&#39;re receiving this because you&#39;re a member of Shine Time Auto Detailing on <a href=\"https://whop.com\" style=\"color:#6f6f6f;text-decoration:underline;\">Whop</a>. <a href=\"{{whop_unsubscribe_url}}\" style=\"color:#6f6f6f;text-decoration:underline;\">Unsubscribe</a></p>\n<!--whop:open-pixel-->\n</td></tr>\n</table>\n\n</body></html>"),
            outcome: AutomationStepPreviewOutcome.sent,
            preheader: Nullable<String>.value("preheader"),
            reason: Nullable<String>.value("reason"),
            subject: Nullable<String>.value("How is your ceramic coating?"),
            text: Nullable<String>.value("Hi there\n\n--\nYou're receiving this because you're a member of Shine Time Auto Detailing on Whop (https://whop.com). Unsubscribe: {{whop_unsubscribe_url}}")
        )
        let response = try await client.automationSteps.preview(
            id: "id",
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func preview2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "action_type": "email",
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
                  "branch": "branch",
                  "html": "html",
                  "outcome": "sent",
                  "preheader": "preheader",
                  "reason": "reason",
                  "subject": "subject",
                  "text": "text"
                }
                """#.utf8
            )
        )
        let client = Whop(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = AutomationStepPreview(
            actionType: AutomationStepPreviewActionType.email,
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
            branch: Nullable<String>.value("branch"),
            html: Nullable<String>.value("html"),
            outcome: AutomationStepPreviewOutcome.sent,
            preheader: Nullable<String>.value("preheader"),
            reason: Nullable<String>.value("reason"),
            subject: Nullable<String>.value("subject"),
            text: Nullable<String>.value("text")
        )
        let response = try await client.automationSteps.preview(
            id: "id",
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }
}
import Foundation
import Testing
import WhopSDK

@Suite("CourseStudentsClient Wire Tests") struct CourseStudentsClientWireTests {
    @Test func list1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "data": [
                    {
                      "completed_lessons_count": 42,
                      "completion_rate": 6.9,
                      "first_interaction_at": "2023-12-01T05:00:00Z",
                      "id": "id",
                      "last_interaction_at": "2023-12-01T05:00:00Z",
                      "total_lessons_count": 42,
                      "user": {
                        "id": "user_xxxxxxxxxxxxx",
                        "name": "Marcus Webb",
                        "profile_picture": {
                          "url": "https://media.whop.com/abc123/optimized.jpg"
                        },
                        "username": "marcuswebb"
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
        let expectedResponse = ListCourseStudentsResponse(
            data: [
                CourseStudentListItem(
                    completedLessonsCount: 42,
                    completionRate: 6.9,
                    firstInteractionAt: try! Date("2023-12-01T05:00:00Z", strategy: .iso8601),
                    id: "id",
                    lastInteractionAt: try! Date("2023-12-01T05:00:00Z", strategy: .iso8601),
                    totalLessonsCount: 42,
                    user: CourseStudentListItemUser(
                        id: "user_xxxxxxxxxxxxx",
                        name: Nullable<String>.value("Marcus Webb"),
                        profilePicture: Nullable<CourseStudentListItemUserProfilePicture>.value(CourseStudentListItemUserProfilePicture(
                            url: Nullable<String>.value("https://media.whop.com/abc123/optimized.jpg")
                        )),
                        username: "marcuswebb"
                    )
                )
            ],
            pageInfo: PageInfo(
                endCursor: Nullable<String>.value("end_cursor"),
                hasNextPage: true,
                hasPreviousPage: true,
                startCursor: Nullable<String>.value("start_cursor")
            )
        )
        let response = try await client.courseStudents.list(
            first: 42,
            last: 42,
            courseId: "cors_xxxxxxxxxxxxx",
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
                      "completed_lessons_count": 1,
                      "completion_rate": 1.1,
                      "first_interaction_at": "2024-01-15T09:30:00Z",
                      "id": "id",
                      "last_interaction_at": "2024-01-15T09:30:00Z",
                      "total_lessons_count": 1,
                      "user": {
                        "id": "id",
                        "name": "name",
                        "profile_picture": {
                          "url": "url"
                        },
                        "username": "username"
                      }
                    },
                    {
                      "completed_lessons_count": 1,
                      "completion_rate": 1.1,
                      "first_interaction_at": "2024-01-15T09:30:00Z",
                      "id": "id",
                      "last_interaction_at": "2024-01-15T09:30:00Z",
                      "total_lessons_count": 1,
                      "user": {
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
        let expectedResponse = ListCourseStudentsResponse(
            data: [
                CourseStudentListItem(
                    completedLessonsCount: 1,
                    completionRate: 1.1,
                    firstInteractionAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                    id: "id",
                    lastInteractionAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                    totalLessonsCount: 1,
                    user: CourseStudentListItemUser(
                        id: "id",
                        name: Nullable<String>.value("name"),
                        profilePicture: Nullable<CourseStudentListItemUserProfilePicture>.value(CourseStudentListItemUserProfilePicture(
                            url: Nullable<String>.value("url")
                        )),
                        username: "username"
                    )
                ),
                CourseStudentListItem(
                    completedLessonsCount: 1,
                    completionRate: 1.1,
                    firstInteractionAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                    id: "id",
                    lastInteractionAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                    totalLessonsCount: 1,
                    user: CourseStudentListItemUser(
                        id: "id",
                        name: Nullable<String>.value("name"),
                        profilePicture: Nullable<CourseStudentListItemUserProfilePicture>.value(CourseStudentListItemUserProfilePicture(
                            url: Nullable<String>.value("url")
                        )),
                        username: "username"
                    )
                )
            ],
            pageInfo: PageInfo(
                endCursor: Nullable<String>.value("end_cursor"),
                hasNextPage: true,
                hasPreviousPage: true,
                startCursor: Nullable<String>.value("start_cursor")
            )
        )
        let response = try await client.courseStudents.list(
            courseId: "course_id",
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
                  "completed_lessons_count": 42,
                  "completion_rate": 6.9,
                  "course": {
                    "experience": {
                      "id": "exp_xxxxxxxxxxxxxx"
                    },
                    "id": "cors_xxxxxxxxxxxxx",
                    "title": "Introduction to Ceramic Coating"
                  },
                  "first_interaction_at": "2023-12-01T05:00:00Z",
                  "id": "id",
                  "last_interaction_at": "2023-12-01T05:00:00Z",
                  "total_lessons_count": 42,
                  "user": {
                    "id": "user_xxxxxxxxxxxxx",
                    "name": "Marcus Webb",
                    "profile_picture": {
                      "url": "https://media.whop.com/abc123/optimized.jpg"
                    },
                    "username": "marcuswebb"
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
        let expectedResponse = CourseStudent(
            completedLessonsCount: 42,
            completionRate: 6.9,
            course: CourseStudentCourse(
                experience: CourseStudentCourseExperience(
                    id: "exp_xxxxxxxxxxxxxx"
                ),
                id: "cors_xxxxxxxxxxxxx",
                title: Nullable<String>.value("Introduction to Ceramic Coating")
            ),
            firstInteractionAt: try! Date("2023-12-01T05:00:00Z", strategy: .iso8601),
            id: "id",
            lastInteractionAt: try! Date("2023-12-01T05:00:00Z", strategy: .iso8601),
            totalLessonsCount: 42,
            user: CourseStudentUser(
                id: "user_xxxxxxxxxxxxx",
                name: Nullable<String>.value("Marcus Webb"),
                profilePicture: Nullable<CourseStudentUserProfilePicture>.value(CourseStudentUserProfilePicture(
                    url: Nullable<String>.value("https://media.whop.com/abc123/optimized.jpg")
                )),
                username: "marcuswebb"
            )
        )
        let response = try await client.courseStudents.retrieve(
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
                  "completed_lessons_count": 1,
                  "completion_rate": 1.1,
                  "course": {
                    "experience": {
                      "id": "id"
                    },
                    "id": "id",
                    "title": "title"
                  },
                  "first_interaction_at": "2024-01-15T09:30:00Z",
                  "id": "id",
                  "last_interaction_at": "2024-01-15T09:30:00Z",
                  "total_lessons_count": 1,
                  "user": {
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
        let expectedResponse = CourseStudent(
            completedLessonsCount: 1,
            completionRate: 1.1,
            course: CourseStudentCourse(
                experience: CourseStudentCourseExperience(
                    id: "id"
                ),
                id: "id",
                title: Nullable<String>.value("title")
            ),
            firstInteractionAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            id: "id",
            lastInteractionAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            totalLessonsCount: 1,
            user: CourseStudentUser(
                id: "id",
                name: Nullable<String>.value("name"),
                profilePicture: Nullable<CourseStudentUserProfilePicture>.value(CourseStudentUserProfilePicture(
                    url: Nullable<String>.value("url")
                )),
                username: "username"
            )
        )
        let response = try await client.courseStudents.retrieve(
            id: "id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }
}
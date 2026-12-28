import Foundation

public final class LivestreamsClient: Sendable {
    private let httpClient: HTTPClient

    init(config: ClientConfig) {
        self.httpClient = HTTPClient(config: config)
    }

    /// Lists livestreams, the one that went live most recently first. Set `order` to `scheduled_at` and `direction` to `asc` to list scheduled livestreams soonest first. Without authentication, send `experience_id` for a public experience.
    ///
    /// ```swift
    /// import Foundation
    /// import WhopSDK
    ///
    /// private func main() async throws {
    ///     let client = Whop(
    ///         baseURL: "https://api.whop.com/api/v1",
    ///         token: "<token>"
    ///     )
    ///
    ///     _ = try await client.livestreams.list()
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter experienceId: Only livestreams in this livestreams experience, prefixed `exp_`. Without it, lists livestreams in every livestreams experience the caller can access.
    /// - Parameter pinned: When `true`, only pinned livestreams, newest `pinned_at` first. When `false`, only livestreams that are not pinned.
    /// - Parameter recordingStatuses: Only livestreams whose `recording_status` is one of these.
    /// - Parameter status: Only livestreams with this `status`.
    /// - Parameter order: The field to sort livestreams by. When `order` and `direction` are omitted, pinned livestreams keep their pinned order.
    /// - Parameter direction: Sort direction.
    /// - Parameter first: Number of results to return from the start of the range.
    /// - Parameter after: Return results after this cursor. Use `page_info.end_cursor` from the previous response to fetch the next page.
    /// - Parameter last: Number of results to return from the end of the range.
    /// - Parameter before: Return results before this cursor. Use `page_info.start_cursor` from the previous response to fetch the previous page.
    /// - Parameter includeTotalCount: Set to `true` to return the number of matching results in `page_info.total_count`. Send `first=0` as well to return the count without any results.
    /// - Parameter recorded: Deprecated: send `status` set to `ended` with `recording_statuses` instead. When `true`, lists ended livestreams that were recorded, including recordings still processing.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func list(experienceId: String? = nil, pinned: Bool? = nil, recordingStatuses: [ListLivestreamsRequestRecordingStatusesItem]? = nil, status: ListLivestreamsRequestStatus? = nil, order: ListLivestreamsRequestOrder? = nil, direction: ListLivestreamsRequestDirection? = nil, first: Int? = nil, after: String? = nil, last: Int? = nil, before: String? = nil, includeTotalCount: Bool? = nil, recorded: Bool? = nil, requestOptions: RequestOptions? = nil) async throws -> ListLivestreamsResponse {
        return try await httpClient.performRequest(
            method: .get,
            path: "/livestreams",
            queryParams: [
                "experience_id": experienceId.map { .string($0) }, 
                "pinned": pinned.map { .bool($0) }, 
                "recording_statuses": recordingStatuses.map { .unknown($0) }, 
                "status": status.map { .string($0.rawValue) }, 
                "order": order.map { .string($0.rawValue) }, 
                "direction": direction.map { .string($0.rawValue) }, 
                "first": first.map { .int($0) }, 
                "after": after.map { .string($0) }, 
                "last": last.map { .int($0) }, 
                "before": before.map { .string($0) }, 
                "include_total_count": includeTotalCount.map { .bool($0) }, 
                "recorded": recorded.map { .bool($0) }
            ],
            requestOptions: requestOptions,
            responseType: ListLivestreamsResponse.self
        )
    }

    /// Goes live now, or schedules a livestream when you send `scheduled_at`. Going live starts a livestream hosted by you. Join it to get a token for your camera and microphone. When a scheduled livestream in the experience is due, going live starts that livestream. Members see a scheduled livestream as upcoming and get a reminder 15 minutes before `scheduled_at`. An experience can have up to 10 scheduled livestreams.
    ///
    /// ```swift
    /// import Foundation
    /// import WhopSDK
    ///
    /// private func main() async throws {
    ///     let client = Whop(
    ///         baseURL: "https://api.whop.com/api/v1",
    ///         token: "<token>"
    ///     )
    ///
    ///     _ = try await client.livestreams.create(request: .init(
    ///         experienceId: "exp_xxxxxxxxxxxxxx",
    ///         title: "Ceramic coating walkthrough"
    ///     ))
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func create(request: Requests.CreateLivestreamsRequest, requestOptions: RequestOptions? = nil) async throws -> Livestream {
        return try await httpClient.performRequest(
            method: .post,
            path: "/livestreams",
            body: request,
            requestOptions: requestOptions,
            responseType: Livestream.self
        )
    }

    /// Retrieves a livestream by ID, with a `recap` of the top moments AI picked from chat. Callers with the `livestream:moderate` permission also get the chat activity in its `recap`. Without authentication, retrieves a livestream in a public experience, without its `recap`.
    ///
    /// ```swift
    /// import Foundation
    /// import WhopSDK
    ///
    /// private func main() async throws {
    ///     let client = Whop(
    ///         baseURL: "https://api.whop.com/api/v1",
    ///         token: "<token>"
    ///     )
    ///
    ///     _ = try await client.livestreams.retrieve(id: "id")
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter id: Livestream ID, prefixed `lfeed_`.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func retrieve(id: String, requestOptions: RequestOptions? = nil) async throws -> Livestream {
        return try await httpClient.performRequest(
            method: .get,
            path: "/livestreams/\(id)",
            requestOptions: requestOptions,
            responseType: Livestream.self
        )
    }

    /// Deletes a livestream. Deleting a livestream that has not started cancels the members' reminder. Deleting an ended livestream deletes its recording. End a live livestream before you delete it.
    ///
    /// ```swift
    /// import Foundation
    /// import WhopSDK
    ///
    /// private func main() async throws {
    ///     let client = Whop(
    ///         baseURL: "https://api.whop.com/api/v1",
    ///         token: "<token>"
    ///     )
    ///
    ///     _ = try await client.livestreams.delete(id: "id")
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter id: Livestream ID, prefixed `lfeed_`.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func delete(id: String, requestOptions: RequestOptions? = nil) async throws -> DeleteLivestreamsResponse {
        return try await httpClient.performRequest(
            method: .delete,
            path: "/livestreams/\(id)",
            requestOptions: requestOptions,
            responseType: DeleteLivestreamsResponse.self
        )
    }

    /// Updates a livestream's title and live reactions, or reschedules a livestream that has not started. Rescheduling moves the members' reminder to the new time. Co-hosts of a live livestream can turn live reactions on or off.
    ///
    /// ```swift
    /// import Foundation
    /// import WhopSDK
    ///
    /// private func main() async throws {
    ///     let client = Whop(
    ///         baseURL: "https://api.whop.com/api/v1",
    ///         token: "<token>"
    ///     )
    ///
    ///     _ = try await client.livestreams.update(
    ///         id: "id",
    ///         request: .init()
    ///     )
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter id: Livestream ID, prefixed `lfeed_`.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func update(id: String, request: Requests.UpdateLivestreamsRequest, requestOptions: RequestOptions? = nil) async throws -> Livestream {
        return try await httpClient.performRequest(
            method: .patch,
            path: "/livestreams/\(id)",
            body: request,
            requestOptions: requestOptions,
            responseType: Livestream.self
        )
    }

    /// Makes someone in a live livestream a co-host until it ends. Co-hosts can change chat settings, manage the stage, and moderate chat, but can't end the livestream.
    ///
    /// ```swift
    /// import Foundation
    /// import WhopSDK
    ///
    /// private func main() async throws {
    ///     let client = Whop(
    ///         baseURL: "https://api.whop.com/api/v1",
    ///         token: "<token>"
    ///     )
    ///
    ///     _ = try await client.livestreams.addCoHost(
    ///         id: "id",
    ///         request: .init(userId: "user_xxxxxxxxxxxxxx")
    ///     )
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter id: Livestream ID, prefixed `lfeed_`.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func addCoHost(id: String, request: Requests.AddCoHostLivestreamsRequest, requestOptions: RequestOptions? = nil) async throws -> Livestream {
        return try await httpClient.performRequest(
            method: .post,
            path: "/livestreams/\(id)/add_co_host",
            body: request,
            requestOptions: requestOptions,
            responseType: Livestream.self
        )
    }

    /// Ends a live livestream. Everyone in it is disconnected, and the recording starts processing. The host or a team admin can end it. Ending a livestream that already ended changes nothing.
    ///
    /// ```swift
    /// import Foundation
    /// import WhopSDK
    ///
    /// private func main() async throws {
    ///     let client = Whop(
    ///         baseURL: "https://api.whop.com/api/v1",
    ///         token: "<token>"
    ///     )
    ///
    ///     _ = try await client.livestreams.end(id: "id")
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter id: Livestream ID, prefixed `lfeed_`.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func end(id: String, requestOptions: RequestOptions? = nil) async throws -> Livestream {
        return try await httpClient.performRequest(
            method: .post,
            path: "/livestreams/\(id)/end",
            requestOptions: requestOptions,
            responseType: Livestream.self
        )
    }

    /// Sends members a notification that the livestream is live. Only the host can send it, once every 20 minutes.
    ///
    /// ```swift
    /// import Foundation
    /// import WhopSDK
    ///
    /// private func main() async throws {
    ///     let client = Whop(
    ///         baseURL: "https://api.whop.com/api/v1",
    ///         token: "<token>"
    ///     )
    ///
    ///     _ = try await client.livestreams.notify(id: "id")
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter id: Livestream ID, prefixed `lfeed_`.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func notify(id: String, requestOptions: RequestOptions? = nil) async throws -> Livestream {
        return try await httpClient.performRequest(
            method: .post,
            path: "/livestreams/\(id)/notify",
            requestOptions: requestOptions,
            responseType: Livestream.self
        )
    }

    /// Pins an ended livestream's recording so everyone in the experience sees it featured, up to 3 per experience. Without `position`, a new pin goes first and an existing pin keeps its place. With `position`, the pin moves there and every pinned livestream in that experience gets a new `pinned_at` in the new order.
    ///
    /// ```swift
    /// import Foundation
    /// import WhopSDK
    ///
    /// private func main() async throws {
    ///     let client = Whop(
    ///         baseURL: "https://api.whop.com/api/v1",
    ///         token: "<token>"
    ///     )
    ///
    ///     _ = try await client.livestreams.pin(
    ///         id: "id",
    ///         request: .init()
    ///     )
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter id: Livestream ID, prefixed `lfeed_`.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func pin(id: String, request: Requests.PinLivestreamsRequest, requestOptions: RequestOptions? = nil) async throws -> Livestream {
        return try await httpClient.performRequest(
            method: .post,
            path: "/livestreams/\(id)/pin",
            body: request,
            requestOptions: requestOptions,
            responseType: Livestream.self
        )
    }

    /// Removes a co-host from a live livestream.
    ///
    /// ```swift
    /// import Foundation
    /// import WhopSDK
    ///
    /// private func main() async throws {
    ///     let client = Whop(
    ///         baseURL: "https://api.whop.com/api/v1",
    ///         token: "<token>"
    ///     )
    ///
    ///     _ = try await client.livestreams.removeCoHost(
    ///         id: "id",
    ///         request: .init(userId: "user_xxxxxxxxxxxxxx")
    ///     )
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter id: Livestream ID, prefixed `lfeed_`.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func removeCoHost(id: String, request: Requests.RemoveCoHostLivestreamsRequest, requestOptions: RequestOptions? = nil) async throws -> Livestream {
        return try await httpClient.performRequest(
            method: .post,
            path: "/livestreams/\(id)/remove_co_host",
            body: request,
            requestOptions: requestOptions,
            responseType: Livestream.self
        )
    }

    /// Starts a scheduled livestream, from an hour before its `scheduled_at`. The caller becomes its host, and members waiting for it join the live stream.
    ///
    /// ```swift
    /// import Foundation
    /// import WhopSDK
    ///
    /// private func main() async throws {
    ///     let client = Whop(
    ///         baseURL: "https://api.whop.com/api/v1",
    ///         token: "<token>"
    ///     )
    ///
    ///     _ = try await client.livestreams.start(
    ///         id: "id",
    ///         request: .init()
    ///     )
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter id: Livestream ID, prefixed `lfeed_`.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func start(id: String, request: Requests.StartLivestreamsRequest, requestOptions: RequestOptions? = nil) async throws -> Livestream {
        return try await httpClient.performRequest(
            method: .post,
            path: "/livestreams/\(id)/start",
            body: request,
            requestOptions: requestOptions,
            responseType: Livestream.self
        )
    }

    /// Unpins a livestream's recording so it is no longer featured in the experience.
    ///
    /// ```swift
    /// import Foundation
    /// import WhopSDK
    ///
    /// private func main() async throws {
    ///     let client = Whop(
    ///         baseURL: "https://api.whop.com/api/v1",
    ///         token: "<token>"
    ///     )
    ///
    ///     _ = try await client.livestreams.unpin(id: "id")
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter id: Livestream ID, prefixed `lfeed_`.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func unpin(id: String, requestOptions: RequestOptions? = nil) async throws -> Livestream {
        return try await httpClient.performRequest(
            method: .post,
            path: "/livestreams/\(id)/unpin",
            requestOptions: requestOptions,
            responseType: Livestream.self
        )
    }

    /// Retrieves a livestream's viewership: peak, average, and unique viewers, total watch time, viewers for each minute, and how many members joined the account during it. Counts update while the livestream is live and settle about five minutes after it ends.
    ///
    /// ```swift
    /// import Foundation
    /// import WhopSDK
    ///
    /// private func main() async throws {
    ///     let client = Whop(
    ///         baseURL: "https://api.whop.com/api/v1",
    ///         token: "<token>"
    ///     )
    ///
    ///     _ = try await client.livestreams.retrieveViewership(id: "id")
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter id: Livestream ID, prefixed `lfeed_`.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func retrieveViewership(id: String, requestOptions: RequestOptions? = nil) async throws -> LivestreamViewership {
        return try await httpClient.performRequest(
            method: .get,
            path: "/livestreams/\(id)/viewership",
            requestOptions: requestOptions,
            responseType: LivestreamViewership.self
        )
    }
}
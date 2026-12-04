import Foundation

public final class RecommendedActionsClient: Sendable {
    private let httpClient: HTTPClient

    init(config: ClientConfig) {
        self.httpClient = HTTPClient(config: config)
    }

    /// Lists the actions Whop recommends for accounts with Economic Intelligence, newest first.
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
    ///     _ = try await client.recommendedActions.list()
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter accountId: Only this account's actions, prefixed `biz_`. Without it, a user gets the actions of every account they can read that has Economic Intelligence. An account credential gets its own account.
    /// - Parameter statuses: Only actions in any of these statuses. Repeat the parameter to pass several.
    /// - Parameter order: Field to sort by. With `lift`, the list holds only the actions whose experiment has a result.
    /// - Parameter direction: Sort direction.
    /// - Parameter first: Number of results to return from the start of the range.
    /// - Parameter after: Return results after this cursor. Use `page_info.end_cursor` from the previous response to fetch the next page.
    /// - Parameter last: Number of results to return from the end of the range.
    /// - Parameter before: Return results before this cursor. Use `page_info.start_cursor` from the previous response to fetch the previous page.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func list(accountId: String? = nil, statuses: [ListRecommendedActionsRequestStatusesItem]? = nil, order: ListRecommendedActionsRequestOrder? = nil, direction: ListRecommendedActionsRequestDirection? = nil, first: Int? = nil, after: String? = nil, last: Int? = nil, before: String? = nil, requestOptions: RequestOptions? = nil) async throws -> ListRecommendedActionsResponse {
        return try await httpClient.performRequest(
            method: .get,
            path: "/recommended_actions",
            queryParams: [
                "account_id": accountId.map { .string($0) }, 
                "statuses": statuses.map { .unknown($0) }, 
                "order": order.map { .string($0.rawValue) }, 
                "direction": direction.map { .string($0.rawValue) }, 
                "first": first.map { .int($0) }, 
                "after": after.map { .string($0) }, 
                "last": last.map { .int($0) }, 
                "before": before.map { .string($0) }
            ],
            requestOptions: requestOptions,
            responseType: ListRecommendedActionsResponse.self
        )
    }

    /// Dismisses all of the account's ready actions and generates new ones considering the prompt. Refused while the account has no ready action.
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
    ///     _ = try await client.recommendedActions.generate(request: .init(accountId: "biz_xxxxxxxxxxxxxx"))
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func generate(request: Requests.GenerateRecommendedActionsRequest, requestOptions: RequestOptions? = nil) async throws -> Void {
        return try await httpClient.performRequest(
            method: .post,
            path: "/recommended_actions/generate",
            body: request,
            requestOptions: requestOptions
        )
    }

    /// Retrieves one recommended action.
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
    ///     _ = try await client.recommendedActions.retrieve(id: "reca_xxxxxxxxxxxxx")
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter id: Recommended action ID, prefixed `reca_`.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func retrieve(id: String, requestOptions: RequestOptions? = nil) async throws -> RecommendedAction {
        return try await httpClient.performRequest(
            method: .get,
            path: "/recommended_actions/\(id)",
            requestOptions: requestOptions,
            responseType: RecommendedAction.self
        )
    }

    /// Edits the arguments of a `ready` action's steps before it runs. Send the action's `workflow` back with one entry for each step, in the same order. An entry with `arguments` replaces that step's arguments. An entry without them leaves the step as it is. Only `arguments` can change. Other step fields can be sent back only with the values the action has. Changing the `kind` of the `createExperiment` step rewrites the steps around it: `beforeafter` publishes the change before measuring it, and `experiment` tests it on a share of visitors.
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
    ///     _ = try await client.recommendedActions.update(
    ///         id: "reca_xxxxxxxxxxxxx",
    ///         request: .init(workflow: UpdateRecommendedActionsRequestWorkflow(
    ///             steps: [
    ///                 UpdateRecommendedActionsRequestWorkflowStepsItem(
    ///
    ///                 )
    ///             ]
    ///         ))
    ///     )
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter id: Recommended action ID, prefixed `reca_`.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func update(id: String, request: Requests.UpdateRecommendedActionsRequest, requestOptions: RequestOptions? = nil) async throws -> RecommendedAction {
        return try await httpClient.performRequest(
            method: .patch,
            path: "/recommended_actions/\(id)",
            body: request,
            requestOptions: requestOptions,
            responseType: RecommendedAction.self
        )
    }

    /// Dismisses a `ready` or `preparing` action, so it does not run.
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
    ///     _ = try await client.recommendedActions.dismiss(id: "reca_xxxxxxxxxxxxx")
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter id: Recommended action ID, prefixed `reca_`.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func dismiss(id: String, requestOptions: RequestOptions? = nil) async throws -> RecommendedAction {
        return try await httpClient.performRequest(
            method: .post,
            path: "/recommended_actions/\(id)/dismiss",
            requestOptions: requestOptions,
            responseType: RecommendedAction.self
        )
    }

    /// Runs a `ready` action. The caller must be a user. The caller must also have every scope that the operations in the action's `workflow` steps need. Each step is sent in order, as the caller. The response returns when the run starts. Retrieve the action to follow the `status` of each step.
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
    ///     _ = try await client.recommendedActions.execute(id: "reca_xxxxxxxxxxxxx")
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter id: Recommended action ID, prefixed `reca_`.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func execute(id: String, requestOptions: RequestOptions? = nil) async throws -> RecommendedAction {
        return try await httpClient.performRequest(
            method: .post,
            path: "/recommended_actions/\(id)/execute",
            requestOptions: requestOptions,
            responseType: RecommendedAction.self
        )
    }
}
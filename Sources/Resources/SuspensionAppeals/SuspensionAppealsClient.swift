import Foundation

public final class SuspensionAppealsClient: Sendable {
    private let httpClient: HTTPClient

    init(config: ClientConfig) {
        self.httpClient = HTTPClient(config: config)
    }

    /// Submits an appeal for one direct subaccount using a platform account API key with company:suspend_child. First retrieve the appeal context and copy its account IDs and suspension timestamps into the submission. Submitting accepts the declaration returned by the context. Provide written business answers or a private video uploaded through POST /files with the same platform account. Supporting files must also be private and uploaded by that platform. One appeal is accepted per suspension. Submission does not reinstate the account. Use Idempotency-Key to safely retry, and retrieve the context to check the decision.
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
    ///     _ = try await client.suspensionAppeals.create(request: .init(suspensionAppealSubmission: CreateSuspensionAppealsRequestSuspensionAppealSubmission(
    ///         accounts: [
    ///             CreateSuspensionAppealsRequestSuspensionAppealSubmissionAccountsItem(
    ///                 id: "biz_xxxxxxxxxxxxxx",
    ///                 suspendedAt: "2026-01-01T12:00:00.000Z"
    ///             )
    ///         ]
    ///     )))
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func create(request: Requests.CreateSuspensionAppealsRequest, requestOptions: RequestOptions? = nil) async throws -> SuspensionAppeal {
        return try await httpClient.performRequest(
            method: .post,
            path: "/suspension_appeals",
            body: request,
            requestOptions: requestOptions,
            responseType: SuspensionAppeal.self
        )
    }

    /// Returns appeal eligibility, the declaration accepted on submission, and optional fulfillment evidence requests for a direct subaccount. Requires a platform account API key with company:suspend_child and account_id. Only the requested subaccount is included. After submission, use this endpoint to read the appeal status and decision.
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
    ///     _ = try await client.suspensionAppeals.context()
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter accountId: Direct subaccount ID, prefixed biz_. Required for platform API keys. Whop sessions may omit it for a personal appeal.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func context(accountId: String? = nil, requestOptions: RequestOptions? = nil) async throws -> SuspensionAppealContext {
        return try await httpClient.performRequest(
            method: .get,
            path: "/suspension_appeals/context",
            queryParams: [
                "account_id": accountId.map { .string($0) }
            ],
            requestOptions: requestOptions,
            responseType: SuspensionAppealContext.self
        )
    }
}
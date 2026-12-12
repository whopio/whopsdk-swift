import Foundation

public final class ResourcesClient: Sendable {
    private let httpClient: HTTPClient

    init(config: ClientConfig) {
        self.httpClient = HTTPClient(config: config)
    }

    /// Lists what a connected account can link to a customer with `external_resources` on `PATCH /members/{id}`. For Slack, the `chat` resources are the channels the teammate who connected it is in. Only that teammate can list them.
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
    ///     _ = try await client.externalAccounts.resources.list(
    ///         id: "id",
    ///         accountId: "account_id"
    ///     )
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter id: The connected Slack account, prefixed `sacc_`.
    /// - Parameter accountId: The account the external account is connected to, prefixed `biz_`.
    /// - Parameter type: Only list resources of this type. Optional when the account's platform has one type.
    /// - Parameter first: Number of results to return from the start of the range.
    /// - Parameter after: Return results after this cursor. Use `page_info.end_cursor` from the previous response to fetch the next page.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func list(id: String, accountId: String, type: ListResourcesRequestType? = nil, first: Int? = nil, after: String? = nil, requestOptions: RequestOptions? = nil) async throws -> ListResourcesResponse {
        return try await httpClient.performRequest(
            method: .get,
            path: "/external_accounts/\(id)/resources",
            queryParams: [
                "account_id": .string(accountId), 
                "type": type.map { .string($0.rawValue) }, 
                "first": first.map { .int($0) }, 
                "after": after.map { .string($0) }
            ],
            requestOptions: requestOptions,
            responseType: ListResourcesResponse.self
        )
    }
}
import Foundation

public final class OidcTrustsClient: Sendable {
    private let httpClient: HTTPClient

    init(config: ClientConfig) {
        self.httpClient = HTTPClient(config: config)
    }

    /// Lists OIDC trusts, newest first. An API key that omits `account_id` lists its own account's trusts. An API key or a token from an OIDC trust needs `developer:manage_oidc_trust` named in its own permissions, because full access does not include it.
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
    ///     _ = try await client.oidcTrusts.list()
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter accountId: Only trusts owned by this account, prefixed `biz_`.
    /// - Parameter first: Number of results to return from the start of the range.
    /// - Parameter after: Return results after this cursor. Use `page_info.end_cursor` from the previous response to fetch the next page.
    /// - Parameter last: Number of results to return from the end of the range.
    /// - Parameter before: Return results before this cursor. Use `page_info.start_cursor` from the previous response to fetch the previous page.
    /// - Parameter order: The field to sort by.
    /// - Parameter direction: The sort direction.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func list(accountId: String? = nil, first: Int? = nil, after: String? = nil, last: Int? = nil, before: String? = nil, order: ListOidcTrustsRequestOrder? = nil, direction: ListOidcTrustsRequestDirection? = nil, requestOptions: RequestOptions? = nil) async throws -> ListOidcTrustsResponse {
        return try await httpClient.performRequest(
            method: .get,
            path: "/oidc_trusts",
            queryParams: [
                "account_id": accountId.map { .string($0) }, 
                "first": first.map { .int($0) }, 
                "after": after.map { .string($0) }, 
                "last": last.map { .int($0) }, 
                "before": before.map { .string($0) }, 
                "order": order.map { .string($0.rawValue) }, 
                "direction": direction.map { .string($0.rawValue) }
            ],
            requestOptions: requestOptions,
            responseType: ListOidcTrustsResponse.self
        )
    }

    /// Creates an OIDC trust on an account, linking the roles a matching workload may assume when it exchanges a provider token. You need permission to grant every role you link. An API key or a token from an OIDC trust needs `developer:manage_oidc_trust` named in its own permissions, because full access does not include it.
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
    ///     _ = try await client.oidcTrusts.create(request: .init(
    ///         accountId: "biz_xxxxxxxxxxxxxx",
    ///         assumableRoleIds: [
    ///             "aurl_xxxxxxxxxxxxxx"
    ///         ],
    ///         audience: "https://api.whop.com",
    ///         issuer: "https://token.actions.githubusercontent.com",
    ///         subjectPatterns: [
    ///             CreateOidcTrustsRequestSubjectPatternsItem(
    ///                 match: .exact,
    ///                 value: "repo:shinetime/deploy:ref:refs/tags/v?*"
    ///             )
    ///         ]
    ///     ))
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func create(request: Requests.CreateOidcTrustsRequest, requestOptions: RequestOptions? = nil) async throws -> OidcTrust {
        return try await httpClient.performRequest(
            method: .post,
            path: "/oidc_trusts",
            body: request,
            requestOptions: requestOptions,
            responseType: OidcTrust.self
        )
    }

    /// Lists the account's roles you can grant, plus any role its trusts already link, oldest first. The `grantable` field tells them apart. Link a role to a trust through `assumable_role_ids`, and name it as `role_id` when exchanging a token. Linking a role requires permission to grant it. An API key or a token from an OIDC trust needs `developer:manage_oidc_trust` named in its own permissions, because full access does not include it.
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
    ///     _ = try await client.oidcTrusts.listAssumableRoles(accountId: "account_id")
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter accountId: The account whose roles to list, prefixed `biz_`.
    /// - Parameter first: Number of results to return from the start of the range.
    /// - Parameter after: Return results after this cursor. Use `page_info.end_cursor` from the previous response to fetch the next page.
    /// - Parameter last: Number of results to return from the end of the range.
    /// - Parameter before: Return results before this cursor. Use `page_info.start_cursor` from the previous response to fetch the previous page.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func listAssumableRoles(accountId: String, first: Int? = nil, after: String? = nil, last: Int? = nil, before: String? = nil, requestOptions: RequestOptions? = nil) async throws -> ListAssumableRolesOidcTrustsResponse {
        return try await httpClient.performRequest(
            method: .get,
            path: "/oidc_trusts/assumable_roles",
            queryParams: [
                "account_id": .string(accountId), 
                "first": first.map { .int($0) }, 
                "after": after.map { .string($0) }, 
                "last": last.map { .int($0) }, 
                "before": before.map { .string($0) }
            ],
            requestOptions: requestOptions,
            responseType: ListAssumableRolesOidcTrustsResponse.self
        )
    }

    /// Retrieves an OIDC trust. An API key or a token from an OIDC trust needs `developer:manage_oidc_trust` named in its own permissions, because full access does not include it.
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
    ///     _ = try await client.oidcTrusts.retrieve(id: "id")
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter id: The trust ID, prefixed `oidct_`.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func retrieve(id: String, requestOptions: RequestOptions? = nil) async throws -> OidcTrust {
        return try await httpClient.performRequest(
            method: .get,
            path: "/oidc_trusts/\(id)",
            requestOptions: requestOptions,
            responseType: OidcTrust.self
        )
    }

    /// Deletes an OIDC trust. Access tokens it issued stop authenticating immediately. An API key or a token from an OIDC trust needs `developer:manage_oidc_trust` named in its own permissions, because full access does not include it.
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
    ///     _ = try await client.oidcTrusts.delete(id: "id")
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter id: The trust ID, prefixed `oidct_`.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func delete(id: String, requestOptions: RequestOptions? = nil) async throws -> DeleteOidcTrustsResponse {
        return try await httpClient.performRequest(
            method: .delete,
            path: "/oidc_trusts/\(id)",
            requestOptions: requestOptions,
            responseType: DeleteOidcTrustsResponse.self
        )
    }

    /// Updates the fields you send and leaves the rest unchanged. Changing `assumable_role_ids` replaces the linked roles, and you need permission to grant any role you add. Changing `issuer`, `audience`, `subject_patterns`, `claim_conditions`, or `ip_allowlist` requires permission to grant every linked role. Changing any of those fields, or removing a role, revokes every access token the trust issued. An API key or a token from an OIDC trust needs `developer:manage_oidc_trust` named in its own permissions, because full access does not include it.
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
    ///     _ = try await client.oidcTrusts.update(
    ///         id: "id",
    ///         request: .init()
    ///     )
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter id: The trust ID, prefixed `oidct_`.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func update(id: String, request: Requests.UpdateOidcTrustsRequest, requestOptions: RequestOptions? = nil) async throws -> OidcTrust {
        return try await httpClient.performRequest(
            method: .patch,
            path: "/oidc_trusts/\(id)",
            body: request,
            requestOptions: requestOptions,
            responseType: OidcTrust.self
        )
    }
}
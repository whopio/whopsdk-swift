import Foundation

public final class AuthorizedRolesClient: Sendable {
    private let httpClient: HTTPClient

    init(config: ClientConfig) {
        self.httpClient = HTTPClient(config: config)
    }

    /// Lists custom roles, oldest first.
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
    ///     _ = try await client.authorizedRoles.list()
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter accountId: Only roles on this account, prefixed `biz_`. Without it, lists the roles of every account whose team the caller can see. An account API key lists its own account's.
    /// - Parameter first: Number of results to return from the start of the range.
    /// - Parameter after: Return results after this cursor. Use `page_info.end_cursor` from the previous response to fetch the next page.
    /// - Parameter last: Number of results to return from the end of the range.
    /// - Parameter before: Return results before this cursor. Use `page_info.start_cursor` from the previous response to fetch the previous page.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func list(accountId: String? = nil, first: Int? = nil, after: String? = nil, last: Int? = nil, before: String? = nil, requestOptions: RequestOptions? = nil) async throws -> ListAuthorizedRolesResponse {
        return try await httpClient.performRequest(
            method: .get,
            path: "/authorized_roles",
            queryParams: [
                "account_id": accountId.map { .string($0) }, 
                "first": first.map { .int($0) }, 
                "after": after.map { .string($0) }, 
                "last": last.map { .int($0) }, 
                "before": before.map { .string($0) }
            ],
            requestOptions: requestOptions,
            responseType: ListAuthorizedRolesResponse.self
        )
    }

    /// Creates a custom role. The caller must hold every permission the role grants. An OAuth token needs the `authorized_role:manage` scope. An API key or a token from an OIDC trust needs `authorized_role:manage` named in its own permissions, because full access does not include it.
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
    ///     _ = try await client.authorizedRoles.create(request: .init(
    ///         accountId: "biz_xxxxxxxxxxxxxx",
    ///         name: "Support-Lead",
    ///         permissions: CreateAuthorizedRolesRequestPermissions(
    ///
    ///         )
    ///     ))
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func create(request: Requests.CreateAuthorizedRolesRequest, requestOptions: RequestOptions? = nil) async throws -> AuthorizedRole {
        return try await httpClient.performRequest(
            method: .post,
            path: "/authorized_roles",
            body: request,
            requestOptions: requestOptions,
            responseType: AuthorizedRole.self
        )
    }

    /// Retrieves a custom role.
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
    ///     _ = try await client.authorizedRoles.retrieve(id: "id")
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter id: The custom role ID, prefixed `aurl_`.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func retrieve(id: String, requestOptions: RequestOptions? = nil) async throws -> AuthorizedRole {
        return try await httpClient.performRequest(
            method: .get,
            path: "/authorized_roles/\(id)",
            requestOptions: requestOptions,
            responseType: AuthorizedRole.self
        )
    }

    /// Deletes a custom role and cancels the pending invites that would grant it. A role a team member still has, or an OIDC trust uses, can't be deleted. An OAuth token needs the `authorized_role:manage` scope. An API key or a token from an OIDC trust needs `authorized_role:manage` named in its own permissions, because full access does not include it.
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
    ///     _ = try await client.authorizedRoles.delete(id: "id")
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter id: The custom role ID, prefixed `aurl_`.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func delete(id: String, requestOptions: RequestOptions? = nil) async throws -> DeleteAuthorizedRolesResponse {
        return try await httpClient.performRequest(
            method: .delete,
            path: "/authorized_roles/\(id)",
            requestOptions: requestOptions,
            responseType: DeleteAuthorizedRolesResponse.self
        )
    }

    /// Renames a custom role or replaces its permissions. The caller must hold every permission the role grants, before and after the change. Changing a role an OIDC trust uses also needs `developer:manage_oidc_trust`, and an OAuth token can't change its permissions. An OAuth token needs the `authorized_role:manage` scope. An API key or a token from an OIDC trust needs `authorized_role:manage` named in its own permissions, because full access does not include it.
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
    ///     _ = try await client.authorizedRoles.update(
    ///         id: "id",
    ///         request: .init()
    ///     )
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter id: The custom role ID, prefixed `aurl_`.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func update(id: String, request: Requests.UpdateAuthorizedRolesRequest, requestOptions: RequestOptions? = nil) async throws -> AuthorizedRole {
        return try await httpClient.performRequest(
            method: .patch,
            path: "/authorized_roles/\(id)",
            body: request,
            requestOptions: requestOptions,
            responseType: AuthorizedRole.self
        )
    }
}
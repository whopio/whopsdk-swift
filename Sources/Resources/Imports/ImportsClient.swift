import Foundation

public final class ImportsClient: Sendable {
    private let httpClient: HTTPClient

    init(config: ClientConfig) {
        self.httpClient = HTTPClient(config: config)
    }

    /// Returns the account's imports, newest first.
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
    ///     _ = try await client.imports.list(accountId: "account_id")
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter accountId: Account ID, prefixed `biz_`.
    /// - Parameter first: Number of results to return from the start of the range.
    /// - Parameter after: Return results after this cursor. Use `page_info.end_cursor` from the previous response to fetch the next page.
    /// - Parameter last: Number of results to return from the end of the range.
    /// - Parameter before: Return results before this cursor. Use `page_info.start_cursor` from the previous response to fetch the previous page.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func list(accountId: String, first: Int? = nil, after: String? = nil, last: Int? = nil, before: String? = nil, order: ListImportsRequestOrder? = nil, direction: ListImportsRequestDirection? = nil, requestOptions: RequestOptions? = nil) async throws -> ListImportsResponse {
        return try await httpClient.performRequest(
            method: .get,
            path: "/imports",
            queryParams: [
                "account_id": .string(accountId), 
                "first": first.map { .int($0) }, 
                "after": after.map { .string($0) }, 
                "last": last.map { .int($0) }, 
                "before": before.map { .string($0) }, 
                "order": order.map { .string($0.rawValue) }, 
                "direction": direction.map { .string($0.rawValue) }
            ],
            requestOptions: requestOptions,
            responseType: ListImportsResponse.self
        )
    }

    /// Creates an import and reads the source for a preview. Poll the import until `status` is `ready`, then confirm it. Imports never email or charge customers: quotes and invoices arrive as unsent drafts.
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
    ///     _ = try await client.imports.create(request: .init(
    ///         accountId: "biz_xxxxxxxxxxxxxx",
    ///         source: .jobber
    ///     ))
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func create(request: Requests.CreateImportsRequest, requestOptions: RequestOptions? = nil) async throws -> Import {
        return try await httpClient.performRequest(
            method: .post,
            path: "/imports",
            body: request,
            requestOptions: requestOptions,
            responseType: Import.self
        )
    }

    /// Returns an import: its preview counts, its progress per data type and the first 100 records that failed. Poll it while `status` is `previewing` or `running`.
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
    ///     _ = try await client.imports.retrieve(id: "id")
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter id: Import ID, prefixed `imp_`.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func retrieve(id: String, requestOptions: RequestOptions? = nil) async throws -> Import {
        return try await httpClient.performRequest(
            method: .get,
            path: "/imports/\(id)",
            requestOptions: requestOptions,
            responseType: Import.self
        )
    }

    /// Starts writing a `ready` import. Only one import per source runs at a time for an account.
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
    ///     _ = try await client.imports.confirm(
    ///         id: "id",
    ///         request: .init()
    ///     )
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter id: Import ID, prefixed `imp_`.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func confirm(id: String, request: Requests.ConfirmImportsRequest, requestOptions: RequestOptions? = nil) async throws -> Import {
        return try await httpClient.performRequest(
            method: .post,
            path: "/imports/\(id)/confirm",
            body: request,
            requestOptions: requestOptions,
            responseType: Import.self
        )
    }
}
import Foundation

public final class ArticlesClient: Sendable {
    private let httpClient: HTTPClient

    init(config: ClientConfig) {
        self.httpClient = HTTPClient(config: config)
    }

    /// Lists articles, newest first. Without `experience_id`, an API key lists the articles of its account. A user lists the articles of the accounts they manage and of the experiences they are a member of.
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
    ///     _ = try await client.articles.list()
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter experienceId: Only articles in this experience, prefixed `exp_`.
    /// - Parameter category: Only articles in the category with this name, matched exactly.
    /// - Parameter query: Only articles whose title contains this text.
    /// - Parameter externalId: Only the article with this `external_id`, matched exactly and case-sensitively.
    /// - Parameter order: Field to sort articles by.
    /// - Parameter direction: Sort direction.
    /// - Parameter first: Number of results to return from the start of the range.
    /// - Parameter after: Return results after this cursor. Use `page_info.end_cursor` from the previous response to fetch the next page.
    /// - Parameter last: Number of results to return from the end of the range.
    /// - Parameter before: Return results before this cursor. Use `page_info.start_cursor` from the previous response to fetch the previous page.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func list(experienceId: String? = nil, category: String? = nil, query: String? = nil, externalId: String? = nil, order: ListArticlesRequestOrder? = nil, direction: ListArticlesRequestDirection? = nil, first: Int? = nil, after: String? = nil, last: Int? = nil, before: String? = nil, requestOptions: RequestOptions? = nil) async throws -> ListArticlesResponse {
        return try await httpClient.performRequest(
            method: .get,
            path: "/articles",
            queryParams: [
                "experience_id": experienceId.map { .string($0) }, 
                "category": category.map { .string($0) }, 
                "query": query.map { .string($0) }, 
                "external_id": externalId.map { .string($0) }, 
                "order": order.map { .string($0.rawValue) }, 
                "direction": direction.map { .string($0.rawValue) }, 
                "first": first.map { .int($0) }, 
                "after": after.map { .string($0) }, 
                "last": last.map { .int($0) }, 
                "before": before.map { .string($0) }
            ],
            requestOptions: requestOptions,
            responseType: ListArticlesResponse.self
        )
    }

    /// Creates an article in an experience.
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
    ///     _ = try await client.articles.create(request: .init(
    ///         experienceId: "exp_xxxxxxxxxxxxxx",
    ///         title: "Wheel cleaning"
    ///     ))
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func create(request: Requests.CreateArticlesRequest, requestOptions: RequestOptions? = nil) async throws -> Article {
        return try await httpClient.performRequest(
            method: .post,
            path: "/articles",
            body: request,
            requestOptions: requestOptions,
            responseType: Article.self
        )
    }

    /// Retrieves an article. Members of the experience can retrieve its articles.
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
    ///     _ = try await client.articles.retrieve(id: "id")
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter id: ID of the article, prefixed `art_`.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func retrieve(id: String, requestOptions: RequestOptions? = nil) async throws -> Article {
        return try await httpClient.performRequest(
            method: .get,
            path: "/articles/\(id)",
            requestOptions: requestOptions,
            responseType: Article.self
        )
    }

    /// Deletes an article.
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
    ///     _ = try await client.articles.delete(id: "id")
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter id: ID of the article, prefixed `art_`.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func delete(id: String, requestOptions: RequestOptions? = nil) async throws -> DeleteArticlesResponse {
        return try await httpClient.performRequest(
            method: .delete,
            path: "/articles/\(id)",
            requestOptions: requestOptions,
            responseType: DeleteArticlesResponse.self
        )
    }

    /// Updates an article. You cannot change its experience.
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
    ///     _ = try await client.articles.update(
    ///         id: "id",
    ///         request: .init()
    ///     )
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter id: ID of the article, prefixed `art_`.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func update(id: String, request: Requests.UpdateArticlesRequest, requestOptions: RequestOptions? = nil) async throws -> Article {
        return try await httpClient.performRequest(
            method: .patch,
            path: "/articles/\(id)",
            body: request,
            requestOptions: requestOptions,
            responseType: Article.self
        )
    }
}
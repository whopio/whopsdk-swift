import Foundation

public final class MailingAddressesClient: Sendable {
    private let httpClient: HTTPClient

    init(config: ClientConfig) {
        self.httpClient = HTTPClient(config: config)
    }

    /// Lists the mailing addresses an account has for a member. These are the addresses added for the member and the addresses on the member's paid payments to the account. Only the latest 500 payments are checked. Added and shipping addresses come first, then billing addresses. Each group lists the most recently used first. Addresses that failed validation or have no street are left out.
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
    ///     _ = try await client.mailingAddresses.list()
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter memberId: The member whose addresses to list, prefixed `mber_`. Required with an API key, an access token or an OAuth token.
    /// - Parameter first: Number of results to return from the start of the range.
    /// - Parameter after: Return results after this cursor. Use `page_info.end_cursor` from the previous response to fetch the next page.
    /// - Parameter last: Number of results to return from the end of the range.
    /// - Parameter before: Return results before this cursor. Use `page_info.start_cursor` from the previous response to fetch the previous page.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func list(memberId: String? = nil, first: Int? = nil, after: String? = nil, last: Int? = nil, before: String? = nil, requestOptions: RequestOptions? = nil) async throws -> ListMailingAddressesResponse {
        return try await httpClient.performRequest(
            method: .get,
            path: "/mailing_addresses",
            queryParams: [
                "member_id": memberId.map { .string($0) }, 
                "first": first.map { .int($0) }, 
                "after": after.map { .string($0) }, 
                "last": last.map { .int($0) }, 
                "before": before.map { .string($0) }
            ],
            requestOptions: requestOptions,
            responseType: ListMailingAddressesResponse.self
        )
    }
}
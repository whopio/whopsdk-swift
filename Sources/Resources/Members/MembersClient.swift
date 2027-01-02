import Foundation

public final class MembersClient: Sendable {
    public let logs: LogsClient
    public let notes: NotesClient
    private let httpClient: HTTPClient

    init(config: ClientConfig) {
        self.logs = LogsClient(config: config)
        self.notes = NotesClient(config: config)
        self.httpClient = HTTPClient(config: config)
    }

    /// Lists the members of an account, including those who have never made a purchase. Members must match every supplied filter. Within each location filter, any listed value matches. Users with missing profile values do not match filters on those values. Location and time zone filters exclude users who hide their location. Profile and spending filters search only the account's newest 90,000 member records, including drafts, before filtering and sorting. With metadata, the smaller metadata limit applies. These searches return a 400 error if they take over 5 seconds.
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
    ///     _ = try await client.members.list(
    ///         userIds: [
    ///             "user_xxxxxxxxxxxxxx"
    ///         ],
    ///         countries: [
    ///             "CR"
    ///         ],
    ///         states: [
    ///             "TX"
    ///         ],
    ///         cities: [
    ///             "San José"
    ///         ],
    ///         timeZone: "America/Costa_Rica",
    ///         locale: "es",
    ///         usdTotalSpent: 0,
    ///         usdTotalSpentMin: 10.5,
    ///         usdTotalSpentMax: 100,
    ///         productIds: [
    ///             "prod_xxxxxxxxxxxxx"
    ///         ],
    ///         variantIds: [
    ///             "plan_xxxxxxxxxxxxx"
    ///         ],
    ///         promoCodeIds: [
    ///             "promo_xxxxxxxxxxxx"
    ///         ],
    ///         affiliateId: "aff_xxxxxxxxxxxxxx",
    ///         buyerAccountIds: [
    ///             "biz_xxxxxxxxxxxxxx"
    ///         ]
    ///     )
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter accountId: The account to list members for (`biz_` tag). Defaults to the account the credential acts as.
    /// - Parameter accessLevel: Filter by what the member can reach on the account.
    /// - Parameter status: Filter by whether the member is still part of the account.
    /// - Parameter userIds: Only return members whose users match these `user_` identifiers.
    /// - Parameter countries: Match any of these ISO 3166-1 alpha-2 country codes. For example, `countries=CR&countries=MX` matches Costa Rica or Mexico.
    /// - Parameter states: Match any of these state or region codes. Use `countries` to narrow the match.
    /// - Parameter cities: Match any of these full city names. Repeat `cities` for multiple names. Commas are part of the name. Use `countries` and `states` to distinguish cities with the same name.
    /// - Parameter timeZone: Match the user's stored IANA time zone, such as `America/Costa_Rica`.
    /// - Parameter locale: Match the user's saved Whop language code, such as `es` for Spanish.
    /// - Parameter usdTotalSpent: Exact USD total spent on this account, with up to two decimal places. Use `0` for zero spend. Omit both spending bounds.
    /// - Parameter usdTotalSpentMin: Minimum USD total spent on this account, inclusive, with up to two decimal places. Omit `usd_total_spent`.
    /// - Parameter usdTotalSpentMax: Maximum USD total spent on this account, inclusive, with up to two decimal places. Omit `usd_total_spent`.
    /// - Parameter mostRecentActions: Only return members whose `most_recent_action` is one of these values.
    /// - Parameter invoiceStatuses: Only return members with at least one invoice in one of these statuses. A quote is a `draft` invoice. An overdue invoice is `open`. Legacy invoices do not count. A search that takes over 5 seconds returns a 400. Requires `payment:basic:read`.
    /// - Parameter membershipStatus: `active` returns members holding at least one membership that currently grants access; `inactive` returns members holding at least one membership that does not. Combined with `product_ids`, `variant_ids`, or `promo_code_ids`, one membership must match all of them.
    /// - Parameter productIds: Only return members holding a membership to one of these products, prefixed `prod_`. Unknown IDs match nothing.
    /// - Parameter variantIds: Only return members holding a membership on one of these variants, prefixed `plan_`. Unknown IDs match nothing.
    /// - Parameter promoCodeIds: Only return members holding a membership bought with one of these promo codes, prefixed `promo_`. Unknown IDs match nothing.
    /// - Parameter affiliateId: Only return members this affiliate referred, prefixed `aff_`. Requires `affiliate:basic:read` and sorts by `created_at` only. Unknown IDs match nothing.
    /// - Parameter buyerAccountIds: Only return members bought by these accounts, prefixed `biz_`. Unknown IDs match nothing.
    /// - Parameter metadata: JSON-encoded object of key and value pairs. Only returns members whose own metadata holds every pair with exactly that value, for example `{"utm_source":"twitter"}`. Takes up to 5 keys. Only the account's newest 50,000 members are searched, and a search that takes over 5 seconds returns a 400. Stored numbers and true or false values match their text. Nested query keys such as `metadata[utm_source]=twitter` also work.
    /// - Parameter supportStatus: Only return customers whose support chat with the account is in this state. `needs_reply` means the customer wrote last and the chat is unresolved. `responded` means the team wrote last and the chat is unresolved. `resolved` means the chat was resolved. Combines with the other filters. Requires `support_chat:read`.
    /// - Parameter banned: `true` returns only members banned from the whole account. `false` returns only members without such a ban. A ban from one product does not count.
    /// - Parameter query: Search members by name or username. An exact email address also matches when the credential holds the member:email:read scope. A phone number that matches returns only those members when the credential holds the member:phone:read scope. Numbers collected at checkout or imported into member metadata are searched on the account's newest 50,000 members. A phone search that takes over 5 seconds returns a 400, and more than 120 phone searches a minute return a 429.
    /// - Parameter createdAfter: Only members who joined after this ISO 8601 timestamp.
    /// - Parameter createdBefore: Only members who joined before this ISO 8601 timestamp.
    /// - Parameter order: Sort field. `most_recent_action_at` and `last_activity_at` place members without one first when ascending and last when descending. `needs_reply` lists customers awaiting a support reply first, ordered by their latest qualifying message. Other members follow in last-activity order. Direction applies within each group. Requires `support_chat:read`.
    /// - Parameter direction: Sort direction.
    /// - Parameter first: Number of results to return from the start of the range.
    /// - Parameter after: Return results after this cursor. Use `page_info.end_cursor` from the previous response to fetch the next page.
    /// - Parameter last: Number of results to return from the end of the range.
    /// - Parameter before: Return results before this cursor. Use `page_info.start_cursor` from the previous response to fetch the previous page.
    /// - Parameter includeTotalCount: Set to `true` to return the number of matching results in `page_info.total_count`. Send `first=0` as well to return the count without any results.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func list(accountId: String? = nil, accessLevel: ListMembersRequestAccessLevel? = nil, status: ListMembersRequestStatus? = nil, userIds: [String]? = nil, countries: [String]? = nil, states: [String]? = nil, cities: [String]? = nil, timeZone: String? = nil, locale: String? = nil, usdTotalSpent: Double? = nil, usdTotalSpentMin: Double? = nil, usdTotalSpentMax: Double? = nil, mostRecentActions: [ListMembersRequestMostRecentActionsItem]? = nil, invoiceStatuses: [ListMembersRequestInvoiceStatusesItem]? = nil, membershipStatus: ListMembersRequestMembershipStatus? = nil, productIds: [String]? = nil, variantIds: [String]? = nil, promoCodeIds: [String]? = nil, affiliateId: String? = nil, buyerAccountIds: [String]? = nil, metadata: String? = nil, supportStatus: ListMembersRequestSupportStatus? = nil, banned: Bool? = nil, query: String? = nil, createdAfter: String? = nil, createdBefore: String? = nil, order: ListMembersRequestOrder? = nil, direction: ListMembersRequestDirection? = nil, first: Int? = nil, after: String? = nil, last: Int? = nil, before: String? = nil, includeTotalCount: Bool? = nil, requestOptions: RequestOptions? = nil) async throws -> ListMembersResponse {
        return try await httpClient.performRequest(
            method: .get,
            path: "/members",
            queryParams: [
                "account_id": accountId.map { .string($0) }, 
                "access_level": accessLevel.map { .string($0.rawValue) }, 
                "status": status.map { .string($0.rawValue) }, 
                "user_ids": userIds.map { .stringArray($0) }, 
                "countries": countries.map { .stringArray($0) }, 
                "states": states.map { .stringArray($0) }, 
                "cities": cities.map { .stringArray($0) }, 
                "time_zone": timeZone.map { .string($0) }, 
                "locale": locale.map { .string($0) }, 
                "usd_total_spent": usdTotalSpent.map { .double($0) }, 
                "usd_total_spent_min": usdTotalSpentMin.map { .double($0) }, 
                "usd_total_spent_max": usdTotalSpentMax.map { .double($0) }, 
                "most_recent_actions": mostRecentActions.map { .unknown($0) }, 
                "invoice_statuses": invoiceStatuses.map { .unknown($0) }, 
                "membership_status": membershipStatus.map { .string($0.rawValue) }, 
                "product_ids": productIds.map { .stringArray($0) }, 
                "variant_ids": variantIds.map { .stringArray($0) }, 
                "promo_code_ids": promoCodeIds.map { .stringArray($0) }, 
                "affiliate_id": affiliateId.map { .string($0) }, 
                "buyer_account_ids": buyerAccountIds.map { .stringArray($0) }, 
                "metadata": metadata.map { .string($0) }, 
                "support_status": supportStatus.map { .string($0.rawValue) }, 
                "banned": banned.map { .bool($0) }, 
                "query": query.map { .string($0) }, 
                "created_after": createdAfter.map { .string($0) }, 
                "created_before": createdBefore.map { .string($0) }, 
                "order": order.map { .string($0.rawValue) }, 
                "direction": direction.map { .string($0.rawValue) }, 
                "first": first.map { .int($0) }, 
                "after": after.map { .string($0) }, 
                "last": last.map { .int($0) }, 
                "before": before.map { .string($0) }, 
                "include_total_count": includeTotalCount.map { .bool($0) }
            ],
            requestOptions: requestOptions,
            responseType: ListMembersResponse.self
        )
    }

    /// Adds a person to an account as a member. If the person is already a member of the account, that member is returned unchanged.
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
    ///     _ = try await client.members.create(request: .init(email: "dana@shinetime.example"))
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func create(request: Requests.CreateMembersRequest, requestOptions: RequestOptions? = nil) async throws -> Member {
        return try await httpClient.performRequest(
            method: .post,
            path: "/members",
            body: request,
            requestOptions: requestOptions,
            responseType: Member.self
        )
    }

    /// Retrieves a member by ID. Accessible to the account and to the member's own user.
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
    ///     _ = try await client.members.retrieve(id: "id")
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter id: Member ID (`mber_` tag).
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func retrieve(id: String, requestOptions: RequestOptions? = nil) async throws -> Member {
        return try await httpClient.performRequest(
            method: .get,
            path: "/members/\(id)",
            requestOptions: requestOptions,
            responseType: Member.self
        )
    }

    /// Updates a member.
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
    ///     _ = try await client.members.update(
    ///         id: "id",
    ///         request: .init()
    ///     )
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter id: Member ID (`mber_` tag).
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func update(id: String, request: Requests.UpdateMembersRequest, requestOptions: RequestOptions? = nil) async throws -> Member {
        return try await httpClient.performRequest(
            method: .patch,
            path: "/members/\(id)",
            body: request,
            requestOptions: requestOptions,
            responseType: Member.self
        )
    }

    /// Bans a member from the account or from one product. A ban from the account stops the member from buying again and ends their memberships. Their memberships end in the background, so the response can still show `status: joined`. Retrieve the member to see `status` change to `left` once every membership has ended. A ban from one product stops them from buying that product. Team members cannot be banned. Banning a member who is already banned from the account, or from the product named, changes nothing.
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
    ///     _ = try await client.members.ban(
    ///         id: "id",
    ///         request: .init(
    ///             customReason: "Posted the same link in every channel.",
    ///             reason: .spamming
    ///         )
    ///     )
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter id: Member ID, prefixed `mber_`.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func ban(id: String, request: Requests.BanMembersRequest, requestOptions: RequestOptions? = nil) async throws -> Member {
        return try await httpClient.performRequest(
            method: .post,
            path: "/members/\(id)/ban",
            body: request,
            requestOptions: requestOptions,
            responseType: Member.self
        )
    }

    /// Removes a member's bans on the account. The member can buy again. Memberships that the ban ended stay ended.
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
    ///     _ = try await client.members.unban(
    ///         id: "id",
    ///         request: .init()
    ///     )
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter id: Member ID, prefixed `mber_`.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func unban(id: String, request: Requests.UnbanMembersRequest, requestOptions: RequestOptions? = nil) async throws -> Member {
        return try await httpClient.performRequest(
            method: .post,
            path: "/members/\(id)/unban",
            body: request,
            requestOptions: requestOptions,
            responseType: Member.self
        )
    }

    /// Unsubscribes a member from the account's marketing communications with the token from their unsubscribe link. Inboxes post here directly for one-click unsubscribe (RFC 8058).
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
    ///     _ = try await client.members.unsubscribe(
    ///         id: "id",
    ///         token: "token"
    ///     )
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter id: The member to unsubscribe, prefixed `mber_`.
    /// - Parameter token: The token from the member's unsubscribe link.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func unsubscribe(id: String, token: String, requestOptions: RequestOptions? = nil) async throws -> Void {
        return try await httpClient.performRequest(
            method: .post,
            path: "/members/\(id)/unsubscribe",
            queryParams: [
                "token": .string(token)
            ],
            requestOptions: requestOptions
        )
    }
}
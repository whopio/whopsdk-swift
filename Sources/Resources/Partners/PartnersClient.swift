import Foundation

public final class PartnersClient: Sendable {
    public let businesses: BusinessesClient
    private let httpClient: HTTPClient

    init(config: ClientConfig) {
        self.businesses = BusinessesClient(config: config)
        self.httpClient = HTTPClient(config: config)
    }

    /// Enrolls the calling user in the Whop partner program, making their partner businesses eligible for earnings, and returns their referral link. Enrolling again keeps the original enrollment time and returns the same link.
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
    ///     _ = try await client.partners.create()
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func create(requestOptions: RequestOptions? = nil) async throws -> CreatePartnersResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/partners",
            requestOptions: requestOptions,
            responseType: CreatePartnersResponse.self
        )
    }

    /// Lists, per income stream, the fee a business the caller refers would be charged, how low the caller may price it, and the commission the caller earns on that stream. Answers for a referral that does not exist yet, so a referral flow can price the deal before the business is created. Requires `partner:fees:update`, since the floors a partner may price down to are only for a credential that can set them.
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
    ///     _ = try await client.partners.feeOptions()
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func feeOptions(requestOptions: RequestOptions? = nil) async throws -> FeeOptionsPartnersResponse {
        return try await httpClient.performRequest(
            method: .get,
            path: "/partners/fee_options",
            requestOptions: requestOptions,
            responseType: FeeOptionsPartnersResponse.self
        )
    }

    /// Ranks referrers by partner business earnings over the chosen `period`, all-time by default. Authentication is optional: authenticated callers also get their own standing, anonymous callers get the rankings alone.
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
    ///     _ = try await client.partners.leaderboard()
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter period: Time window for the rankings. `day`, `month`, and `year` count earnings since the start of the current calendar day, month, or year; `last_30_days` counts earnings over the trailing 30 days; `all_time` ranks lifetime earnings.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func leaderboard(period: LeaderboardPartnersRequestPeriod? = nil, requestOptions: RequestOptions? = nil) async throws -> LeaderboardPartnersResponse {
        return try await httpClient.performRequest(
            method: .get,
            path: "/partners/leaderboard",
            queryParams: [
                "period": period.map { .string($0.rawValue) }
            ],
            requestOptions: requestOptions,
            responseType: LeaderboardPartnersResponse.self
        )
    }

    /// Retrieves the authenticated user's partner profile: enrollment and verification status, certification completion, active direct business referral count, and default payout rates. Other users' profiles are not accessible. To create and manage referral links, use `/partner_referral_requests`.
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
    ///     _ = try await client.partners.retrieve(id: "me")
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter id: The authenticated partner's user ID, prefixed user_, or me. Other users' profiles are not accessible.
    /// - Parameter accountId: Return `payout_rates` for this business, prefixed `biz_`, instead of the caller's own: the business's rate rows, else the platform defaults. Requires company:basic:read on that business, which every team member holds. The rest of the profile stays the caller's.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func retrieve(id: String, accountId: String? = nil, requestOptions: RequestOptions? = nil) async throws -> Partner {
        return try await httpClient.performRequest(
            method: .get,
            path: "/partners/\(id)",
            queryParams: [
                "account_id": accountId.map { .string($0) }
            ],
            requestOptions: requestOptions,
            responseType: Partner.self
        )
    }
}
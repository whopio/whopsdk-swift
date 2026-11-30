import Foundation

public final class ReportsClient: Sendable {
    private let httpClient: HTTPClient

    init(config: ClientConfig) {
        self.httpClient = HTTPClient(config: config)
    }

    /// Lists every report: the aggregates that are not bucketed over time, with the breakdowns and columns each one accepts. Use it to discover what a report can return before you retrieve it. For a bucketed series, use `GET /stats/time_series`.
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
    ///     _ = try await client.stats.reports.list()
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func list(requestOptions: RequestOptions? = nil) async throws -> ListReportsResponse {
        return try await httpClient.performRequest(
            method: .get,
            path: "/stats/reports",
            requestOptions: requestOptions,
            responseType: ListReportsResponse.self
        )
    }

    /// The revenue lines charged to the businesses that the team of a partner business referred. Each row shows the commission paid to the partner business on that line. Lines that share an income source show the whole commission of that source. A team member who is not an owner sees only the referrals of their own team. While a day of the window is still being read, `commission` and `paid` are `null` on every row. A line may be missing. The days fill within minutes, so read the report again.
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
    ///     _ = try await client.stats.reports.partnerRevenueLines(referringAccountId: "referring_account_id")
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter referringAccountId: Partner business to report on, prefixed `biz_`.
    /// - Parameter breakdownBy: `revenue_line` for one row per revenue line. Omit it for one row per window with the total commission.
    /// - Parameter columns: Comma-separated columns to return on each row. Defaults to `commission,paid`. `income_source` is available on `revenue_line` rows.
    /// - Parameter windows: Comma-separated windows of at most 366 days, at most four, in the syntax every report accepts. Each window covers whole days, through the end of its last day. A `prev:` window covers as many days and ends where the window it precedes starts. Defaults to `30d`.
    /// - Parameter timeZone: IANA zone that the days of each window fall in. Defaults to `Etc/UTC`.
    /// - Parameter revenueLine: Comma-separated revenue lines to keep.
    /// - Parameter incomeSource: Comma-separated income sources to keep.
    /// - Parameter order: The requested metric that ranks rows, by its value in the first window. Defaults to the first requested metric.
    /// - Parameter direction: Ranking direction. Defaults to `desc`.
    /// - Parameter convertTo: Currency code to return money in. Defaults to `usd`.
    /// - Parameter first: Number of results to return from the start of the range.
    /// - Parameter after: Return results after this cursor. Use `page_info.end_cursor` from the previous response to fetch the next page.
    /// - Parameter mode: Whose figures the report reads, one of the modes the report has. `global` reads all of Whop with nothing left out.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func partnerRevenueLines(referringAccountId: String, breakdownBy: PartnerRevenueLinesReportsRequestBreakdownBy? = nil, columns: String? = nil, windows: String? = nil, timeZone: String? = nil, revenueLine: String? = nil, incomeSource: String? = nil, order: PartnerRevenueLinesReportsRequestOrder? = nil, direction: PartnerRevenueLinesReportsRequestDirection? = nil, convertTo: String? = nil, first: Int? = nil, after: String? = nil, mode: PartnerRevenueLinesReportsRequestMode? = nil, requestOptions: RequestOptions? = nil) async throws -> PartnerRevenueLinesReportsResponse {
        return try await httpClient.performRequest(
            method: .get,
            path: "/stats/reports/partner_revenue_lines",
            queryParams: [
                "referring_account_id": .string(referringAccountId), 
                "breakdown_by": breakdownBy.map { .string($0.rawValue) }, 
                "columns": columns.map { .string($0) }, 
                "windows": windows.map { .string($0) }, 
                "time_zone": timeZone.map { .string($0) }, 
                "revenue_line": revenueLine.map { .string($0) }, 
                "income_source": incomeSource.map { .string($0) }, 
                "order": order.map { .string($0.rawValue) }, 
                "direction": direction.map { .string($0.rawValue) }, 
                "convert_to": convertTo.map { .string($0) }, 
                "first": first.map { .int($0) }, 
                "after": after.map { .string($0) }, 
                "mode": mode.map { .string($0.rawValue) }
            ],
            requestOptions: requestOptions,
            responseType: PartnerRevenueLinesReportsResponse.self
        )
    }

    /// Retrieves payments across all of Whop for up to four windows at once. Pass `breakdown_by` to split them by business type, industry type, product category, account country, or customer country. The report covers the whole platform, so it takes no `account_id`. Public mode requires no authentication.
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
    ///     _ = try await client.stats.reports.platformTrends()
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter breakdownBy: What each row is. Omit it for one row per window, holding the window's total.
    /// - Parameter columns: Comma-separated properties and metrics to return on each row. `business_type` can ride along on `industry_type` rows. Defaults to `gross_revenue,businesses`.
    /// - Parameter windows: Comma-separated windows, at most four: `1d`, `7d`, `30d`, `90d`, `365d`, `mtd`, `qtd`, `ytd`, `all_time`, an explicit `2026-09-01..2026-10-01`, any of these prefixed `prev:` for the equal-length period before, or suffixed `@2026-09-01` to end earlier. Defaults to `30d`.
    /// - Parameter timeZone: IANA zone that day, month, quarter and year boundaries fall in. Defaults to `Etc/UTC`.
    /// - Parameter order: The requested metric that ranks rows, by its value in the first window. Defaults to the first requested metric.
    /// - Parameter direction: Ranking direction. Defaults to `desc`.
    /// - Parameter convertTo: Currency every money metric is converted into. Defaults to `usd`.
    /// - Parameter businessType: Only counts payments to businesses of these comma-separated business types, such as `education`.
    /// - Parameter industryType: Only counts payments to businesses in these comma-separated industry types, such as `options_trading`.
    /// - Parameter productCategory: Only counts payments for products in these comma-separated product categories, such as `algo_trading_program`.
    /// - Parameter accountCountry: Only counts payments to accounts located in these comma-separated countries, as ISO 3166-1 alpha-2 codes such as `US`.
    /// - Parameter customerCountry: Only counts payments from customers in these comma-separated countries, as ISO 3166-1 alpha-2 codes such as `US`.
    /// - Parameter blueprint: Only counts payments to businesses with an app created from one of these comma-separated blueprint app IDs, such as `app_xxxxxxxxxxxxxx`.
    /// - Parameter first: Number of results to return from the start of the range.
    /// - Parameter after: Return results after this cursor. Use `page_info.end_cursor` from the previous response to fetch the next page.
    /// - Parameter mode: Whose figures the report reads, one of the modes the report has. `global` reads all of Whop with nothing left out.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func platformTrends(breakdownBy: PlatformTrendsReportsRequestBreakdownBy? = nil, columns: String? = nil, windows: String? = nil, timeZone: String? = nil, order: PlatformTrendsReportsRequestOrder? = nil, direction: PlatformTrendsReportsRequestDirection? = nil, convertTo: String? = nil, businessType: String? = nil, industryType: String? = nil, productCategory: String? = nil, accountCountry: String? = nil, customerCountry: String? = nil, blueprint: String? = nil, first: Int? = nil, after: String? = nil, mode: PlatformTrendsReportsRequestMode? = nil, requestOptions: RequestOptions? = nil) async throws -> PlatformTrendsReportsResponse {
        return try await httpClient.performRequest(
            method: .get,
            path: "/stats/reports/platform_trends",
            queryParams: [
                "breakdown_by": breakdownBy.map { .string($0.rawValue) }, 
                "columns": columns.map { .string($0) }, 
                "windows": windows.map { .string($0) }, 
                "time_zone": timeZone.map { .string($0) }, 
                "order": order.map { .string($0.rawValue) }, 
                "direction": direction.map { .string($0.rawValue) }, 
                "convert_to": convertTo.map { .string($0) }, 
                "business_type": businessType.map { .string($0) }, 
                "industry_type": industryType.map { .string($0) }, 
                "product_category": productCategory.map { .string($0) }, 
                "account_country": accountCountry.map { .string($0) }, 
                "customer_country": customerCountry.map { .string($0) }, 
                "blueprint": blueprint.map { .string($0) }, 
                "first": first.map { .int($0) }, 
                "after": after.map { .string($0) }, 
                "mode": mode.map { .string($0.rawValue) }
            ],
            requestOptions: requestOptions,
            responseType: PlatformTrendsReportsResponse.self
        )
    }
}
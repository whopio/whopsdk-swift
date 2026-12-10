import Foundation

public final class TimeSeriesClient: Sendable {
    private let httpClient: HTTPClient

    init(config: ClientConfig) {
        self.httpClient = HTTPClient(config: config)
    }

    /// Retrieves a metric as a series of points over a time range for an account or user. For an aggregate that is not bucketed over time, use a report from `GET /stats/reports`. The `market_prices` metric and `mode=public` reads are public and require no authentication. Each metric takes its own scope: most need `stats:read`, the earnings, markup revenue and `platform_markup_amount` metrics need `company:balance:read`, `markup_earning_estimate` needs `company:update_child_fees`, `ad_delivery`, `ad_campaign_score`, `people` and `events` also accept `ad_campaign:read`, and `cashback` and `cashback_qualified_spend` also accept `payout:account:read`.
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
    ///     _ = try await client.stats.timeSeries.retrieve(
    ///         metric: "metric",
    ///         from: "from",
    ///         to: "to",
    ///         adCampaignIds: [
    ///             "adcamp_xxxxxxxxxxxxxx"
    ///         ],
    ///         adGroupIds: [
    ///             "adgrp_xxxxxxxxxxxxxx"
    ///         ],
    ///         adIds: [
    ///             "ad_xxxxxxxxxxxxxx"
    ///         ],
    ///         accountIds: [
    ///             "biz_xxxxxxxxxxxxxx"
    ///         ],
    ///         runnerIds: [
    ///             "user_xxxxxxxxxxxxxx"
    ///         ]
    ///     )
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter metric: The metric to retrieve, for example `net_revenue`. The Stats overview lists every metric key. The metric sets the unit and the properties you can filter or break down by.
    /// - Parameter accountId: Account this query concerns, prefixed `biz_`, or `platform` for all of Whop.
    /// - Parameter userId: The user this query concerns, for example user_AbC123. Available on metrics that support user subjects, such as account_balance.
    /// - Parameter from: Start of the range — a date (YYYY-MM-DD), expanded to the start of that day, or an ISO 8601 timestamp (for example 2026-07-16T16:37:00Z), used exactly.
    /// - Parameter to: End of the range — a date (YYYY-MM-DD), expanded to the end of that day, or an ISO 8601 timestamp (for example 2026-07-17T16:37:00Z), used exactly. Funnel entry ranges cannot exceed 90 days.
    /// - Parameter interval: How wide each point is. Defaults to day. Snapshot metrics are day-only. Funnels support at most 2,000 first-entry cohort buckets.
    /// - Parameter breakdownBy: Split the metric out by one of its properties — each point gets a breakdown array. For example breakdown_by=currency returns an entry for usd, an entry for eur, and so on. Funnels use a property of the first matched event, with at most 300 groups. experiment_id and variant require an exposure as step 1. For funnel source breakdowns, steps[1][source]=whop:* groups by campaign, whop:<campaign>:* by ad group, and whop:<campaign>:<group>:* by ad. See the metric catalog for supported breakdowns.
    /// - Parameter convertTo: Display currency for money metrics — every amount is converted into this ISO currency using the exchange rate on each period's date. Defaults to usd. For the ads metrics (ad_spend, ad_delivery), pass the account's ads reporting currency to match the ad entity endpoints. On transaction metrics, it is ignored when you filter or break down by currency (those report the original transaction currency, unconverted).
    /// - Parameter currency: Select the source currency or asset on metrics that list currency. For transaction metrics, for example currency=eur, values are reported without conversion. For market_prices, use btc or xaut and convert_to=usd. Pair with breakdown_by=currency to split a metric by currency.
    /// - Parameter timeZone: IANA time zone to bucket the series in, for example America/New_York. Defaults to UTC. Not accepted by snapshot metrics, which are UTC only.
    /// - Parameter paymentMethod: Filter to a single payment method, for example card or crypto. Available on metrics that list payment_method.
    /// - Parameter cardNetwork: Filter to a single card brand, for example visa. A refinement of payment_method=card. Available on metrics that list card_network.
    /// - Parameter disputeReason: Filter disputes to a normalized reason, for example product_not_received. Pair with breakdown_by=dispute_reason to split dispute counts by reason.
    /// - Parameter source: Filter to a single GMV source, for example payments — or, on the traffic metrics, a visit source (whop_ads, direct, or a utm_source value). Pair with breakdown_by=source to split by source. Available on metrics that list source.
    /// - Parameter hostname: Filter traffic metrics to one website hostname, for example shop.example.com. On the events and people metrics, comma-separated hostnames match any listed hostname. Pair with breakdown_by=hostname to split by website.
    /// - Parameter page: Filter traffic metrics to one page — a hostname plus normalized path, for example shop.example.com/pricing. Pair with breakdown_by=page to split by page.
    /// - Parameter deviceType: Filter traffic metrics to one device type: desktop, mobile, tablet, or unknown. Pair with breakdown_by=device_type to split by device.
    /// - Parameter countryCode: Filter traffic metrics to one visitor country (uppercase ISO 3166-1 alpha-2, for example US). Pair with breakdown_by=country_code to split by country.
    /// - Parameter eventName: Filter the events metric to one tracked event name, for example pixel.page or pixel.custom. Pair with breakdown_by=event_name to split by event.
    /// - Parameter eventType: Filter the events metric to a canonical group of events: page_view (pixel page views plus whop.com store views), checkout_start (hosted and embedded checkout views), or other. Pair with breakdown_by=event_type to split by group.
    /// - Parameter customName: Filter the events metric to one merchant-defined custom event name. Only valid alongside event_name=pixel.custom. Pair with breakdown_by=custom_name to split custom events by name.
    /// - Parameter segment: Filter to a single wallet-balance segment, for example available. Pair with breakdown_by=segment to split the balance. Available on metrics that list segment.
    /// - Parameter category: Filter to a single balance-activity category, for example payments. Pair with breakdown_by=category to split the activity. Available on metrics that list category.
    /// - Parameter merchant: Filter to a single cashback merchant bucket, for example whop-ads. Pair with breakdown_by=merchant to split cashback by merchant. Available on metrics that list merchant.
    /// - Parameter feeType: Filter to a single fee type. Pair with breakdown_by=fee_type to split fees by type. Available on metrics that list fee_type.
    /// - Parameter product: Filter to a single product (access pass id), for example prod_AbC123. Pair with breakdown_by=product. Available on metrics that list product.
    /// - Parameter status: Filter to a single membership status. Pair with breakdown_by=status. Available on metrics that list status.
    /// - Parameter accessLevel: Filter to a single access level. Pair with breakdown_by=access_level. Available on metrics that list access_level.
    /// - Parameter mostRecentAction: Filter to a single most-recent member action. Pair with breakdown_by=most_recent_action. Available on metrics that list most_recent_action.
    /// - Parameter referredUserId: Filter a referral metric to the businesses attributed to one person you referred, for example user_AbC123. Available on metrics that list referred_user_id.
    /// - Parameter adCampaignIds: Ad campaign ids (adcamp_...) to scope the report to; stats are summed across them. Available on metrics that list ad_campaign_ids.
    /// - Parameter adGroupIds: Ad group ids (adgrp_...) to scope the report to; stats are summed across them. Available on metrics that list ad_group_ids.
    /// - Parameter adIds: Ad ids (ad_...) to scope the report to; stats are summed across them. Available on metrics that list ad_ids.
    /// - Parameter snapshotWindow: Window used by a snapshot metric. Ordinary snapshots accept 30d as their trailing activity window. Cohorted dispute metrics accept 7d or 28d as the sales-transaction pool; their attribution window is fixed in the metric name. Card network program metrics accept 7d, 14d, 28d, or 56d. Each metric lists its accepted values in the catalog.
    /// - Parameter event: Filter the events metric to one or more full event names, for example payment.completed or pixel.lead. Comma-separated names match any listed event. Use group_by=event for separate groups. Available on metrics that list event.
    /// - Parameter businessType: Filter to one business type, for example `education`. Pair with `breakdown_by=business_type` to split by business type. Available on metrics that list `business_type`.
    /// - Parameter industryType: Filter to one industry type, for example `options_trading`. Pair with `breakdown_by=industry_type` to split by industry type. Available on metrics that list `industry_type`.
    /// - Parameter productCategory: Filter to one product category, for example `algo_trading_program`. Pair with `breakdown_by=product_category` to split by product category. Available on metrics that list `product_category`.
    /// - Parameter accountCountry: Filter to accounts located in one country, as an ISO 3166-1 alpha-2 code such as `US`. Pair with `breakdown_by=account_country` to split by account country. Available on metrics that list `account_country`.
    /// - Parameter issuer: Filter to one card-issuing bank, named as the processor reports it, for example JPMORGAN CHASE BANK N A, or unknown for payments with no reported bank. Available on metrics that list issuer.
    /// - Parameter webhookId: The webhook to count deliveries for, for example hook_AbC123. Required by webhook_deliveries, and must belong to account_id or one of its apps.
    /// - Parameter conversionWindow: Funnel only. Time allowed from the first event to the final event: integer minutes, hours, or days, up to 30d.
    /// - Parameter matureOnly: Funnel only. Include only entrants whose full conversion window has elapsed. Required for confidence intervals and comparisons.
    /// - Parameter steps: Funnel only. Required when metric=funnel. 2 to 10 ordered events per person, as consecutive one-based bracket parameters such as `steps[1][event]=pixel.page&steps[1][page]=/pricing*&steps[2][event]=payment.completed`. Values are scalar strings, never JSON. A person's first step 1 match inside `from`/`to` anchors their cohort, breakdown, and conversion window; later matches do not restart it. Other events may occur between steps, and conversions may land after `to`. For an experiment funnel, make `experiment.exposure` step 1 and pass `breakdown_by=variant`.
    /// - Parameter compareTo: Funnel only. The breakdown value to use as baseline for whole-window final conversion. Requires breakdown_by and mature_only=true. Defaults confidence_level to 0.95. Also returns all_entrant_totals, which include entrants whose conversion window has not elapsed yet. Comparisons are left out until the baseline has mature entrants.
    /// - Parameter confidenceLevel: Funnel only. Confidence level for whole-window final conversion intervals, for example 0.95. Requires mature_only=true. Exposure steps must each filter one user- or visitor-randomized experiment.
    /// - Parameter contactable: People metric only: contactable equals this value. Applies to the current person profile for every time bucket. LTV and AOV are in USD. Not accepted by the Events metric.
    /// - Parameter hasPurchased: People metric only: has_purchased equals this value. Applies to the current person profile for every time bucket. LTV and AOV are in USD. Not accepted by the Events metric.
    /// - Parameter firstSeenAfter: People metric only: first_seen_at greater than or equal this value. Applies to the current person profile for every time bucket. LTV and AOV are in USD. Not accepted by the Events metric.
    /// - Parameter firstSeenBefore: People metric only: first_seen_at less than this value. Applies to the current person profile for every time bucket. LTV and AOV are in USD. Not accepted by the Events metric.
    /// - Parameter lastSeenAfter: People metric only: last_seen_at greater than or equal this value. Applies to the current person profile for every time bucket. LTV and AOV are in USD. Not accepted by the Events metric.
    /// - Parameter lastSeenBefore: People metric only: last_seen_at less than this value. Applies to the current person profile for every time bucket. LTV and AOV are in USD. Not accepted by the Events metric.
    /// - Parameter firstSeenWithinDays: People metric only: first_seen_at within this many days of now. Applies to the current person profile for every time bucket. LTV and AOV are in USD. Not accepted by the Events metric.
    /// - Parameter lastSeenWithinDays: People metric only: last_seen_at within this many days of now. Applies to the current person profile for every time bucket. LTV and AOV are in USD. Not accepted by the Events metric.
    /// - Parameter known: People metric only: known equals this value. Applies to the current person profile for every time bucket. LTV and AOV are in USD. Not accepted by the Events metric.
    /// - Parameter hasEmail: People metric only: has_email equals this value. Applies to the current person profile for every time bucket. LTV and AOV are in USD. Not accepted by the Events metric.
    /// - Parameter hasPhone: People metric only: has_phone equals this value. Applies to the current person profile for every time bucket. LTV and AOV are in USD. Not accepted by the Events metric.
    /// - Parameter ltvGt: People metric only: ltv greater than this value. Applies to the current person profile for every time bucket. LTV and AOV are in USD. Not accepted by the Events metric.
    /// - Parameter ltvGte: People metric only: ltv greater than or equal this value. Applies to the current person profile for every time bucket. LTV and AOV are in USD. Not accepted by the Events metric.
    /// - Parameter ltvLt: People metric only: ltv less than this value. Applies to the current person profile for every time bucket. LTV and AOV are in USD. Not accepted by the Events metric.
    /// - Parameter ltvLte: People metric only: ltv less than or equal this value. Applies to the current person profile for every time bucket. LTV and AOV are in USD. Not accepted by the Events metric.
    /// - Parameter aovGt: People metric only: aov greater than this value. Applies to the current person profile for every time bucket. LTV and AOV are in USD. Not accepted by the Events metric.
    /// - Parameter aovGte: People metric only: aov greater than or equal this value. Applies to the current person profile for every time bucket. LTV and AOV are in USD. Not accepted by the Events metric.
    /// - Parameter aovLt: People metric only: aov less than this value. Applies to the current person profile for every time bucket. LTV and AOV are in USD. Not accepted by the Events metric.
    /// - Parameter aovLte: People metric only: aov less than or equal this value. Applies to the current person profile for every time bucket. LTV and AOV are in USD. Not accepted by the Events metric.
    /// - Parameter purchaseCountGt: People metric only: purchase_count greater than this value. Applies to the current person profile for every time bucket. LTV and AOV are in USD. Not accepted by the Events metric.
    /// - Parameter purchaseCountGte: People metric only: purchase_count greater than or equal this value. Applies to the current person profile for every time bucket. LTV and AOV are in USD. Not accepted by the Events metric.
    /// - Parameter purchaseCountLt: People metric only: purchase_count less than this value. Applies to the current person profile for every time bucket. LTV and AOV are in USD. Not accepted by the Events metric.
    /// - Parameter purchaseCountLte: People metric only: purchase_count less than or equal this value. Applies to the current person profile for every time bucket. LTV and AOV are in USD. Not accepted by the Events metric.
    /// - Parameter eventCountGt: People metric only: event_count greater than this value. Applies to the current person profile for every time bucket. LTV and AOV are in USD. Not accepted by the Events metric.
    /// - Parameter eventCountGte: People metric only: event_count greater than or equal this value. Applies to the current person profile for every time bucket. LTV and AOV are in USD. Not accepted by the Events metric.
    /// - Parameter eventCountLt: People metric only: event_count less than this value. Applies to the current person profile for every time bucket. LTV and AOV are in USD. Not accepted by the Events metric.
    /// - Parameter eventCountLte: People metric only: event_count less than or equal this value. Applies to the current person profile for every time bucket. LTV and AOV are in USD. Not accepted by the Events metric.
    /// - Parameter referringAccountId: Read a referral metric for a business instead of the caller: the referrals its team members made, past members included, for example biz_AbC123. Requires company:basic:read on that business and cannot be combined with user_id. Available on metrics that list referring_account_id.
    /// - Parameter teamLeadId: Read a partner metric for a team lead and everyone under them in today's org chart, for example user_AbC123. Comma-separate up to 20 leads to read their teams together: a team inside another listed team counts once, and in an organization each team's earnings count at its own lead's share. Needs referring_account_id or a global query. As breakdown_by=team_lead_id, figures sit under the highest lead above the partner who earned them, so each group matches that lead's team_lead_id filter and the groups add up to the total. With team_lead_id set, or for a caller who reads only their own team, the groups are the leads under that person, who keeps the rest. Anyone with no lead is in a null group. Available on metrics that list team_lead_id.
    /// - Parameter activity: On partner_reps, all counts the period's roster, earning counts those who earned in the period, and not_earning counts the roster minus them. On the other partner metrics, earning keeps the figures of the people partner_reps counts as earning over the whole range and not_earning keeps the figures of everyone else; those need referring_account_id or a global query. Defaults to all. Available on metrics that list activity.
    /// - Parameter earningPartnerId: User ID of one partner, prefixed `user_`. The metric keeps only the figures credited to that partner. On payout metrics, it also keeps the payouts of deals they were added to. Use it with `referring_account_id` on metrics that list both. Available on metrics that list `earning_partner_id`.
    /// - Parameter firstSaleAfter: Start of a range for the first paid sale of a referred business, as an ISO 8601 timestamp, for example `2026-01-01T00:00:00Z`. The metric keeps only the figures of referred businesses whose first paid sale is after this time. A paid sale counts only when its amount is above zero. Available on metrics that list `first_sale_after`.
    /// - Parameter firstSaleBefore: End of a range for the first paid sale of a referred business, as an ISO 8601 timestamp, for example `2026-02-01T00:00:00Z`. The metric keeps only the figures of referred businesses whose first paid sale is before this time. Available on metrics that list `first_sale_before`.
    /// - Parameter incomeSource: Comma-separated list of income sources to keep, for example `sales,ad_spend`. The metric counts only payouts from the listed sources. Available on metrics that list `income_source`.
    /// - Parameter breakdownLimit: With a single breakdown_by, keep this many groups with the highest whole-range values. Every other group folds into one entry named other. A rate or an average ranks its groups by the deals it divides by. The other entry is measured from the underlying rows, so a distinct count or a rate stays exact rather than being added up from groups.
    /// - Parameter mode: Whose figures the metric reads, one of the modes the metric lists. `global` reads all of Whop and takes no account_id. `public` reads the figures of Whop that are shown in public, and takes no account_id. Without it, the metric reads the account or user named.
    /// - Parameter accountIds: Business ids (biz_...) to scope the series to. The series sums their figures. On a metric that lists account as a breakdown, it replaces account_id and takes at most 50 ids. On such a metric, breakdown_by=account returns an entry for each id. Available on metrics that list account_ids. With a mode other than `owner`, `global` and `public`, it is used with account_id. It keeps only these accounts inside the mode. An account that is not inside the mode adds nothing. It cannot be combined with `global` or `public`.
    /// - Parameter runnerIds: Runner user ids (user_...) to scope the series to; the series sums the figures of the campaigns they hold. Available on metrics that list runner_ids.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func retrieve(metric: String, accountId: String? = nil, userId: String? = nil, from: String, to: String, interval: RetrieveTimeSeriesRequestInterval? = nil, breakdownBy: String? = nil, convertTo: String? = nil, currency: String? = nil, timeZone: String? = nil, paymentMethod: String? = nil, cardNetwork: String? = nil, disputeReason: String? = nil, source: String? = nil, hostname: String? = nil, page: String? = nil, deviceType: String? = nil, countryCode: String? = nil, eventName: String? = nil, eventType: RetrieveTimeSeriesRequestEventType? = nil, customName: String? = nil, segment: String? = nil, category: String? = nil, merchant: String? = nil, feeType: String? = nil, product: String? = nil, status: String? = nil, accessLevel: String? = nil, mostRecentAction: String? = nil, referredUserId: String? = nil, adCampaignIds: [String]? = nil, adGroupIds: [String]? = nil, adIds: [String]? = nil, snapshotWindow: RetrieveTimeSeriesRequestSnapshotWindow? = nil, event: String? = nil, businessType: String? = nil, industryType: String? = nil, productCategory: String? = nil, accountCountry: String? = nil, issuer: String? = nil, webhookId: String? = nil, conversionWindow: String? = nil, matureOnly: Bool? = nil, steps: RetrieveTimeSeriesRequestSteps? = nil, compareTo: String? = nil, confidenceLevel: Double? = nil, contactable: Bool? = nil, hasPurchased: Bool? = nil, firstSeenAfter: Date? = nil, firstSeenBefore: Date? = nil, lastSeenAfter: Date? = nil, lastSeenBefore: Date? = nil, firstSeenWithinDays: Int? = nil, lastSeenWithinDays: Int? = nil, known: Bool? = nil, hasEmail: Bool? = nil, hasPhone: Bool? = nil, ltvGt: Double? = nil, ltvGte: Double? = nil, ltvLt: Double? = nil, ltvLte: Double? = nil, aovGt: Double? = nil, aovGte: Double? = nil, aovLt: Double? = nil, aovLte: Double? = nil, purchaseCountGt: Double? = nil, purchaseCountGte: Double? = nil, purchaseCountLt: Double? = nil, purchaseCountLte: Double? = nil, eventCountGt: Double? = nil, eventCountGte: Double? = nil, eventCountLt: Double? = nil, eventCountLte: Double? = nil, referringAccountId: String? = nil, teamLeadId: String? = nil, activity: RetrieveTimeSeriesRequestActivity? = nil, earningPartnerId: String? = nil, firstSaleAfter: String? = nil, firstSaleBefore: String? = nil, incomeSource: String? = nil, breakdownLimit: Int? = nil, mode: RetrieveTimeSeriesRequestMode? = nil, accountIds: [String]? = nil, runnerIds: [String]? = nil, requestOptions: RequestOptions? = nil) async throws -> RetrieveTimeSeriesResponse {
        return try await httpClient.performRequest(
            method: .get,
            path: "/stats/time_series/\(metric)",
            queryParams: [
                "account_id": accountId.map { .string($0) }, 
                "user_id": userId.map { .string($0) }, 
                "from": .string(from), 
                "to": .string(to), 
                "interval": interval.map { .string($0.rawValue) }, 
                "breakdown_by": breakdownBy.map { .string($0) }, 
                "convert_to": convertTo.map { .string($0) }, 
                "currency": currency.map { .string($0) }, 
                "time_zone": timeZone.map { .string($0) }, 
                "payment_method": paymentMethod.map { .string($0) }, 
                "card_network": cardNetwork.map { .string($0) }, 
                "dispute_reason": disputeReason.map { .string($0) }, 
                "source": source.map { .string($0) }, 
                "hostname": hostname.map { .string($0) }, 
                "page": page.map { .string($0) }, 
                "device_type": deviceType.map { .string($0) }, 
                "country_code": countryCode.map { .string($0) }, 
                "event_name": eventName.map { .string($0) }, 
                "event_type": eventType.map { .string($0.rawValue) }, 
                "custom_name": customName.map { .string($0) }, 
                "segment": segment.map { .string($0) }, 
                "category": category.map { .string($0) }, 
                "merchant": merchant.map { .string($0) }, 
                "fee_type": feeType.map { .string($0) }, 
                "product": product.map { .string($0) }, 
                "status": status.map { .string($0) }, 
                "access_level": accessLevel.map { .string($0) }, 
                "most_recent_action": mostRecentAction.map { .string($0) }, 
                "referred_user_id": referredUserId.map { .string($0) }, 
                "ad_campaign_ids": adCampaignIds.map { .stringArray($0) }, 
                "ad_group_ids": adGroupIds.map { .stringArray($0) }, 
                "ad_ids": adIds.map { .stringArray($0) }, 
                "snapshot_window": snapshotWindow.map { .string($0.rawValue) }, 
                "event": event.map { .string($0) }, 
                "business_type": businessType.map { .string($0) }, 
                "industry_type": industryType.map { .string($0) }, 
                "product_category": productCategory.map { .string($0) }, 
                "account_country": accountCountry.map { .string($0) }, 
                "issuer": issuer.map { .string($0) }, 
                "webhook_id": webhookId.map { .string($0) }, 
                "conversion_window": conversionWindow.map { .string($0) }, 
                "mature_only": matureOnly.map { .bool($0) }, 
                "steps": steps.map { .unknown($0) }, 
                "compare_to": compareTo.map { .string($0) }, 
                "confidence_level": confidenceLevel.map { .double($0) }, 
                "contactable": contactable.map { .bool($0) }, 
                "has_purchased": hasPurchased.map { .bool($0) }, 
                "first_seen_after": firstSeenAfter.map { .date($0) }, 
                "first_seen_before": firstSeenBefore.map { .date($0) }, 
                "last_seen_after": lastSeenAfter.map { .date($0) }, 
                "last_seen_before": lastSeenBefore.map { .date($0) }, 
                "first_seen_within_days": firstSeenWithinDays.map { .int($0) }, 
                "last_seen_within_days": lastSeenWithinDays.map { .int($0) }, 
                "known": known.map { .bool($0) }, 
                "has_email": hasEmail.map { .bool($0) }, 
                "has_phone": hasPhone.map { .bool($0) }, 
                "ltv_gt": ltvGt.map { .double($0) }, 
                "ltv_gte": ltvGte.map { .double($0) }, 
                "ltv_lt": ltvLt.map { .double($0) }, 
                "ltv_lte": ltvLte.map { .double($0) }, 
                "aov_gt": aovGt.map { .double($0) }, 
                "aov_gte": aovGte.map { .double($0) }, 
                "aov_lt": aovLt.map { .double($0) }, 
                "aov_lte": aovLte.map { .double($0) }, 
                "purchase_count_gt": purchaseCountGt.map { .double($0) }, 
                "purchase_count_gte": purchaseCountGte.map { .double($0) }, 
                "purchase_count_lt": purchaseCountLt.map { .double($0) }, 
                "purchase_count_lte": purchaseCountLte.map { .double($0) }, 
                "event_count_gt": eventCountGt.map { .double($0) }, 
                "event_count_gte": eventCountGte.map { .double($0) }, 
                "event_count_lt": eventCountLt.map { .double($0) }, 
                "event_count_lte": eventCountLte.map { .double($0) }, 
                "referring_account_id": referringAccountId.map { .string($0) }, 
                "team_lead_id": teamLeadId.map { .string($0) }, 
                "activity": activity.map { .string($0.rawValue) }, 
                "earning_partner_id": earningPartnerId.map { .string($0) }, 
                "first_sale_after": firstSaleAfter.map { .string($0) }, 
                "first_sale_before": firstSaleBefore.map { .string($0) }, 
                "income_source": incomeSource.map { .string($0) }, 
                "breakdown_limit": breakdownLimit.map { .int($0) }, 
                "mode": mode.map { .string($0.rawValue) }, 
                "account_ids": accountIds.map { .stringArray($0) }, 
                "runner_ids": runnerIds.map { .stringArray($0) }
            ],
            requestOptions: requestOptions,
            responseType: RetrieveTimeSeriesResponse.self
        )
    }

    /// Builds a time series of the metric in the path and any `additional_metrics`. Each period has one row for each interval. With `breakdown_by`, each period has one row for each interval and value of the property. To get one value for each metric over the period, use `GET /stats/{metric}/reports`.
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
    ///     _ = try await client.stats.timeSeries.build(
    ///         metric: "metric",
    ///         interval: .hour
    ///     )
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter metric: Key of the primary metric to read. List the metrics with `GET /stats`.
    /// 
    /// | Metric | Description |
    /// | --- | --- |
    /// | `ad_spend_usd` | Ad spend in US dollars, as each business is charged it. With mode=global, across Whop. |
    /// | `fees_usd` | Fees in US dollars, by ledger posting date. For an account, fees Whop charges that account. With mode=platforms, total fees Whop charges the platform's businesses. With mode=global, Whop's processor and payment fee costs. Costs without a linked payment remain unattributed and are included in global totals. |
    /// | `gmv_usd` | Gross merchandise value in US dollars, from the ledger. It counts payments into the balance of a business and passthrough GMV, less reversals. With mode=global or mode=public, across Whop. Without a mode, of the account named. |
    /// | `gross_profit_usd` | Whop's gross profit in US dollars, from the ledger. It is Whop's income less its costs, without FX gains and losses. A cost counts when its payment settles, so the last few days are too high until their costs count. With mode=global, across Whop. With mode=partners and account_id, of the businesses that the team of that partner organization referred. It counts each referred business from the UTC day the organization first referred it, also after the referral expires. |
    /// | `income_usd` | Whop's own income in US dollars, from the ledger. It is the signed sum of the ledger lines that Whop books as income. With mode=global, across Whop. With mode=partners and account_id, of the businesses that the team of that partner organization referred. It counts each referred business from the UTC day the organization first referred it, also after the referral expires. |
    /// | `member_count` | Number of members of the account, without drafted members. By `metadata_key`, the number of the account's newest 50,000 members that have each metadata key, for at most 500 keys. Filtered by `metadata_key`, the number of those newest members that have at least one of the keys. |
    /// | `network_volume_usd` | Network volume in US dollars. With mode=global, across Whop. With mode=platforms and account_id, of the connected accounts of that platform. With mode=partners and account_id, of the businesses that the team of that partner organization referred. It counts each referred business from the UTC day the organization first referred it, also after the referral expires. Without a mode, of the account named. |
    /// | `partners_payouts_usd` | What partners are paid on businesses' sales and other income, in US dollars, at the time each payout was created. A payout counts at its projected amount until it settles, then at the amount paid. It counts first tier, second tier, blueprint and deal participant payouts that are awaiting settlement, pending or completed, commission advances included. With mode=global, across Whop. With mode=partners and account_id, the payouts credited to that partner organization, each under the business it was earned on or that business's parent. |
    /// - Parameter additionalMetrics: Comma-separated keys of additional metrics to read alongside `metric`. A request can read at most 10 metrics in total, including `metric`.
    /// - Parameter mode: Whose figures to read. Each metric must have the mode. Defaults to `owner`, the account or user named.
    /// - Parameter accountId: Account to read, prefixed `biz_`. Defaults to the account of your credential.
    /// - Parameter accountIds: Comma-separated accounts to read together, 1 to 50, each prefixed `biz_`. Use it in place of `account_id`.
    /// - Parameter userId: User to read, prefixed `user_`, for a metric that measures a user. Use it in place of `account_id`.
    /// - Parameter period: Period to read, up to now. Use a number of days such as `30d`, or `mtd`, `qtd` or `ytd`. Defaults to `30d`.
    /// - Parameter from: Start of the period, as an ISO 8601 date or timestamp. Use it with `to` in place of `period`.
    /// - Parameter to: End of the period, as an ISO 8601 date or timestamp. The period stops before this time.
    /// - Parameter compareTo: Adds a second period. `previous_period` is the period of the same length before. `previous_year` is the same period one year before.
    /// - Parameter breakdownBy: Property that splits the answer into one row for each value, such as `source`. Each metric must have the property. A property also filters the answer: pass its key with a comma-separated list of values.
    /// 
    /// | Property | Description |
    /// | --- | --- |
    /// | `account` | Business that the figures came from, prefixed `biz_`. Figures of users, and figures that came from no business, have no account. |
    /// | `account_country` | Country of the account. |
    /// | `business_type` | Business type of the account, such as `education`. |
    /// | `card_brand` | Card brand used for the payment, such as visa or amex. |
    /// | `card_funding` | Card funding type, such as credit, debit or prepaid. |
    /// | `card_segment` | Card segment reported by the provider, such as consumer or commercial. |
    /// | `category` | Category of the ledger line, such as `application_fee`. |
    /// | `customer_country` | Country of the customer who paid. |
    /// | `daily_budget_band` | Band of the daily budget of the ad campaign that spent, in US dollars, such as `100_250` or `no_daily_budget`. |
    /// | `industry_type` | Industry type of the account. Each industry type is in one business type. |
    /// | `member` | Member of the team of a partner organization, prefixed `mber_`. |
    /// | `metadata_key` | Key in the metadata of the records that a metric counts, such as members. |
    /// | `payment_attribution` | Whether a cost is linked to a payment (direct) or has no linked payment (unattributed). |
    /// | `product` | Product that was sold. |
    /// | `product_category` | Category of the product that was sold. |
    /// | `psp` | Processor account associated with the payment or fee. |
    /// | `source` | Kind of money movement, such as `payments`, `withdrawals` or `card_spend`. |
    /// | `status` | Status of the records a metric counts, such as `pending` or `completed`. |
    /// | `tier` | Partner tier of a payout: `first`, `second`, `blueprint` or `deal_participants`. |
    /// - Parameter breakdownLimit: With `breakdown_by`, how many values keep a row of their own: the largest by the metric over the period, from 1 to 500. The rest are summed into one more row, whose property has a `null` `id`. Takes one metric and no `compare_to`.
    /// - Parameter window: Trailing span that each value includes, such as `30d`. Each metric must have the window.
    /// - Parameter interval: Length of each row of the series. Each metric must have the interval.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func build(metric: String, additionalMetrics: String? = nil, mode: BuildTimeSeriesRequestMode? = nil, accountId: String? = nil, accountIds: String? = nil, userId: String? = nil, period: String? = nil, from: String? = nil, to: String? = nil, compareTo: BuildTimeSeriesRequestCompareTo? = nil, breakdownBy: String? = nil, breakdownLimit: Int? = nil, window: String? = nil, interval: BuildTimeSeriesRequestInterval, requestOptions: RequestOptions? = nil) async throws -> BuildTimeSeriesResponse {
        return try await httpClient.performRequest(
            method: .get,
            path: "/stats/\(metric)/time_series",
            queryParams: [
                "additional_metrics": additionalMetrics.map { .string($0) }, 
                "mode": mode.map { .string($0.rawValue) }, 
                "account_id": accountId.map { .string($0) }, 
                "account_ids": accountIds.map { .string($0) }, 
                "user_id": userId.map { .string($0) }, 
                "period": period.map { .string($0) }, 
                "from": from.map { .string($0) }, 
                "to": to.map { .string($0) }, 
                "compare_to": compareTo.map { .string($0.rawValue) }, 
                "breakdown_by": breakdownBy.map { .string($0) }, 
                "breakdown_limit": breakdownLimit.map { .int($0) }, 
                "window": window.map { .string($0) }, 
                "interval": .string(interval.rawValue)
            ],
            requestOptions: requestOptions,
            responseType: BuildTimeSeriesResponse.self
        )
    }
}
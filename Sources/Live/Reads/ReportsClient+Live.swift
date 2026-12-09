import Foundation

extension ReportsClient {
    /// `build`'s answer now and each time it changes, until the read stops being live (see `LiveRead`).
    /// Cancelling the task iterating it ends it and closes its connection.
    public func watchBuild(
        metric: String,
        additionalMetrics: String? = nil,
        mode: BuildReportsRequestMode? = nil,
        accountId: String? = nil,
        accountIds: String? = nil,
        userId: String? = nil,
        period: String? = nil,
        from: String? = nil,
        to: String? = nil,
        compareTo: BuildReportsRequestCompareTo? = nil,
        breakdownBy: String? = nil,
        breakdownLimit: Int? = nil,
        window: String? = nil,
        aggregation: BuildReportsRequestAggregation? = nil,
        interval: String? = nil,
        order: String? = nil,
        direction: BuildReportsRequestDirection? = nil,
        first: Int? = nil,
        after: String? = nil,
        requestOptions: RequestOptions? = nil,
        maxBackoff: TimeInterval = LiveRead.defaultMaxBackoff,
        onDisconnect: LiveRead.OnDisconnect? = nil
    ) -> AsyncThrowingStream<BuildReportsResponse, any Error> {
        LiveRead.watch(
            self,
            requestOptions: requestOptions,
            maxBackoff: maxBackoff,
            onDisconnect: onDisconnect,
            rebuild: { ReportsClient(config: $0) }
        ) { client, requestOptions in
            try await client.build(
                metric: metric,
                additionalMetrics: additionalMetrics,
                mode: mode,
                accountId: accountId,
                accountIds: accountIds,
                userId: userId,
                period: period,
                from: from,
                to: to,
                compareTo: compareTo,
                breakdownBy: breakdownBy,
                breakdownLimit: breakdownLimit,
                window: window,
                aggregation: aggregation,
                interval: interval,
                order: order,
                direction: direction,
                first: first,
                after: after,
                requestOptions: requestOptions
            )
        }
    }

    /// The first of `build`'s answers that `until` accepts, the current one included (see `LiveRead`).
    /// Throws `LiveRead.WaitForFailedError` on the first answer `failWhen` accepts, checked first, and
    /// `LiveRead.WaitForTimeoutError` once `timeout` seconds pass (`nil` waits indefinitely).
    public func waitForBuild(
        metric: String,
        additionalMetrics: String? = nil,
        mode: BuildReportsRequestMode? = nil,
        accountId: String? = nil,
        accountIds: String? = nil,
        userId: String? = nil,
        period: String? = nil,
        from: String? = nil,
        to: String? = nil,
        compareTo: BuildReportsRequestCompareTo? = nil,
        breakdownBy: String? = nil,
        breakdownLimit: Int? = nil,
        window: String? = nil,
        aggregation: BuildReportsRequestAggregation? = nil,
        interval: String? = nil,
        order: String? = nil,
        direction: BuildReportsRequestDirection? = nil,
        first: Int? = nil,
        after: String? = nil,
        requestOptions: RequestOptions? = nil,
        until: @escaping @Sendable (BuildReportsResponse) -> Bool,
        failWhen: (@Sendable (BuildReportsResponse) -> Bool)? = nil,
        timeout: TimeInterval? = LiveRead.defaultWaitForTimeout,
        maxBackoff: TimeInterval = LiveRead.defaultMaxBackoff,
        onDisconnect: LiveRead.OnDisconnect? = nil
    ) async throws -> BuildReportsResponse {
        try await LiveRead.waitFor(
            self,
            requestOptions: requestOptions,
            until: until,
            failWhen: failWhen,
            timeout: timeout,
            maxBackoff: maxBackoff,
            onDisconnect: onDisconnect,
            rebuild: { ReportsClient(config: $0) }
        ) { client, requestOptions in
            try await client.build(
                metric: metric,
                additionalMetrics: additionalMetrics,
                mode: mode,
                accountId: accountId,
                accountIds: accountIds,
                userId: userId,
                period: period,
                from: from,
                to: to,
                compareTo: compareTo,
                breakdownBy: breakdownBy,
                breakdownLimit: breakdownLimit,
                window: window,
                aggregation: aggregation,
                interval: interval,
                order: order,
                direction: direction,
                first: first,
                after: after,
                requestOptions: requestOptions
            )
        }
    }

    /// `platformTrends`'s answer now and each time it changes, until the read stops being live (see `LiveRead`).
    /// Cancelling the task iterating it ends it and closes its connection.
    public func watchPlatformTrends(
        breakdownBy: PlatformTrendsReportsRequestBreakdownBy? = nil,
        columns: String? = nil,
        windows: String? = nil,
        timeZone: String? = nil,
        order: PlatformTrendsReportsRequestOrder? = nil,
        direction: PlatformTrendsReportsRequestDirection? = nil,
        convertTo: String? = nil,
        businessType: String? = nil,
        industryType: String? = nil,
        productCategory: String? = nil,
        accountCountry: String? = nil,
        customerCountry: String? = nil,
        blueprint: String? = nil,
        first: Int? = nil,
        after: String? = nil,
        mode: PlatformTrendsReportsRequestMode? = nil,
        requestOptions: RequestOptions? = nil,
        maxBackoff: TimeInterval = LiveRead.defaultMaxBackoff,
        onDisconnect: LiveRead.OnDisconnect? = nil
    ) -> AsyncThrowingStream<PlatformTrendsReportsResponse, any Error> {
        LiveRead.watch(
            self,
            requestOptions: requestOptions,
            maxBackoff: maxBackoff,
            onDisconnect: onDisconnect,
            rebuild: { ReportsClient(config: $0) }
        ) { client, requestOptions in
            try await client.platformTrends(
                breakdownBy: breakdownBy,
                columns: columns,
                windows: windows,
                timeZone: timeZone,
                order: order,
                direction: direction,
                convertTo: convertTo,
                businessType: businessType,
                industryType: industryType,
                productCategory: productCategory,
                accountCountry: accountCountry,
                customerCountry: customerCountry,
                blueprint: blueprint,
                first: first,
                after: after,
                mode: mode,
                requestOptions: requestOptions
            )
        }
    }

    /// The first of `platformTrends`'s answers that `until` accepts, the current one included (see `LiveRead`).
    /// Throws `LiveRead.WaitForFailedError` on the first answer `failWhen` accepts, checked first, and
    /// `LiveRead.WaitForTimeoutError` once `timeout` seconds pass (`nil` waits indefinitely).
    public func waitForPlatformTrends(
        breakdownBy: PlatformTrendsReportsRequestBreakdownBy? = nil,
        columns: String? = nil,
        windows: String? = nil,
        timeZone: String? = nil,
        order: PlatformTrendsReportsRequestOrder? = nil,
        direction: PlatformTrendsReportsRequestDirection? = nil,
        convertTo: String? = nil,
        businessType: String? = nil,
        industryType: String? = nil,
        productCategory: String? = nil,
        accountCountry: String? = nil,
        customerCountry: String? = nil,
        blueprint: String? = nil,
        first: Int? = nil,
        after: String? = nil,
        mode: PlatformTrendsReportsRequestMode? = nil,
        requestOptions: RequestOptions? = nil,
        until: @escaping @Sendable (PlatformTrendsReportsResponse) -> Bool,
        failWhen: (@Sendable (PlatformTrendsReportsResponse) -> Bool)? = nil,
        timeout: TimeInterval? = LiveRead.defaultWaitForTimeout,
        maxBackoff: TimeInterval = LiveRead.defaultMaxBackoff,
        onDisconnect: LiveRead.OnDisconnect? = nil
    ) async throws -> PlatformTrendsReportsResponse {
        try await LiveRead.waitFor(
            self,
            requestOptions: requestOptions,
            until: until,
            failWhen: failWhen,
            timeout: timeout,
            maxBackoff: maxBackoff,
            onDisconnect: onDisconnect,
            rebuild: { ReportsClient(config: $0) }
        ) { client, requestOptions in
            try await client.platformTrends(
                breakdownBy: breakdownBy,
                columns: columns,
                windows: windows,
                timeZone: timeZone,
                order: order,
                direction: direction,
                convertTo: convertTo,
                businessType: businessType,
                industryType: industryType,
                productCategory: productCategory,
                accountCountry: accountCountry,
                customerCountry: customerCountry,
                blueprint: blueprint,
                first: first,
                after: after,
                mode: mode,
                requestOptions: requestOptions
            )
        }
    }
}

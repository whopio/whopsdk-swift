import Foundation

extension ReportsClient {
    /// `build`'s answer now and each time it changes, until the read stops being live (see `LiveRead`).
    /// Cancelling the task iterating it ends it and closes its connection.
    public func watchBuild(
        metrics: String,
        mode: BuildReportsRequestMode? = nil,
        accountId: String? = nil,
        accountIds: String? = nil,
        userId: String? = nil,
        period: String? = nil,
        from: String? = nil,
        to: String? = nil,
        compareTo: BuildReportsRequestCompareTo? = nil,
        breakdownBy: String? = nil,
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
                metrics: metrics,
                mode: mode,
                accountId: accountId,
                accountIds: accountIds,
                userId: userId,
                period: period,
                from: from,
                to: to,
                compareTo: compareTo,
                breakdownBy: breakdownBy,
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
        metrics: String,
        mode: BuildReportsRequestMode? = nil,
        accountId: String? = nil,
        accountIds: String? = nil,
        userId: String? = nil,
        period: String? = nil,
        from: String? = nil,
        to: String? = nil,
        compareTo: BuildReportsRequestCompareTo? = nil,
        breakdownBy: String? = nil,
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
                metrics: metrics,
                mode: mode,
                accountId: accountId,
                accountIds: accountIds,
                userId: userId,
                period: period,
                from: from,
                to: to,
                compareTo: compareTo,
                breakdownBy: breakdownBy,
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
}

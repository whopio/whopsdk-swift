import Foundation

extension CohortsClient {
    /// `build`'s answer now and each time it changes, until the read stops being live (see `LiveRead`).
    /// Cancelling the task iterating it ends it and closes its connection.
    public func watchBuild(
        metric: String,
        additionalMetrics: String? = nil,
        mode: BuildCohortsRequestMode? = nil,
        accountId: String? = nil,
        userId: String? = nil,
        period: String? = nil,
        from: String? = nil,
        to: String? = nil,
        anchor: String,
        interval: BuildCohortsRequestInterval,
        ages: String? = nil,
        requestOptions: RequestOptions? = nil,
        maxBackoff: TimeInterval = LiveRead.defaultMaxBackoff,
        onDisconnect: LiveRead.OnDisconnect? = nil
    ) -> AsyncThrowingStream<BuildCohortsResponse, any Error> {
        LiveRead.watch(
            self,
            requestOptions: requestOptions,
            maxBackoff: maxBackoff,
            onDisconnect: onDisconnect,
            rebuild: { CohortsClient(config: $0) }
        ) { client, requestOptions in
            try await client.build(
                metric: metric,
                additionalMetrics: additionalMetrics,
                mode: mode,
                accountId: accountId,
                userId: userId,
                period: period,
                from: from,
                to: to,
                anchor: anchor,
                interval: interval,
                ages: ages,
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
        mode: BuildCohortsRequestMode? = nil,
        accountId: String? = nil,
        userId: String? = nil,
        period: String? = nil,
        from: String? = nil,
        to: String? = nil,
        anchor: String,
        interval: BuildCohortsRequestInterval,
        ages: String? = nil,
        requestOptions: RequestOptions? = nil,
        until: @escaping @Sendable (BuildCohortsResponse) -> Bool,
        failWhen: (@Sendable (BuildCohortsResponse) -> Bool)? = nil,
        timeout: TimeInterval? = LiveRead.defaultWaitForTimeout,
        maxBackoff: TimeInterval = LiveRead.defaultMaxBackoff,
        onDisconnect: LiveRead.OnDisconnect? = nil
    ) async throws -> BuildCohortsResponse {
        try await LiveRead.waitFor(
            self,
            requestOptions: requestOptions,
            until: until,
            failWhen: failWhen,
            timeout: timeout,
            maxBackoff: maxBackoff,
            onDisconnect: onDisconnect,
            rebuild: { CohortsClient(config: $0) }
        ) { client, requestOptions in
            try await client.build(
                metric: metric,
                additionalMetrics: additionalMetrics,
                mode: mode,
                accountId: accountId,
                userId: userId,
                period: period,
                from: from,
                to: to,
                anchor: anchor,
                interval: interval,
                ages: ages,
                requestOptions: requestOptions
            )
        }
    }
}

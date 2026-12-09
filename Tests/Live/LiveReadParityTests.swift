import Foundation
import Testing
@testable import WhopSDK

@Suite(.serialized)
struct LiveReadParityTests {
    @Test("stats.cohorts.build: watchBuild and waitForBuild take build's parameters, then their options")
    func statsCohortsBuildSignatures() {
        let resource = Whop(baseURL: "https://live-parity.invalid", token: "parity-token").stats.cohorts
        let read: (String, String?, BuildCohortsRequestMode?, String?, String?, String?, String?, String?, String, BuildCohortsRequestInterval, String?, RequestOptions?) async throws -> BuildCohortsResponse = resource.build(metric:additionalMetrics:mode:accountId:userId:period:from:to:anchor:interval:ages:requestOptions:)
        let watch: (String, String?, BuildCohortsRequestMode?, String?, String?, String?, String?, String?, String, BuildCohortsRequestInterval, String?, RequestOptions?, TimeInterval, LiveRead.OnDisconnect?) -> AsyncThrowingStream<BuildCohortsResponse, any Error> =
            resource.watchBuild(metric:additionalMetrics:mode:accountId:userId:period:from:to:anchor:interval:ages:requestOptions:maxBackoff:onDisconnect:)
        let waitFor: (
            String, String?, BuildCohortsRequestMode?, String?, String?, String?, String?, String?, String, BuildCohortsRequestInterval, String?, RequestOptions?,
            @escaping @Sendable (BuildCohortsResponse) -> Bool,
            (@Sendable (BuildCohortsResponse) -> Bool)?,
            TimeInterval?,
            TimeInterval,
            LiveRead.OnDisconnect?
        ) async throws -> BuildCohortsResponse = resource.waitForBuild(metric:additionalMetrics:mode:accountId:userId:period:from:to:anchor:interval:ages:requestOptions:until:failWhen:timeout:maxBackoff:onDisconnect:)
        let calls = { () async throws in
            _ = try await resource.build(metric: "metric 1/2", anchor: "anchor 1/2", interval: BuildCohortsRequestInterval(rawValue: "day")!)
            _ = resource.watchBuild(metric: "metric 1/2", anchor: "anchor 1/2", interval: BuildCohortsRequestInterval(rawValue: "day")!)
            _ = try await resource.waitForBuild(metric: "metric 1/2", anchor: "anchor 1/2", interval: BuildCohortsRequestInterval(rawValue: "day")!, until: { _ in true })
        }
        _ = (read, watch, waitFor, calls)
    }

    @Test("stats.cohorts.build: watchBuild and waitForBuild send the request build sends, asking for the event stream and patches")
    func statsCohortsBuildRequests() async throws {
        let recorder = LiveParityRecorder()
        let resource = Whop(baseURL: recorder.baseURL, token: "parity-token", urlSession: recorder.session).stats.cohorts

        await #expect(throws: WhopSDKError.self) {
            _ = try await resource.build(
                metric: "metric 1/2",
                additionalMetrics: "additional_metrics 1/2",
                mode: BuildCohortsRequestMode(rawValue: "global")!,
                accountId: "account_id 1/2",
                userId: "user_id 1/2",
                period: "period 1/2",
                from: "from 1/2",
                to: "to 1/2",
                anchor: "anchor 1/2",
                interval: BuildCohortsRequestInterval(rawValue: "day")!,
                ages: "ages 1/2",
                requestOptions: LiveParityRecorder.requestOptions
            )
        }
        await #expect(throws: WhopSDKError.self) {
            for try await _ in resource.watchBuild(
                metric: "metric 1/2",
                additionalMetrics: "additional_metrics 1/2",
                mode: BuildCohortsRequestMode(rawValue: "global")!,
                accountId: "account_id 1/2",
                userId: "user_id 1/2",
                period: "period 1/2",
                from: "from 1/2",
                to: "to 1/2",
                anchor: "anchor 1/2",
                interval: BuildCohortsRequestInterval(rawValue: "day")!,
                ages: "ages 1/2",
                requestOptions: LiveParityRecorder.requestOptions
            ) {}
        }
        await #expect(throws: WhopSDKError.self) {
            _ = try await resource.waitForBuild(
                metric: "metric 1/2",
                additionalMetrics: "additional_metrics 1/2",
                mode: BuildCohortsRequestMode(rawValue: "global")!,
                accountId: "account_id 1/2",
                userId: "user_id 1/2",
                period: "period 1/2",
                from: "from 1/2",
                to: "to 1/2",
                anchor: "anchor 1/2",
                interval: BuildCohortsRequestInterval(rawValue: "day")!,
                ages: "ages 1/2",
                requestOptions: LiveParityRecorder.requestOptions,
                until: { _ in true }
            )
        }

        try recorder.expectStreamedTheRead(times: 2)
    }

    @Test("stats.reports.build: watchBuild and waitForBuild take build's parameters, then their options")
    func statsReportsBuildSignatures() {
        let resource = Whop(baseURL: "https://live-parity.invalid", token: "parity-token").stats.reports
        let read: (String, String?, BuildReportsRequestMode?, String?, String?, String?, String?, String?, String?, BuildReportsRequestCompareTo?, String?, Int?, String?, BuildReportsRequestAggregation?, String?, String?, BuildReportsRequestDirection?, Int?, String?, RequestOptions?) async throws -> BuildReportsResponse = resource.build(metric:additionalMetrics:mode:accountId:accountIds:userId:period:from:to:compareTo:breakdownBy:breakdownLimit:window:aggregation:interval:order:direction:first:after:requestOptions:)
        let watch: (String, String?, BuildReportsRequestMode?, String?, String?, String?, String?, String?, String?, BuildReportsRequestCompareTo?, String?, Int?, String?, BuildReportsRequestAggregation?, String?, String?, BuildReportsRequestDirection?, Int?, String?, RequestOptions?, TimeInterval, LiveRead.OnDisconnect?) -> AsyncThrowingStream<BuildReportsResponse, any Error> =
            resource.watchBuild(metric:additionalMetrics:mode:accountId:accountIds:userId:period:from:to:compareTo:breakdownBy:breakdownLimit:window:aggregation:interval:order:direction:first:after:requestOptions:maxBackoff:onDisconnect:)
        let waitFor: (
            String, String?, BuildReportsRequestMode?, String?, String?, String?, String?, String?, String?, BuildReportsRequestCompareTo?, String?, Int?, String?, BuildReportsRequestAggregation?, String?, String?, BuildReportsRequestDirection?, Int?, String?, RequestOptions?,
            @escaping @Sendable (BuildReportsResponse) -> Bool,
            (@Sendable (BuildReportsResponse) -> Bool)?,
            TimeInterval?,
            TimeInterval,
            LiveRead.OnDisconnect?
        ) async throws -> BuildReportsResponse = resource.waitForBuild(metric:additionalMetrics:mode:accountId:accountIds:userId:period:from:to:compareTo:breakdownBy:breakdownLimit:window:aggregation:interval:order:direction:first:after:requestOptions:until:failWhen:timeout:maxBackoff:onDisconnect:)
        let calls = { () async throws in
            _ = try await resource.build(metric: "metric 1/2")
            _ = resource.watchBuild(metric: "metric 1/2")
            _ = try await resource.waitForBuild(metric: "metric 1/2", until: { _ in true })
        }
        _ = (read, watch, waitFor, calls)
    }

    @Test("stats.reports.build: watchBuild and waitForBuild send the request build sends, asking for the event stream and patches")
    func statsReportsBuildRequests() async throws {
        let recorder = LiveParityRecorder()
        let resource = Whop(baseURL: recorder.baseURL, token: "parity-token", urlSession: recorder.session).stats.reports

        await #expect(throws: WhopSDKError.self) {
            _ = try await resource.build(
                metric: "metric 1/2",
                additionalMetrics: "additional_metrics 1/2",
                mode: BuildReportsRequestMode(rawValue: "global")!,
                accountId: "account_id 1/2",
                accountIds: "account_ids 1/2",
                userId: "user_id 1/2",
                period: "period 1/2",
                from: "from 1/2",
                to: "to 1/2",
                compareTo: BuildReportsRequestCompareTo(rawValue: "previous_period")!,
                breakdownBy: "breakdown_by 1/2",
                breakdownLimit: 7,
                window: "window 1/2",
                aggregation: BuildReportsRequestAggregation(rawValue: "sum")!,
                interval: "interval 1/2",
                order: "order 1/2",
                direction: BuildReportsRequestDirection(rawValue: "desc")!,
                first: 7,
                after: "after 1/2",
                requestOptions: LiveParityRecorder.requestOptions
            )
        }
        await #expect(throws: WhopSDKError.self) {
            for try await _ in resource.watchBuild(
                metric: "metric 1/2",
                additionalMetrics: "additional_metrics 1/2",
                mode: BuildReportsRequestMode(rawValue: "global")!,
                accountId: "account_id 1/2",
                accountIds: "account_ids 1/2",
                userId: "user_id 1/2",
                period: "period 1/2",
                from: "from 1/2",
                to: "to 1/2",
                compareTo: BuildReportsRequestCompareTo(rawValue: "previous_period")!,
                breakdownBy: "breakdown_by 1/2",
                breakdownLimit: 7,
                window: "window 1/2",
                aggregation: BuildReportsRequestAggregation(rawValue: "sum")!,
                interval: "interval 1/2",
                order: "order 1/2",
                direction: BuildReportsRequestDirection(rawValue: "desc")!,
                first: 7,
                after: "after 1/2",
                requestOptions: LiveParityRecorder.requestOptions
            ) {}
        }
        await #expect(throws: WhopSDKError.self) {
            _ = try await resource.waitForBuild(
                metric: "metric 1/2",
                additionalMetrics: "additional_metrics 1/2",
                mode: BuildReportsRequestMode(rawValue: "global")!,
                accountId: "account_id 1/2",
                accountIds: "account_ids 1/2",
                userId: "user_id 1/2",
                period: "period 1/2",
                from: "from 1/2",
                to: "to 1/2",
                compareTo: BuildReportsRequestCompareTo(rawValue: "previous_period")!,
                breakdownBy: "breakdown_by 1/2",
                breakdownLimit: 7,
                window: "window 1/2",
                aggregation: BuildReportsRequestAggregation(rawValue: "sum")!,
                interval: "interval 1/2",
                order: "order 1/2",
                direction: BuildReportsRequestDirection(rawValue: "desc")!,
                first: 7,
                after: "after 1/2",
                requestOptions: LiveParityRecorder.requestOptions,
                until: { _ in true }
            )
        }

        try recorder.expectStreamedTheRead(times: 2)
    }

    @Test("stats.reports.platformTrends: watchPlatformTrends and waitForPlatformTrends take platformTrends's parameters, then their options")
    func statsReportsPlatformTrendsSignatures() {
        let resource = Whop(baseURL: "https://live-parity.invalid", token: "parity-token").stats.reports
        let read: (PlatformTrendsReportsRequestBreakdownBy?, String?, String?, String?, PlatformTrendsReportsRequestOrder?, PlatformTrendsReportsRequestDirection?, String?, String?, String?, String?, String?, String?, String?, Int?, String?, PlatformTrendsReportsRequestMode?, RequestOptions?) async throws -> PlatformTrendsReportsResponse = resource.platformTrends(breakdownBy:columns:windows:timeZone:order:direction:convertTo:businessType:industryType:productCategory:accountCountry:customerCountry:blueprint:first:after:mode:requestOptions:)
        let watch: (PlatformTrendsReportsRequestBreakdownBy?, String?, String?, String?, PlatformTrendsReportsRequestOrder?, PlatformTrendsReportsRequestDirection?, String?, String?, String?, String?, String?, String?, String?, Int?, String?, PlatformTrendsReportsRequestMode?, RequestOptions?, TimeInterval, LiveRead.OnDisconnect?) -> AsyncThrowingStream<PlatformTrendsReportsResponse, any Error> =
            resource.watchPlatformTrends(breakdownBy:columns:windows:timeZone:order:direction:convertTo:businessType:industryType:productCategory:accountCountry:customerCountry:blueprint:first:after:mode:requestOptions:maxBackoff:onDisconnect:)
        let waitFor: (
            PlatformTrendsReportsRequestBreakdownBy?, String?, String?, String?, PlatformTrendsReportsRequestOrder?, PlatformTrendsReportsRequestDirection?, String?, String?, String?, String?, String?, String?, String?, Int?, String?, PlatformTrendsReportsRequestMode?, RequestOptions?,
            @escaping @Sendable (PlatformTrendsReportsResponse) -> Bool,
            (@Sendable (PlatformTrendsReportsResponse) -> Bool)?,
            TimeInterval?,
            TimeInterval,
            LiveRead.OnDisconnect?
        ) async throws -> PlatformTrendsReportsResponse = resource.waitForPlatformTrends(breakdownBy:columns:windows:timeZone:order:direction:convertTo:businessType:industryType:productCategory:accountCountry:customerCountry:blueprint:first:after:mode:requestOptions:until:failWhen:timeout:maxBackoff:onDisconnect:)
        let calls = { () async throws in
            _ = try await resource.platformTrends()
            _ = resource.watchPlatformTrends()
            _ = try await resource.waitForPlatformTrends(until: { _ in true })
        }
        _ = (read, watch, waitFor, calls)
    }

    @Test("stats.reports.platformTrends: watchPlatformTrends and waitForPlatformTrends send the request platformTrends sends, asking for the event stream and patches")
    func statsReportsPlatformTrendsRequests() async throws {
        let recorder = LiveParityRecorder()
        let resource = Whop(baseURL: recorder.baseURL, token: "parity-token", urlSession: recorder.session).stats.reports

        await #expect(throws: WhopSDKError.self) {
            _ = try await resource.platformTrends(
                breakdownBy: PlatformTrendsReportsRequestBreakdownBy(rawValue: "business_type")!,
                columns: "columns 1/2",
                windows: "windows 1/2",
                timeZone: "time_zone 1/2",
                order: PlatformTrendsReportsRequestOrder(rawValue: "gross_revenue")!,
                direction: PlatformTrendsReportsRequestDirection(rawValue: "asc")!,
                convertTo: "convert_to 1/2",
                businessType: "business_type 1/2",
                industryType: "industry_type 1/2",
                productCategory: "product_category 1/2",
                accountCountry: "account_country 1/2",
                customerCountry: "customer_country 1/2",
                blueprint: "blueprint 1/2",
                first: 7,
                after: "after 1/2",
                mode: PlatformTrendsReportsRequestMode(rawValue: "global")!,
                requestOptions: LiveParityRecorder.requestOptions
            )
        }
        await #expect(throws: WhopSDKError.self) {
            for try await _ in resource.watchPlatformTrends(
                breakdownBy: PlatformTrendsReportsRequestBreakdownBy(rawValue: "business_type")!,
                columns: "columns 1/2",
                windows: "windows 1/2",
                timeZone: "time_zone 1/2",
                order: PlatformTrendsReportsRequestOrder(rawValue: "gross_revenue")!,
                direction: PlatformTrendsReportsRequestDirection(rawValue: "asc")!,
                convertTo: "convert_to 1/2",
                businessType: "business_type 1/2",
                industryType: "industry_type 1/2",
                productCategory: "product_category 1/2",
                accountCountry: "account_country 1/2",
                customerCountry: "customer_country 1/2",
                blueprint: "blueprint 1/2",
                first: 7,
                after: "after 1/2",
                mode: PlatformTrendsReportsRequestMode(rawValue: "global")!,
                requestOptions: LiveParityRecorder.requestOptions
            ) {}
        }
        await #expect(throws: WhopSDKError.self) {
            _ = try await resource.waitForPlatformTrends(
                breakdownBy: PlatformTrendsReportsRequestBreakdownBy(rawValue: "business_type")!,
                columns: "columns 1/2",
                windows: "windows 1/2",
                timeZone: "time_zone 1/2",
                order: PlatformTrendsReportsRequestOrder(rawValue: "gross_revenue")!,
                direction: PlatformTrendsReportsRequestDirection(rawValue: "asc")!,
                convertTo: "convert_to 1/2",
                businessType: "business_type 1/2",
                industryType: "industry_type 1/2",
                productCategory: "product_category 1/2",
                accountCountry: "account_country 1/2",
                customerCountry: "customer_country 1/2",
                blueprint: "blueprint 1/2",
                first: 7,
                after: "after 1/2",
                mode: PlatformTrendsReportsRequestMode(rawValue: "global")!,
                requestOptions: LiveParityRecorder.requestOptions,
                until: { _ in true }
            )
        }

        try recorder.expectStreamedTheRead(times: 2)
    }

    @Test("stats.timeSeries.build: watchBuild and waitForBuild take build's parameters, then their options")
    func statsTimeSeriesBuildSignatures() {
        let resource = Whop(baseURL: "https://live-parity.invalid", token: "parity-token").stats.timeSeries
        let read: (String, String?, BuildTimeSeriesRequestMode?, String?, String?, String?, String?, String?, String?, BuildTimeSeriesRequestCompareTo?, String?, Int?, String?, BuildTimeSeriesRequestInterval, RequestOptions?) async throws -> BuildTimeSeriesResponse = resource.build(metric:additionalMetrics:mode:accountId:accountIds:userId:period:from:to:compareTo:breakdownBy:breakdownLimit:window:interval:requestOptions:)
        let watch: (String, String?, BuildTimeSeriesRequestMode?, String?, String?, String?, String?, String?, String?, BuildTimeSeriesRequestCompareTo?, String?, Int?, String?, BuildTimeSeriesRequestInterval, RequestOptions?, TimeInterval, LiveRead.OnDisconnect?) -> AsyncThrowingStream<BuildTimeSeriesResponse, any Error> =
            resource.watchBuild(metric:additionalMetrics:mode:accountId:accountIds:userId:period:from:to:compareTo:breakdownBy:breakdownLimit:window:interval:requestOptions:maxBackoff:onDisconnect:)
        let waitFor: (
            String, String?, BuildTimeSeriesRequestMode?, String?, String?, String?, String?, String?, String?, BuildTimeSeriesRequestCompareTo?, String?, Int?, String?, BuildTimeSeriesRequestInterval, RequestOptions?,
            @escaping @Sendable (BuildTimeSeriesResponse) -> Bool,
            (@Sendable (BuildTimeSeriesResponse) -> Bool)?,
            TimeInterval?,
            TimeInterval,
            LiveRead.OnDisconnect?
        ) async throws -> BuildTimeSeriesResponse = resource.waitForBuild(metric:additionalMetrics:mode:accountId:accountIds:userId:period:from:to:compareTo:breakdownBy:breakdownLimit:window:interval:requestOptions:until:failWhen:timeout:maxBackoff:onDisconnect:)
        let calls = { () async throws in
            _ = try await resource.build(metric: "metric 1/2", interval: BuildTimeSeriesRequestInterval(rawValue: "hour")!)
            _ = resource.watchBuild(metric: "metric 1/2", interval: BuildTimeSeriesRequestInterval(rawValue: "hour")!)
            _ = try await resource.waitForBuild(metric: "metric 1/2", interval: BuildTimeSeriesRequestInterval(rawValue: "hour")!, until: { _ in true })
        }
        _ = (read, watch, waitFor, calls)
    }

    @Test("stats.timeSeries.build: watchBuild and waitForBuild send the request build sends, asking for the event stream and patches")
    func statsTimeSeriesBuildRequests() async throws {
        let recorder = LiveParityRecorder()
        let resource = Whop(baseURL: recorder.baseURL, token: "parity-token", urlSession: recorder.session).stats.timeSeries

        await #expect(throws: WhopSDKError.self) {
            _ = try await resource.build(
                metric: "metric 1/2",
                additionalMetrics: "additional_metrics 1/2",
                mode: BuildTimeSeriesRequestMode(rawValue: "global")!,
                accountId: "account_id 1/2",
                accountIds: "account_ids 1/2",
                userId: "user_id 1/2",
                period: "period 1/2",
                from: "from 1/2",
                to: "to 1/2",
                compareTo: BuildTimeSeriesRequestCompareTo(rawValue: "previous_period")!,
                breakdownBy: "breakdown_by 1/2",
                breakdownLimit: 7,
                window: "window 1/2",
                interval: BuildTimeSeriesRequestInterval(rawValue: "hour")!,
                requestOptions: LiveParityRecorder.requestOptions
            )
        }
        await #expect(throws: WhopSDKError.self) {
            for try await _ in resource.watchBuild(
                metric: "metric 1/2",
                additionalMetrics: "additional_metrics 1/2",
                mode: BuildTimeSeriesRequestMode(rawValue: "global")!,
                accountId: "account_id 1/2",
                accountIds: "account_ids 1/2",
                userId: "user_id 1/2",
                period: "period 1/2",
                from: "from 1/2",
                to: "to 1/2",
                compareTo: BuildTimeSeriesRequestCompareTo(rawValue: "previous_period")!,
                breakdownBy: "breakdown_by 1/2",
                breakdownLimit: 7,
                window: "window 1/2",
                interval: BuildTimeSeriesRequestInterval(rawValue: "hour")!,
                requestOptions: LiveParityRecorder.requestOptions
            ) {}
        }
        await #expect(throws: WhopSDKError.self) {
            _ = try await resource.waitForBuild(
                metric: "metric 1/2",
                additionalMetrics: "additional_metrics 1/2",
                mode: BuildTimeSeriesRequestMode(rawValue: "global")!,
                accountId: "account_id 1/2",
                accountIds: "account_ids 1/2",
                userId: "user_id 1/2",
                period: "period 1/2",
                from: "from 1/2",
                to: "to 1/2",
                compareTo: BuildTimeSeriesRequestCompareTo(rawValue: "previous_period")!,
                breakdownBy: "breakdown_by 1/2",
                breakdownLimit: 7,
                window: "window 1/2",
                interval: BuildTimeSeriesRequestInterval(rawValue: "hour")!,
                requestOptions: LiveParityRecorder.requestOptions,
                until: { _ in true }
            )
        }

        try recorder.expectStreamedTheRead(times: 2)
    }

    @Test("stats.timeSeries.retrieve: watch and waitFor take retrieve's parameters, then their options")
    func statsTimeSeriesRetrieveSignatures() {
        let resource = Whop(baseURL: "https://live-parity.invalid", token: "parity-token").stats.timeSeries
        let read: (String, String?, String?, String, String, RetrieveTimeSeriesRequestInterval?, String?, String?, String?, String?, String?, String?, String?, String?, String?, String?, String?, String?, String?, RetrieveTimeSeriesRequestEventType?, String?, String?, String?, String?, String?, String?, String?, String?, String?, String?, [String]?, [String]?, [String]?, RetrieveTimeSeriesRequestSnapshotWindow?, String?, String?, String?, String?, String?, String?, String?, String?, Bool?, RetrieveTimeSeriesRequestSteps?, String?, Double?, Bool?, Bool?, Date?, Date?, Date?, Date?, Int?, Int?, Bool?, Bool?, Bool?, Double?, Double?, Double?, Double?, Double?, Double?, Double?, Double?, Double?, Double?, Double?, Double?, Double?, Double?, Double?, Double?, String?, String?, RetrieveTimeSeriesRequestActivity?, String?, String?, String?, String?, Int?, RetrieveTimeSeriesRequestMode?, [String]?, [String]?, RequestOptions?) async throws -> RetrieveTimeSeriesResponse = resource.retrieve(metric:accountId:userId:from:to:interval:breakdownBy:convertTo:currency:timeZone:paymentMethod:cardNetwork:disputeReason:source:hostname:page:deviceType:countryCode:eventName:eventType:customName:segment:category:merchant:feeType:product:status:accessLevel:mostRecentAction:referredUserId:adCampaignIds:adGroupIds:adIds:snapshotWindow:event:businessType:industryType:productCategory:accountCountry:issuer:webhookId:conversionWindow:matureOnly:steps:compareTo:confidenceLevel:contactable:hasPurchased:firstSeenAfter:firstSeenBefore:lastSeenAfter:lastSeenBefore:firstSeenWithinDays:lastSeenWithinDays:known:hasEmail:hasPhone:ltvGt:ltvGte:ltvLt:ltvLte:aovGt:aovGte:aovLt:aovLte:purchaseCountGt:purchaseCountGte:purchaseCountLt:purchaseCountLte:eventCountGt:eventCountGte:eventCountLt:eventCountLte:referringAccountId:teamLeadId:activity:earningPartnerId:firstSaleAfter:firstSaleBefore:incomeSource:breakdownLimit:mode:accountIds:runnerIds:requestOptions:)
        let watch: (String, String?, String?, String, String, RetrieveTimeSeriesRequestInterval?, String?, String?, String?, String?, String?, String?, String?, String?, String?, String?, String?, String?, String?, RetrieveTimeSeriesRequestEventType?, String?, String?, String?, String?, String?, String?, String?, String?, String?, String?, [String]?, [String]?, [String]?, RetrieveTimeSeriesRequestSnapshotWindow?, String?, String?, String?, String?, String?, String?, String?, String?, Bool?, RetrieveTimeSeriesRequestSteps?, String?, Double?, Bool?, Bool?, Date?, Date?, Date?, Date?, Int?, Int?, Bool?, Bool?, Bool?, Double?, Double?, Double?, Double?, Double?, Double?, Double?, Double?, Double?, Double?, Double?, Double?, Double?, Double?, Double?, Double?, String?, String?, RetrieveTimeSeriesRequestActivity?, String?, String?, String?, String?, Int?, RetrieveTimeSeriesRequestMode?, [String]?, [String]?, RequestOptions?, TimeInterval, LiveRead.OnDisconnect?) -> AsyncThrowingStream<RetrieveTimeSeriesResponse, any Error> =
            resource.watch(metric:accountId:userId:from:to:interval:breakdownBy:convertTo:currency:timeZone:paymentMethod:cardNetwork:disputeReason:source:hostname:page:deviceType:countryCode:eventName:eventType:customName:segment:category:merchant:feeType:product:status:accessLevel:mostRecentAction:referredUserId:adCampaignIds:adGroupIds:adIds:snapshotWindow:event:businessType:industryType:productCategory:accountCountry:issuer:webhookId:conversionWindow:matureOnly:steps:compareTo:confidenceLevel:contactable:hasPurchased:firstSeenAfter:firstSeenBefore:lastSeenAfter:lastSeenBefore:firstSeenWithinDays:lastSeenWithinDays:known:hasEmail:hasPhone:ltvGt:ltvGte:ltvLt:ltvLte:aovGt:aovGte:aovLt:aovLte:purchaseCountGt:purchaseCountGte:purchaseCountLt:purchaseCountLte:eventCountGt:eventCountGte:eventCountLt:eventCountLte:referringAccountId:teamLeadId:activity:earningPartnerId:firstSaleAfter:firstSaleBefore:incomeSource:breakdownLimit:mode:accountIds:runnerIds:requestOptions:maxBackoff:onDisconnect:)
        let waitFor: (
            String, String?, String?, String, String, RetrieveTimeSeriesRequestInterval?, String?, String?, String?, String?, String?, String?, String?, String?, String?, String?, String?, String?, String?, RetrieveTimeSeriesRequestEventType?, String?, String?, String?, String?, String?, String?, String?, String?, String?, String?, [String]?, [String]?, [String]?, RetrieveTimeSeriesRequestSnapshotWindow?, String?, String?, String?, String?, String?, String?, String?, String?, Bool?, RetrieveTimeSeriesRequestSteps?, String?, Double?, Bool?, Bool?, Date?, Date?, Date?, Date?, Int?, Int?, Bool?, Bool?, Bool?, Double?, Double?, Double?, Double?, Double?, Double?, Double?, Double?, Double?, Double?, Double?, Double?, Double?, Double?, Double?, Double?, String?, String?, RetrieveTimeSeriesRequestActivity?, String?, String?, String?, String?, Int?, RetrieveTimeSeriesRequestMode?, [String]?, [String]?, RequestOptions?,
            @escaping @Sendable (RetrieveTimeSeriesResponse) -> Bool,
            (@Sendable (RetrieveTimeSeriesResponse) -> Bool)?,
            TimeInterval?,
            TimeInterval,
            LiveRead.OnDisconnect?
        ) async throws -> RetrieveTimeSeriesResponse = resource.waitFor(metric:accountId:userId:from:to:interval:breakdownBy:convertTo:currency:timeZone:paymentMethod:cardNetwork:disputeReason:source:hostname:page:deviceType:countryCode:eventName:eventType:customName:segment:category:merchant:feeType:product:status:accessLevel:mostRecentAction:referredUserId:adCampaignIds:adGroupIds:adIds:snapshotWindow:event:businessType:industryType:productCategory:accountCountry:issuer:webhookId:conversionWindow:matureOnly:steps:compareTo:confidenceLevel:contactable:hasPurchased:firstSeenAfter:firstSeenBefore:lastSeenAfter:lastSeenBefore:firstSeenWithinDays:lastSeenWithinDays:known:hasEmail:hasPhone:ltvGt:ltvGte:ltvLt:ltvLte:aovGt:aovGte:aovLt:aovLte:purchaseCountGt:purchaseCountGte:purchaseCountLt:purchaseCountLte:eventCountGt:eventCountGte:eventCountLt:eventCountLte:referringAccountId:teamLeadId:activity:earningPartnerId:firstSaleAfter:firstSaleBefore:incomeSource:breakdownLimit:mode:accountIds:runnerIds:requestOptions:until:failWhen:timeout:maxBackoff:onDisconnect:)
        let calls = { () async throws in
            _ = try await resource.retrieve(metric: "metric 1/2", from: "from 1/2", to: "to 1/2")
            _ = resource.watch(metric: "metric 1/2", from: "from 1/2", to: "to 1/2")
            _ = try await resource.waitFor(metric: "metric 1/2", from: "from 1/2", to: "to 1/2", until: { _ in true })
        }
        _ = (read, watch, waitFor, calls)
    }

    @Test("stats.timeSeries.retrieve: watch and waitFor send the request retrieve sends, asking for the event stream and patches")
    func statsTimeSeriesRetrieveRequests() async throws {
        let recorder = LiveParityRecorder()
        let resource = Whop(baseURL: recorder.baseURL, token: "parity-token", urlSession: recorder.session).stats.timeSeries

        await #expect(throws: WhopSDKError.self) {
            _ = try await resource.retrieve(
                metric: "metric 1/2",
                accountId: "account_id 1/2",
                userId: "user_id 1/2",
                from: "from 1/2",
                to: "to 1/2",
                interval: RetrieveTimeSeriesRequestInterval(rawValue: "minute")!,
                breakdownBy: "breakdown_by 1/2",
                convertTo: "convert_to 1/2",
                currency: "currency 1/2",
                timeZone: "time_zone 1/2",
                paymentMethod: "payment_method 1/2",
                cardNetwork: "card_network 1/2",
                disputeReason: "dispute_reason 1/2",
                source: "source 1/2",
                hostname: "hostname 1/2",
                page: "page 1/2",
                deviceType: "device_type 1/2",
                countryCode: "country_code 1/2",
                eventName: "event_name 1/2",
                eventType: RetrieveTimeSeriesRequestEventType(rawValue: "page_view")!,
                customName: "custom_name 1/2",
                segment: "segment 1/2",
                category: "category 1/2",
                merchant: "merchant 1/2",
                feeType: "fee_type 1/2",
                product: "product 1/2",
                status: "status 1/2",
                accessLevel: "access_level 1/2",
                mostRecentAction: "most_recent_action 1/2",
                referredUserId: "referred_user_id 1/2",
                adCampaignIds: ["ad_campaign_ids 1/2", "ad_campaign_ids 2/2"],
                adGroupIds: ["ad_group_ids 1/2", "ad_group_ids 2/2"],
                adIds: ["ad_ids 1/2", "ad_ids 2/2"],
                snapshotWindow: RetrieveTimeSeriesRequestSnapshotWindow(rawValue: "7d")!,
                event: "event 1/2",
                businessType: "business_type 1/2",
                industryType: "industry_type 1/2",
                productCategory: "product_category 1/2",
                accountCountry: "account_country 1/2",
                issuer: "issuer 1/2",
                webhookId: "webhook_id 1/2",
                conversionWindow: "conversion_window 1/2",
                matureOnly: true,
                compareTo: "compare_to 1/2",
                confidenceLevel: 1.5,
                contactable: true,
                hasPurchased: true,
                firstSeenAfter: Date(timeIntervalSince1970: 1795350600),
                firstSeenBefore: Date(timeIntervalSince1970: 1795350600),
                lastSeenAfter: Date(timeIntervalSince1970: 1795350600),
                lastSeenBefore: Date(timeIntervalSince1970: 1795350600),
                firstSeenWithinDays: 7,
                lastSeenWithinDays: 7,
                known: true,
                hasEmail: true,
                hasPhone: true,
                ltvGt: 1.5,
                ltvGte: 1.5,
                ltvLt: 1.5,
                ltvLte: 1.5,
                aovGt: 1.5,
                aovGte: 1.5,
                aovLt: 1.5,
                aovLte: 1.5,
                purchaseCountGt: 1.5,
                purchaseCountGte: 1.5,
                purchaseCountLt: 1.5,
                purchaseCountLte: 1.5,
                eventCountGt: 1.5,
                eventCountGte: 1.5,
                eventCountLt: 1.5,
                eventCountLte: 1.5,
                referringAccountId: "referring_account_id 1/2",
                teamLeadId: "team_lead_id 1/2",
                activity: RetrieveTimeSeriesRequestActivity(rawValue: "all")!,
                earningPartnerId: "earning_partner_id 1/2",
                firstSaleAfter: "first_sale_after 1/2",
                firstSaleBefore: "first_sale_before 1/2",
                incomeSource: "income_source 1/2",
                breakdownLimit: 7,
                mode: RetrieveTimeSeriesRequestMode(rawValue: "global")!,
                accountIds: ["account_ids 1/2", "account_ids 2/2"],
                runnerIds: ["runner_ids 1/2", "runner_ids 2/2"],
                requestOptions: LiveParityRecorder.requestOptions
            )
        }
        await #expect(throws: WhopSDKError.self) {
            for try await _ in resource.watch(
                metric: "metric 1/2",
                accountId: "account_id 1/2",
                userId: "user_id 1/2",
                from: "from 1/2",
                to: "to 1/2",
                interval: RetrieveTimeSeriesRequestInterval(rawValue: "minute")!,
                breakdownBy: "breakdown_by 1/2",
                convertTo: "convert_to 1/2",
                currency: "currency 1/2",
                timeZone: "time_zone 1/2",
                paymentMethod: "payment_method 1/2",
                cardNetwork: "card_network 1/2",
                disputeReason: "dispute_reason 1/2",
                source: "source 1/2",
                hostname: "hostname 1/2",
                page: "page 1/2",
                deviceType: "device_type 1/2",
                countryCode: "country_code 1/2",
                eventName: "event_name 1/2",
                eventType: RetrieveTimeSeriesRequestEventType(rawValue: "page_view")!,
                customName: "custom_name 1/2",
                segment: "segment 1/2",
                category: "category 1/2",
                merchant: "merchant 1/2",
                feeType: "fee_type 1/2",
                product: "product 1/2",
                status: "status 1/2",
                accessLevel: "access_level 1/2",
                mostRecentAction: "most_recent_action 1/2",
                referredUserId: "referred_user_id 1/2",
                adCampaignIds: ["ad_campaign_ids 1/2", "ad_campaign_ids 2/2"],
                adGroupIds: ["ad_group_ids 1/2", "ad_group_ids 2/2"],
                adIds: ["ad_ids 1/2", "ad_ids 2/2"],
                snapshotWindow: RetrieveTimeSeriesRequestSnapshotWindow(rawValue: "7d")!,
                event: "event 1/2",
                businessType: "business_type 1/2",
                industryType: "industry_type 1/2",
                productCategory: "product_category 1/2",
                accountCountry: "account_country 1/2",
                issuer: "issuer 1/2",
                webhookId: "webhook_id 1/2",
                conversionWindow: "conversion_window 1/2",
                matureOnly: true,
                compareTo: "compare_to 1/2",
                confidenceLevel: 1.5,
                contactable: true,
                hasPurchased: true,
                firstSeenAfter: Date(timeIntervalSince1970: 1795350600),
                firstSeenBefore: Date(timeIntervalSince1970: 1795350600),
                lastSeenAfter: Date(timeIntervalSince1970: 1795350600),
                lastSeenBefore: Date(timeIntervalSince1970: 1795350600),
                firstSeenWithinDays: 7,
                lastSeenWithinDays: 7,
                known: true,
                hasEmail: true,
                hasPhone: true,
                ltvGt: 1.5,
                ltvGte: 1.5,
                ltvLt: 1.5,
                ltvLte: 1.5,
                aovGt: 1.5,
                aovGte: 1.5,
                aovLt: 1.5,
                aovLte: 1.5,
                purchaseCountGt: 1.5,
                purchaseCountGte: 1.5,
                purchaseCountLt: 1.5,
                purchaseCountLte: 1.5,
                eventCountGt: 1.5,
                eventCountGte: 1.5,
                eventCountLt: 1.5,
                eventCountLte: 1.5,
                referringAccountId: "referring_account_id 1/2",
                teamLeadId: "team_lead_id 1/2",
                activity: RetrieveTimeSeriesRequestActivity(rawValue: "all")!,
                earningPartnerId: "earning_partner_id 1/2",
                firstSaleAfter: "first_sale_after 1/2",
                firstSaleBefore: "first_sale_before 1/2",
                incomeSource: "income_source 1/2",
                breakdownLimit: 7,
                mode: RetrieveTimeSeriesRequestMode(rawValue: "global")!,
                accountIds: ["account_ids 1/2", "account_ids 2/2"],
                runnerIds: ["runner_ids 1/2", "runner_ids 2/2"],
                requestOptions: LiveParityRecorder.requestOptions
            ) {}
        }
        await #expect(throws: WhopSDKError.self) {
            _ = try await resource.waitFor(
                metric: "metric 1/2",
                accountId: "account_id 1/2",
                userId: "user_id 1/2",
                from: "from 1/2",
                to: "to 1/2",
                interval: RetrieveTimeSeriesRequestInterval(rawValue: "minute")!,
                breakdownBy: "breakdown_by 1/2",
                convertTo: "convert_to 1/2",
                currency: "currency 1/2",
                timeZone: "time_zone 1/2",
                paymentMethod: "payment_method 1/2",
                cardNetwork: "card_network 1/2",
                disputeReason: "dispute_reason 1/2",
                source: "source 1/2",
                hostname: "hostname 1/2",
                page: "page 1/2",
                deviceType: "device_type 1/2",
                countryCode: "country_code 1/2",
                eventName: "event_name 1/2",
                eventType: RetrieveTimeSeriesRequestEventType(rawValue: "page_view")!,
                customName: "custom_name 1/2",
                segment: "segment 1/2",
                category: "category 1/2",
                merchant: "merchant 1/2",
                feeType: "fee_type 1/2",
                product: "product 1/2",
                status: "status 1/2",
                accessLevel: "access_level 1/2",
                mostRecentAction: "most_recent_action 1/2",
                referredUserId: "referred_user_id 1/2",
                adCampaignIds: ["ad_campaign_ids 1/2", "ad_campaign_ids 2/2"],
                adGroupIds: ["ad_group_ids 1/2", "ad_group_ids 2/2"],
                adIds: ["ad_ids 1/2", "ad_ids 2/2"],
                snapshotWindow: RetrieveTimeSeriesRequestSnapshotWindow(rawValue: "7d")!,
                event: "event 1/2",
                businessType: "business_type 1/2",
                industryType: "industry_type 1/2",
                productCategory: "product_category 1/2",
                accountCountry: "account_country 1/2",
                issuer: "issuer 1/2",
                webhookId: "webhook_id 1/2",
                conversionWindow: "conversion_window 1/2",
                matureOnly: true,
                compareTo: "compare_to 1/2",
                confidenceLevel: 1.5,
                contactable: true,
                hasPurchased: true,
                firstSeenAfter: Date(timeIntervalSince1970: 1795350600),
                firstSeenBefore: Date(timeIntervalSince1970: 1795350600),
                lastSeenAfter: Date(timeIntervalSince1970: 1795350600),
                lastSeenBefore: Date(timeIntervalSince1970: 1795350600),
                firstSeenWithinDays: 7,
                lastSeenWithinDays: 7,
                known: true,
                hasEmail: true,
                hasPhone: true,
                ltvGt: 1.5,
                ltvGte: 1.5,
                ltvLt: 1.5,
                ltvLte: 1.5,
                aovGt: 1.5,
                aovGte: 1.5,
                aovLt: 1.5,
                aovLte: 1.5,
                purchaseCountGt: 1.5,
                purchaseCountGte: 1.5,
                purchaseCountLt: 1.5,
                purchaseCountLte: 1.5,
                eventCountGt: 1.5,
                eventCountGte: 1.5,
                eventCountLt: 1.5,
                eventCountLte: 1.5,
                referringAccountId: "referring_account_id 1/2",
                teamLeadId: "team_lead_id 1/2",
                activity: RetrieveTimeSeriesRequestActivity(rawValue: "all")!,
                earningPartnerId: "earning_partner_id 1/2",
                firstSaleAfter: "first_sale_after 1/2",
                firstSaleBefore: "first_sale_before 1/2",
                incomeSource: "income_source 1/2",
                breakdownLimit: 7,
                mode: RetrieveTimeSeriesRequestMode(rawValue: "global")!,
                accountIds: ["account_ids 1/2", "account_ids 2/2"],
                runnerIds: ["runner_ids 1/2", "runner_ids 2/2"],
                requestOptions: LiveParityRecorder.requestOptions,
                until: { _ in true }
            )
        }

        try recorder.expectStreamedTheRead(times: 2)
    }
}

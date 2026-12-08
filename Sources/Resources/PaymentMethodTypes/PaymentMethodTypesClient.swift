import Foundation

public final class PaymentMethodTypesClient: Sendable {
    private let httpClient: HTTPClient

    init(config: ClientConfig) {
        self.httpClient = HTTPClient(config: config)
    }

    /// Returns whether the account can collect in-person payments with Tap to Pay on the named platform. `status` is `active` when the account can collect, and `needs_onboarding` when it is eligible but not enabled yet. It is `pending` while Whop enables card payments on the account, and `unsupported` otherwise. Tap to Pay is offered in different countries on each platform.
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
    ///     _ = try await client.paymentMethodTypes.retrieveCardPresentOnboarding(platform: .ios)
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter accountId: The account (`biz_`) to answer for. Defaults to the caller's own account.
    /// - Parameter platform: The Tap to Pay platform to answer for.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func retrieveCardPresentOnboarding(accountId: String? = nil, platform: RetrieveCardPresentOnboardingPaymentMethodTypesRequestPlatform, requestOptions: RequestOptions? = nil) async throws -> CardPresentOnboarding {
        return try await httpClient.performRequest(
            method: .get,
            path: "/payment_method_types/card_present/onboarding",
            queryParams: [
                "account_id": accountId.map { .string($0) }, 
                "platform": .string(platform.rawValue)
            ],
            requestOptions: requestOptions,
            responseType: CardPresentOnboarding.self
        )
    }

    /// Deprecated. Set `card_present_enabled` to `true` with `PATCH /accounts/{account_id}/preferences` instead. Requests in-person payments with Tap to Pay for the account, and returns the onboarding state. Whop checks the payment account that the account collects on before it records the request. When the account is eligible, the request enables Tap to Pay, so the returned state moves past `needs_onboarding`. A repeated request returns the current state. Requires the `payout:account:update` scope, because the request changes how the account takes money. A retry with the same `Idempotency-Key` returns the first response, including a refusal. After you fix the cause of a refusal, send the request again with a new key.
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
    ///     _ = try await client.paymentMethodTypes.requestCardPresentOnboarding(request: .init(platform: .ios))
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func requestCardPresentOnboarding(request: Requests.RequestCardPresentOnboardingPaymentMethodTypesRequest, requestOptions: RequestOptions? = nil) async throws -> CardPresentOnboarding {
        return try await httpClient.performRequest(
            method: .post,
            path: "/payment_method_types/card_present/onboarding",
            body: request,
            requestOptions: requestOptions,
            responseType: CardPresentOnboarding.self
        )
    }

    /// Creates the short-lived credentials a device needs to collect in-person payments for the account. The credentials let a device collect payments for the account, so the caller must hold `payment:charge` on it. Create a new session for each reader connection.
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
    ///     _ = try await client.paymentMethodTypes.createCardPresentSession(request: .init(
    ///         accountId: "biz_xxxxxxxxxxxxxx",
    ///         platform: .ios
    ///     ))
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func createCardPresentSession(request: Requests.CreateCardPresentSessionPaymentMethodTypesRequest, requestOptions: RequestOptions? = nil) async throws -> CreateCardPresentSessionPaymentMethodTypesResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/payment_method_types/card_present/session",
            body: request,
            requestOptions: requestOptions,
            responseType: CreateCardPresentSessionPaymentMethodTypesResponse.self
        )
    }
}
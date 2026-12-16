import Foundation

public final class PaypalLinkSessionsClient: Sendable {
    private let httpClient: HTTPClient

    init(config: ClientConfig) {
        self.httpClient = HTTPClient(config: config)
    }

    /// Starts a Log in with PayPal session so PayPal itself can confirm the account holder owns a verified PayPal account. Send the holder to `authorize_url`. After they log in, PayPal returns them to Whop, and Whop redirects the browser to your `return_url`. The redirect adds a `paypal_link_token` query parameter to pass to `POST /payouts/methods`. If the login fails or is canceled, `return_url` receives an `error` query parameter (`paypal_login_canceled` or `paypal_login_failed`) instead. The payout method sends funds to the confirmed PayPal email address. Personal balances always require a name match. For business accounts, set `name_match` to require a match for the session. Omitting `name_match` skips the name check.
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
    ///     _ = try await client.payouts.paypalLinkSessions.create(request: .init(
    ///         returnUrl: "https://example.com/settings/payouts",
    ///         supportedPayoutMethodId: "podst_xxxxxxxxxxxxxx"
    ///     ))
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func create(request: Requests.CreatePaypalLinkSessionsRequest, requestOptions: RequestOptions? = nil) async throws -> CreatePaypalLinkSessionsResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/payouts/paypal_link_sessions",
            body: request,
            requestOptions: requestOptions,
            responseType: CreatePaypalLinkSessionsResponse.self
        )
    }
}
import Foundation

public final class DirectClient: Sendable {
    private let httpClient: HTTPClient

    init(config: ClientConfig) {
        self.httpClient = HTTPClient(config: config)
    }

    /// Charges a buyer for a variant from card details you hold yourself, for integrators whose own systems are PCI compliant. Card details are accepted only on the vault host, which tokenizes the card before it reaches Whop; the official SDKs route this operation there, and raw card details sent to the regular host are refused. Collection runs in the background, so the response is the payment as created, not its outcome: poll Retrieve payment status for how far it has got and what the buyer must still do, such as 3D Secure.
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
    ///     _ = try await client.payments.direct.create(request: .init(
    ///         accountId: "biz_xxxxxxxxxxxxxx",
    ///         billingDetails: CreateDirectRequestBillingDetails(
    ///             address: CreateDirectRequestBillingDetailsAddress(
    ///                 country: "US",
    ///                 postalCode: "94105"
    ///             ),
    ///             email: "dana@shinetime.example",
    ///             name: "Dana Whitfield"
    ///         ),
    ///         paymentMethod: CreateDirectRequestPaymentMethod(
    ///             type: .card
    ///         )
    ///     ))
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func create(request: Requests.CreateDirectRequest, requestOptions: RequestOptions? = nil) async throws -> Payment {
        return try await httpClient.performRequest(
            method: .post,
            server: .vault,
            path: "/payments/direct",
            body: request,
            requestOptions: requestOptions,
            responseType: Payment.self
        )
    }
}
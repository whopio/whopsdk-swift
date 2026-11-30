import Foundation

public final class SetupIntentsDirectClient: Sendable {
    private let httpClient: HTTPClient

    init(config: ClientConfig) {
        self.httpClient = HTTPClient(config: config)
    }

    /// Saves a card for later charges from card details you hold yourself, for integrators whose own systems are PCI compliant. Send this operation to the vault host, which tokenizes the card before it reaches Whop; the official SDKs route it there, and raw card details sent to the regular host are refused. The setup runs in the background: poll Retrieve setup status for its outcome and for anything the buyer must still do, such as 3D Secure. Once it succeeds, the saved payment method arrives on the `setup_intent.succeeded` webhook and in List payment methods for the member.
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
    ///     _ = try await client.setupIntents.direct.create(request: .init(
    ///         accountId: "biz_xxxxxxxxxxxxxx",
    ///         billingDetails: CreateDirectRequestBillingDetailsType(
    ///             address: CreateDirectRequestBillingDetailsAddressType(
    ///                 country: "US",
    ///                 postalCode: "94105"
    ///             ),
    ///             email: "dana@shinetime.example",
    ///             name: "Dana Whitfield"
    ///         ),
    ///         paymentMethod: CreateDirectRequestPaymentMethodModel(
    ///             type: .card
    ///         )
    ///     ))
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func create(request: Requests.CreateDirectRequestType, requestOptions: RequestOptions? = nil) async throws -> SetupIntent {
        return try await httpClient.performRequest(
            method: .post,
            server: .vault,
            path: "/setup_intents/direct",
            body: request,
            requestOptions: requestOptions,
            responseType: SetupIntent.self
        )
    }
}
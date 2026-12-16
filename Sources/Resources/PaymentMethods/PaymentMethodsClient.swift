import Foundation

public final class PaymentMethodsClient: Sendable {
    private let httpClient: HTTPClient

    init(config: ClientConfig) {
        self.httpClient = HTTPClient(config: config)
    }

    /// Lists saved payment methods, newest first. Pass `member_id` for a member's wallet, or `account_id` for the account's own wallet. Pass neither to list your own saved payment methods.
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
    ///     _ = try await client.paymentMethods.list()
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter memberId: The member whose wallet to list, prefixed `mber_`. Provide this or `account_id`, not both.
    /// - Parameter accountId: The account whose own wallet to list, prefixed `biz_`. Provide this or `member_id`, not both.
    /// - Parameter createdBefore: Only payment methods saved before this ISO 8601 timestamp.
    /// - Parameter createdAfter: Only payment methods saved after this ISO 8601 timestamp.
    /// - Parameter futureUsage: Only payment methods that can be charged this way. `on_session` leaves out saved Apple Pay and Google Pay cards. They cannot be charged again while the buyer is present. `off_session` keeps every saved payment method.
    /// - Parameter paymentMethodTypes: Only payment methods of these types. Pass the eligible `type` values from the payment method types catalogue, so the list holds only methods the purchase can take.
    /// - Parameter cardBrands: Only cards on these networks, such as the networks the seller accepts. Payment methods that are not cards are not filtered.
    /// - Parameter cardFundingTypes: Only cards funded this way. A card with an unknown funding type is left out. Payment methods that are not cards are not filtered.
    /// - Parameter hasPayerDocument: Filter cards by whether they have the payer identity document that their payment provider requires. Payment methods that are not cards are not filtered.
    /// - Parameter billingAddressLevel: Only cards whose saved billing address meets this level. Pass the `billing_address_collection` of the checkout session. `minimal` needs a country, and a postal code if the country uses postal codes. `full` also needs the complete address for that country. In a country where cards need no full billing address, `full` is the same as `minimal`. `none` keeps every card. Payment methods that are not cards are not filtered.
    /// - Parameter expired: Filter by expiry. Only a card can expire. `false` keeps every payment method that is not past its expiration month, and `true` returns only expired cards.
    /// - Parameter broken: Filter by whether the saved payment method can no longer be charged, such as a vault entry that its provider closed.
    /// - Parameter order: The field to sort by.
    /// - Parameter direction: The sort direction.
    /// - Parameter first: Number of results to return from the start of the range.
    /// - Parameter after: Return results after this cursor. Use `page_info.end_cursor` from the previous response to fetch the next page.
    /// - Parameter last: Number of results to return from the end of the range.
    /// - Parameter before: Return results before this cursor. Use `page_info.start_cursor` from the previous response to fetch the previous page.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func list(memberId: String? = nil, accountId: String? = nil, createdBefore: Date? = nil, createdAfter: Date? = nil, futureUsage: ListPaymentMethodsRequestFutureUsage? = nil, paymentMethodTypes: [PaymentMethodTypes]? = nil, cardBrands: [CardBrands]? = nil, cardFundingTypes: [CardFundingTypes]? = nil, hasPayerDocument: Bool? = nil, billingAddressLevel: ListPaymentMethodsRequestBillingAddressLevel? = nil, expired: Bool? = nil, broken: Bool? = nil, order: ListPaymentMethodsRequestOrder? = nil, direction: ListPaymentMethodsRequestDirection? = nil, first: Int? = nil, after: String? = nil, last: Int? = nil, before: String? = nil, requestOptions: RequestOptions? = nil) async throws -> ListPaymentMethodsResponse {
        return try await httpClient.performRequest(
            method: .get,
            path: "/payment_methods",
            queryParams: [
                "member_id": memberId.map { .string($0) }, 
                "account_id": accountId.map { .string($0) }, 
                "created_before": createdBefore.map { .date($0) }, 
                "created_after": createdAfter.map { .date($0) }, 
                "future_usage": futureUsage.map { .string($0.rawValue) }, 
                "payment_method_types": paymentMethodTypes.map { .unknown($0) }, 
                "card_brands": cardBrands.map { .unknown($0) }, 
                "card_funding_types": cardFundingTypes.map { .unknown($0) }, 
                "has_payer_document": hasPayerDocument.map { .bool($0) }, 
                "billing_address_level": billingAddressLevel.map { .string($0.rawValue) }, 
                "expired": expired.map { .bool($0) }, 
                "broken": broken.map { .bool($0) }, 
                "order": order.map { .string($0.rawValue) }, 
                "direction": direction.map { .string($0.rawValue) }, 
                "first": first.map { .int($0) }, 
                "after": after.map { .string($0) }, 
                "last": last.map { .int($0) }, 
                "before": before.map { .string($0) }
            ],
            requestOptions: requestOptions,
            responseType: ListPaymentMethodsResponse.self
        )
    }

    /// Retrieves a saved payment method. Pass `member_id` or `account_id` to look in that wallet. Pass neither to look in your own saved payment methods.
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
    ///     _ = try await client.paymentMethods.retrieve(id: "id")
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter id: The ID of the payment method, prefixed `payt_`.
    /// - Parameter memberId: The member whose wallet holds the payment method, prefixed `mber_`. Provide this or `account_id`, not both.
    /// - Parameter accountId: The account whose own wallet holds the payment method, prefixed `biz_`. Provide this or `member_id`, not both.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func retrieve(id: String, memberId: String? = nil, accountId: String? = nil, requestOptions: RequestOptions? = nil) async throws -> PaymentMethod {
        return try await httpClient.performRequest(
            method: .get,
            path: "/payment_methods/\(id)",
            queryParams: [
                "member_id": memberId.map { .string($0) }, 
                "account_id": accountId.map { .string($0) }
            ],
            requestOptions: requestOptions,
            responseType: PaymentMethod.self
        )
    }

    /// Deletes a saved payment method. Pass `member_id` to remove it from that member's wallet. Pass nothing to delete one of your own. A payment method on an active subscription cannot be deleted.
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
    ///     _ = try await client.paymentMethods.deletePaymentMethod(id: "id")
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter id: The ID of the payment method, prefixed `payt_`.
    /// - Parameter memberId: The member whose wallet to remove the payment method from, prefixed `mber_`.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func deletePaymentMethod(id: String, memberId: String? = nil, requestOptions: RequestOptions? = nil) async throws -> DeletePaymentMethodResponse {
        return try await httpClient.performRequest(
            method: .delete,
            path: "/payment_methods/\(id)",
            queryParams: [
                "member_id": memberId.map { .string($0) }
            ],
            requestOptions: requestOptions,
            responseType: DeletePaymentMethodResponse.self
        )
    }
}
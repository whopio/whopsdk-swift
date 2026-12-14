import Foundation

public final class ShipmentsClient: Sendable {
    private let httpClient: HTTPClient

    init(config: ClientConfig) {
        self.httpClient = HTTPClient(config: config)
    }

    /// Lists an account's shipments. With `user_id` set to `me`, lists the shipments of the payments the authenticated user made instead.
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
    ///     _ = try await client.shipments.list(
    ///         paymentId: [
    ///             "pay_xxxxxxxxxxxxxx"
    ///         ],
    ///         membershipId: "mem_xxxxxxxxxxxxxx",
    ///         userId: "me"
    ///     )
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter accountId: The account to list shipments for. Defaults to the acting account. With `user_id`, only the user's shipments from this account.
    /// - Parameter status: Filter to shipments with this delivery status.
    /// - Parameter paymentId: Only shipments fulfilling these payments, each prefixed `pay_`. Repeat the parameter to pass several, up to 100 per request — one paginated list covers all of them.
    /// - Parameter membershipId: Only shipments for this membership's order, prefixed `mem_`.
    /// - Parameter userId: `me` lists the shipments of the payments the authenticated user made, across all accounts, and needs a user credential. A user ID, prefixed `user_`, narrows the account's shipments to that buyer's payments.
    /// - Parameter createdBefore: Return shipments created before this ISO 8601 timestamp.
    /// - Parameter createdAfter: Return shipments created after this ISO 8601 timestamp.
    /// - Parameter order: The field to sort by.
    /// - Parameter direction: The sort direction.
    /// - Parameter first: Number of results to return from the start of the range.
    /// - Parameter after: Return results after this cursor. Use `page_info.end_cursor` from the previous response to fetch the next page.
    /// - Parameter last: Number of results to return from the end of the range.
    /// - Parameter before: Return results before this cursor. Use `page_info.start_cursor` from the previous response to fetch the previous page.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func list(accountId: String? = nil, status: ListShipmentsRequestStatus? = nil, paymentId: [String]? = nil, membershipId: String? = nil, userId: String? = nil, createdBefore: String? = nil, createdAfter: String? = nil, order: ListShipmentsRequestOrder? = nil, direction: ListShipmentsRequestDirection? = nil, first: Int? = nil, after: String? = nil, last: Int? = nil, before: String? = nil, requestOptions: RequestOptions? = nil) async throws -> ListShipmentsResponse {
        return try await httpClient.performRequest(
            method: .get,
            path: "/shipments",
            queryParams: [
                "account_id": accountId.map { .string($0) }, 
                "status": status.map { .string($0.rawValue) }, 
                "payment_id": paymentId.map { .stringArray($0) }, 
                "membership_id": membershipId.map { .string($0) }, 
                "user_id": userId.map { .string($0) }, 
                "created_before": createdBefore.map { .string($0) }, 
                "created_after": createdAfter.map { .string($0) }, 
                "order": order.map { .string($0.rawValue) }, 
                "direction": direction.map { .string($0.rawValue) }, 
                "first": first.map { .int($0) }, 
                "after": after.map { .string($0) }, 
                "last": last.map { .int($0) }, 
                "before": before.map { .string($0) }
            ],
            requestOptions: requestOptions,
            responseType: ListShipmentsResponse.self
        )
    }

    /// Creates a shipment with an external tracking number or a Whop label. For a Whop label, pass `label.rate_id` and the same lines you quoted. Use `label.variant_id` and `label.seller_account_id` for the payment element. Create the checkout session with `label.checkout_configuration_id` to link the payment to this shipment. An unpaid shipment expires after an hour. The box carries the named lines, such as part of an order, or a checkout and its add-ons. All lines must be on paid payments of one order: one membership, or one payment without a membership. The shipment lists each payment it carries in `payment_ids`. When the account already has a box with this tracking number on the same order, the lines join that shipment. For a line that shipment already carries, a request without `quantity` adds the units left to ship. A request with `quantity` leaves that line as it is, so a repeated request changes nothing. To change a line's units, update the shipment. Otherwise each call creates a new shipment and never replaces tracking. One tracking number can cover up to 50 orders. A line item whose `id` is `null` can't be shipped.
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
    ///     _ = try await client.shipments.create(request: .init(
    ///         label: CreateShipmentsRequestLabel(
    ///
    ///         ),
    ///         lineItems: [
    ///             CreateShipmentsRequestLineItemsItem(
    ///                 lineItemId: "li_xxxxxxxxxxxxxx"
    ///             )
    ///         ]
    ///     ))
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func create(request: Requests.CreateShipmentsRequest, requestOptions: RequestOptions? = nil) async throws -> Shipment {
        return try await httpClient.performRequest(
            method: .post,
            path: "/shipments",
            body: request,
            requestOptions: requestOptions,
            responseType: Shipment.self
        )
    }

    /// Finds the delivery for a purchase from an account with customer tracking turned on, using exactly one order or tracking number plus the buyer's current receipt email. No authentication is required and no sign-in or session is created. Email matching ignores case and surrounding whitespace, but dots and +tags must match. Every miss returns the same 404: an unknown account, tracking turned off, a wrong number or email, an unpaid order or a purchase with nothing to ship. `shipment` is `null` while a paid physical purchase has no tracking yet, unless it has been fully refunded. Limited to 10 attempts per hour per order or tracking number within the account, and 30 attempts per five minutes per client IP and per email within the account. Responses are never cached or replayed with Idempotency-Key.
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
    ///     _ = try await client.shipments.lookup(request: .init(
    ///         accountId: "biz_xxxxxxxxxxxxxx",
    ///         email: "marcus@shinetime.example"
    ///     ))
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func lookup(request: Requests.LookupShipmentsRequest, requestOptions: RequestOptions? = nil) async throws -> ShipmentLookup {
        return try await httpClient.performRequest(
            method: .post,
            path: "/shipments/lookup",
            body: request,
            requestOptions: requestOptions,
            responseType: ShipmentLookup.self
        )
    }

    /// Quotes rates to the shipping address without reserving items or charging for a label. Pass either `line_items` or `shipment_id`. Pass the selected `id` as `label.rate_id` to create or update the shipment within 30 minutes.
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
    ///     _ = try await client.shipments.createQuote(request: .init(
    ///         parcel: CreateQuoteShipmentsRequestParcel(
    ///             dimensionUnit: .in,
    ///             height: 4,
    ///             length: 6,
    ///             weight: 16,
    ///             weightUnit: .oz,
    ///             width: 6
    ///         ),
    ///         shipFrom: CreateQuoteShipmentsRequestShipFrom(
    ///             city: "San Francisco",
    ///             country: .us,
    ///             line1: "1 Market St",
    ///             name: "Shop",
    ///             postalCode: "94105",
    ///             state: "CA"
    ///         )
    ///     ))
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func createQuote(request: Requests.CreateQuoteShipmentsRequest, requestOptions: RequestOptions? = nil) async throws -> CreateQuoteShipmentsResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/shipments/quotes",
            body: request,
            requestOptions: requestOptions,
            responseType: CreateQuoteShipmentsResponse.self
        )
    }

    /// Retrieves a shipment by its ID, or by the ID of the payment it fulfills.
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
    ///     _ = try await client.shipments.retrieve(id: "id")
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter id: The shipment id (`ship_`), or the payment id (`pay_`) it fulfills.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func retrieve(id: String, requestOptions: RequestOptions? = nil) async throws -> Shipment {
        return try await httpClient.performRequest(
            method: .get,
            path: "/shipments/\(id)",
            requestOptions: requestOptions,
            responseType: Shipment.self
        )
    }

    /// Updates a shipment's label or contents. Pass `label.rate_id` from a quote for this shipment to request a Whop label. A new rate replaces any unpaid checkout. If the checkout expires, the previous external label returns. Update the contents separately before requesting a quote. A new tracking number re-tracks the shipment with the carrier. It is refused when another shipment of the same order already has that number. One tracking number can cover up to 50 orders. Pass `line_items` to replace what the box carries.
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
    ///     _ = try await client.shipments.update(
    ///         id: "id",
    ///         request: .init()
    ///     )
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter id: The shipment id (`ship_`), or the payment id (`pay_`) it fulfills.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func update(id: String, request: Requests.UpdateShipmentsRequest, requestOptions: RequestOptions? = nil) async throws -> Shipment {
        return try await httpClient.performRequest(
            method: .patch,
            path: "/shipments/\(id)",
            body: request,
            requestOptions: requestOptions,
            responseType: Shipment.self
        )
    }

    /// Voids a purchased label that the carrier has not scanned yet. The label's payment is refunded and the shipment is cancelled and removed. Needs the same permission as buying the label.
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
    ///     _ = try await client.shipments.voidLabel(id: "id")
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter id: The shipment id (`ship_`).
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func voidLabel(id: String, requestOptions: RequestOptions? = nil) async throws -> Shipment {
        return try await httpClient.performRequest(
            method: .post,
            path: "/shipments/\(id)/void_label",
            requestOptions: requestOptions,
            responseType: Shipment.self
        )
    }
}
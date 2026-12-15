import Foundation

extension Requests {
    public struct UpdatePaymentsRequest: Codable, Hashable, Sendable {
        /// The payment's line items. Send every line already on the payment back by `id`. On a paid payment that isn't `card_present`, `variant_id` moves a line to another variant of the same product. The payment must have a `shipping_address`. Lines can change only in the 30 minutes after the membership's first paid payment, or after this payment when it has no membership. The new variant must be one-time. It must have the same `initial_price`, `currency`, `application_fee_amount`, `tax_type` and `expiration_days` as the line's variant. When the payment has a promo code, the promo code must apply to both variants or to neither of them. The line keeps the amounts it was charged. The new variant gives up stock for the line's quantity, and the old variant gets that stock back. The membership's items move to the new variant too. A paid payment can't add or remove lines. A paid payment with a refund, a dispute or a shipment can't change its lines. A `card_present` payment taken in the US in USD adds lines with `variant` after the card is read. On an open payment, update within 30 seconds of the card read, before the reader confirms it. On a `capture: false` payment, update before you capture it for the new `total`. Added lines can be kept by `id`, added with `variant`, or removed by leaving them out. Added lines aren't taxed.
        public let lineItems: [UpdatePaymentsRequestLineItemsItem]?
        /// Changes to the payment's own key-value data, merged key by key: a value sets the key and null removes it. Keys left out are unchanged. At most 50 keys, with keys up to 100 characters and text values up to 500. Keys Whop manages are refused.
        public let metadata: [String: Nullable<UpdatePaymentsRequestMetadataValue>]?
        /// Where the buyer continues after completing an off-site step. An absolute https URL without credentials, at most 2,048 characters. Only for payments created with a `confirmation_token`, and only until the buyer has returned. Omit it to leave it unchanged.
        public let returnUrl: String?
        /// The complete new shipping address. It replaces the current address as a whole and is never merged with it. Send every field the address should have, including the ones that are not changing. Any field you leave out is cleared: sending only `city` leaves an address with nothing but a city. Pass null to remove the address, or omit `shipping_address` to leave it unchanged. It cannot change once a shipment exists for the payment. It can change only in the 30 minutes after the membership's first paid payment, or after this payment when it has no membership.
        public let shippingAddress: Nullable<UpdatePaymentsRequestShippingAddress>?
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            lineItems: [UpdatePaymentsRequestLineItemsItem]? = nil,
            metadata: [String: Nullable<UpdatePaymentsRequestMetadataValue>]? = nil,
            returnUrl: String? = nil,
            shippingAddress: Nullable<UpdatePaymentsRequestShippingAddress>? = nil,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.lineItems = lineItems
            self.metadata = metadata
            self.returnUrl = returnUrl
            self.shippingAddress = shippingAddress
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.lineItems = try container.decodeIfPresent([UpdatePaymentsRequestLineItemsItem].self, forKey: .lineItems)
            self.metadata = try container.decodeIfPresent([String: Nullable<UpdatePaymentsRequestMetadataValue>].self, forKey: .metadata)
            self.returnUrl = try container.decodeIfPresent(String.self, forKey: .returnUrl)
            self.shippingAddress = try container.decodeNullableIfPresent(UpdatePaymentsRequestShippingAddress.self, forKey: .shippingAddress)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encodeIfPresent(self.lineItems, forKey: .lineItems)
            try container.encodeIfPresent(self.metadata, forKey: .metadata)
            try container.encodeIfPresent(self.returnUrl, forKey: .returnUrl)
            try container.encodeNullableIfPresent(self.shippingAddress, forKey: .shippingAddress)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case lineItems = "line_items"
            case metadata
            case returnUrl = "return_url"
            case shippingAddress = "shipping_address"
        }
    }
}
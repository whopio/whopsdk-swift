import Foundation

extension Requests {
    public struct SendInvoicesRequest: Codable, Hashable, Sendable {
        /// When to charge the draft's `payment_method_id`, as an ISO 8601 timestamp in the future and no earlier than `send_at`. Only for a draft with a `payment_method_id` and a total above zero. Omit to charge on `due_at` if it is still ahead when the draft is sent, or right away otherwise. A scheduled send that runs after `charge_at` charges right away.
        public let chargeAt: Nullable<Date>?
        /// How the subscription this invoice starts collects each renewal. `charge_automatically` charges the payment method that paid the invoice each period: the draft's `payment_method_id`, or the one the customer pays the invoice link with. `send_invoice` issues a numbered invoice each period, due on the renewal date and emailed with its payment link to the latest invoice's `recipient_emails`, so it needs at least one recipient and isn't available for invoices billed to a business. Defaults to `charge_automatically`. Only for a draft with a recurring item. A scheduled send applies it when it fires (see `scheduled_collection_method`).
        public let collectionMethod: Nullable<SendInvoicesRequestCollectionMethod>?
        /// A note to the customer in the quote email. It is not stored. Only with `send_as` set to `quote`. Defaults to "Please review and accept this quote" when it is blank or left out.
        public let message: Nullable<String>?
        /// A fixed amount in the invoice's currency to bill as a deposit when the customer signs, such as `200` for $200.00. It must be less than the quote total. Mutually exclusive with `quote_deposit_percentage`. Only with `send_as` set to `quote`.
        public let quoteDepositAmount: Nullable<Double>?
        /// The share of the quote to bill as a deposit when the customer signs, such as `30` for 30%. The customer is then taken to pay it. Only with `send_as` set to `quote`.
        public let quoteDepositPercentage: Nullable<Double>?
        /// How to send the draft. `invoice` issues it and emails it to be paid. `quote` emails it as a quote and keeps it a draft. Defaults to `invoice`.
        public let sendAs: SendInvoicesRequestSendAs?
        /// When to send the draft, as an ISO 8601 timestamp in the future. Omit to send now.
        public let sendAt: Nullable<Date>?
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            chargeAt: Nullable<Date>? = nil,
            collectionMethod: Nullable<SendInvoicesRequestCollectionMethod>? = nil,
            message: Nullable<String>? = nil,
            quoteDepositAmount: Nullable<Double>? = nil,
            quoteDepositPercentage: Nullable<Double>? = nil,
            sendAs: SendInvoicesRequestSendAs? = nil,
            sendAt: Nullable<Date>? = nil,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.chargeAt = chargeAt
            self.collectionMethod = collectionMethod
            self.message = message
            self.quoteDepositAmount = quoteDepositAmount
            self.quoteDepositPercentage = quoteDepositPercentage
            self.sendAs = sendAs
            self.sendAt = sendAt
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.chargeAt = try container.decodeNullableIfPresent(Date.self, forKey: .chargeAt)
            self.collectionMethod = try container.decodeNullableIfPresent(SendInvoicesRequestCollectionMethod.self, forKey: .collectionMethod)
            self.message = try container.decodeNullableIfPresent(String.self, forKey: .message)
            self.quoteDepositAmount = try container.decodeNullableIfPresent(Double.self, forKey: .quoteDepositAmount)
            self.quoteDepositPercentage = try container.decodeNullableIfPresent(Double.self, forKey: .quoteDepositPercentage)
            self.sendAs = try container.decodeIfPresent(SendInvoicesRequestSendAs.self, forKey: .sendAs)
            self.sendAt = try container.decodeNullableIfPresent(Date.self, forKey: .sendAt)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encodeNullableIfPresent(self.chargeAt, forKey: .chargeAt)
            try container.encodeNullableIfPresent(self.collectionMethod, forKey: .collectionMethod)
            try container.encodeNullableIfPresent(self.message, forKey: .message)
            try container.encodeNullableIfPresent(self.quoteDepositAmount, forKey: .quoteDepositAmount)
            try container.encodeNullableIfPresent(self.quoteDepositPercentage, forKey: .quoteDepositPercentage)
            try container.encodeIfPresent(self.sendAs, forKey: .sendAs)
            try container.encodeNullableIfPresent(self.sendAt, forKey: .sendAt)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case chargeAt = "charge_at"
            case collectionMethod = "collection_method"
            case message
            case quoteDepositAmount = "quote_deposit_amount"
            case quoteDepositPercentage = "quote_deposit_percentage"
            case sendAs = "send_as"
            case sendAt = "send_at"
        }
    }
}
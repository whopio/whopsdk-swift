import Foundation

extension Requests {
    public struct CreateDirectRequestType: Codable, Hashable, Sendable {
        /// The account the card is saved for, prefixed `biz_`.
        public let accountId: String
        /// The buyer's billing details.
        public let billingDetails: CreateDirectRequestBillingDetailsType
        /// The currency the card will be charged in, as a three-letter code. Defaults to usd.
        public let currency: Nullable<String>?
        /// The member the card belongs to, prefixed `mber_`. When omitted the buyer is resolved from `billing_details.email`.
        public let memberId: Nullable<String>?
        /// Custom metadata to attach to the setup.
        public let metadata: Nullable<[String: Nullable<String>]>?
        /// The payment method to save, as the raw details the caller holds. Raw details are accepted only on the vault host, where Whop's vault tokenizes them in transit; the official SDKs route this operation there. Whop's own clients, which tokenize with the Basis Theory SDK, send the resulting token intent id to the regular host.
        public let paymentMethod: CreateDirectRequestPaymentMethodModel
        /// Where the buyer continues after completing an off-site step such as 3D Secure. An absolute https URL without credentials, at most 2,048 characters.
        public let returnUrl: Nullable<String>?
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            accountId: String,
            billingDetails: CreateDirectRequestBillingDetailsType,
            currency: Nullable<String>? = nil,
            memberId: Nullable<String>? = nil,
            metadata: Nullable<[String: Nullable<String>]>? = nil,
            paymentMethod: CreateDirectRequestPaymentMethodModel,
            returnUrl: Nullable<String>? = nil,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.accountId = accountId
            self.billingDetails = billingDetails
            self.currency = currency
            self.memberId = memberId
            self.metadata = metadata
            self.paymentMethod = paymentMethod
            self.returnUrl = returnUrl
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.accountId = try container.decode(String.self, forKey: .accountId)
            self.billingDetails = try container.decode(CreateDirectRequestBillingDetailsType.self, forKey: .billingDetails)
            self.currency = try container.decodeNullableIfPresent(String.self, forKey: .currency)
            self.memberId = try container.decodeNullableIfPresent(String.self, forKey: .memberId)
            self.metadata = try container.decodeNullableIfPresent([String: Nullable<String>].self, forKey: .metadata)
            self.paymentMethod = try container.decode(CreateDirectRequestPaymentMethodModel.self, forKey: .paymentMethod)
            self.returnUrl = try container.decodeNullableIfPresent(String.self, forKey: .returnUrl)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encode(self.accountId, forKey: .accountId)
            try container.encode(self.billingDetails, forKey: .billingDetails)
            try container.encodeNullableIfPresent(self.currency, forKey: .currency)
            try container.encodeNullableIfPresent(self.memberId, forKey: .memberId)
            try container.encodeNullableIfPresent(self.metadata, forKey: .metadata)
            try container.encode(self.paymentMethod, forKey: .paymentMethod)
            try container.encodeNullableIfPresent(self.returnUrl, forKey: .returnUrl)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case accountId = "account_id"
            case billingDetails = "billing_details"
            case currency
            case memberId = "member_id"
            case metadata
            case paymentMethod = "payment_method"
            case returnUrl = "return_url"
        }
    }
}
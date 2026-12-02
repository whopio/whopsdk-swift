import Foundation

extension Requests {
    public struct CreatePromoCodesRequest: Codable, Hashable, Sendable {
        public let accountId: String
        /// The discount. For `percentage`, a whole percent from 1 to 100 (25 means 25% off). Responses return it as a fraction, 0.25. For `flat_amount`, an amount in `base_currency` units, such as dollars (5 means $5.00).
        public let amountOff: Double
        /// Defaults to the currency of the account's country, or `usd`.
        public let baseCurrency: CreatePromoCodesRequestBaseCurrency?
        public let churnedUsersOnly: Bool?
        /// The code customers enter at checkout. Stored lowercase.
        public let code: String
        public let existingMembershipsOnly: Bool?
        public let expiresAt: Nullable<String>?
        /// Defaults to false.
        public let newUsersOnly: Bool?
        public let onePerCustomer: Bool?
        public let productId: Nullable<String>?
        /// How many billing cycles the discount applies to: 0 for every payment, 1 for the first payment only, N to cover the first N payments. Defaults to 0.
        public let promoDurationMonths: Int?
        public let promoType: CreatePromoCodesRequestPromoType
        /// How many times the code can be used. Required unless `unlimited_stock` is true.
        public let stock: Nullable<Int>?
        /// Allow unlimited uses. When false or omitted, `stock` is required.
        public let unlimitedStock: Bool?
        public let variantIds: [String]?
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            accountId: String,
            amountOff: Double,
            baseCurrency: CreatePromoCodesRequestBaseCurrency? = nil,
            churnedUsersOnly: Bool? = nil,
            code: String,
            existingMembershipsOnly: Bool? = nil,
            expiresAt: Nullable<String>? = nil,
            newUsersOnly: Bool? = nil,
            onePerCustomer: Bool? = nil,
            productId: Nullable<String>? = nil,
            promoDurationMonths: Int? = nil,
            promoType: CreatePromoCodesRequestPromoType,
            stock: Nullable<Int>? = nil,
            unlimitedStock: Bool? = nil,
            variantIds: [String]? = nil,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.accountId = accountId
            self.amountOff = amountOff
            self.baseCurrency = baseCurrency
            self.churnedUsersOnly = churnedUsersOnly
            self.code = code
            self.existingMembershipsOnly = existingMembershipsOnly
            self.expiresAt = expiresAt
            self.newUsersOnly = newUsersOnly
            self.onePerCustomer = onePerCustomer
            self.productId = productId
            self.promoDurationMonths = promoDurationMonths
            self.promoType = promoType
            self.stock = stock
            self.unlimitedStock = unlimitedStock
            self.variantIds = variantIds
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.accountId = try container.decode(String.self, forKey: .accountId)
            self.amountOff = try container.decode(Double.self, forKey: .amountOff)
            self.baseCurrency = try container.decodeIfPresent(CreatePromoCodesRequestBaseCurrency.self, forKey: .baseCurrency)
            self.churnedUsersOnly = try container.decodeIfPresent(Bool.self, forKey: .churnedUsersOnly)
            self.code = try container.decode(String.self, forKey: .code)
            self.existingMembershipsOnly = try container.decodeIfPresent(Bool.self, forKey: .existingMembershipsOnly)
            self.expiresAt = try container.decodeNullableIfPresent(String.self, forKey: .expiresAt)
            self.newUsersOnly = try container.decodeIfPresent(Bool.self, forKey: .newUsersOnly)
            self.onePerCustomer = try container.decodeIfPresent(Bool.self, forKey: .onePerCustomer)
            self.productId = try container.decodeNullableIfPresent(String.self, forKey: .productId)
            self.promoDurationMonths = try container.decodeIfPresent(Int.self, forKey: .promoDurationMonths)
            self.promoType = try container.decode(CreatePromoCodesRequestPromoType.self, forKey: .promoType)
            self.stock = try container.decodeNullableIfPresent(Int.self, forKey: .stock)
            self.unlimitedStock = try container.decodeIfPresent(Bool.self, forKey: .unlimitedStock)
            self.variantIds = try container.decodeIfPresent([String].self, forKey: .variantIds)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encode(self.accountId, forKey: .accountId)
            try container.encode(self.amountOff, forKey: .amountOff)
            try container.encodeIfPresent(self.baseCurrency, forKey: .baseCurrency)
            try container.encodeIfPresent(self.churnedUsersOnly, forKey: .churnedUsersOnly)
            try container.encode(self.code, forKey: .code)
            try container.encodeIfPresent(self.existingMembershipsOnly, forKey: .existingMembershipsOnly)
            try container.encodeNullableIfPresent(self.expiresAt, forKey: .expiresAt)
            try container.encodeIfPresent(self.newUsersOnly, forKey: .newUsersOnly)
            try container.encodeIfPresent(self.onePerCustomer, forKey: .onePerCustomer)
            try container.encodeNullableIfPresent(self.productId, forKey: .productId)
            try container.encodeIfPresent(self.promoDurationMonths, forKey: .promoDurationMonths)
            try container.encode(self.promoType, forKey: .promoType)
            try container.encodeNullableIfPresent(self.stock, forKey: .stock)
            try container.encodeIfPresent(self.unlimitedStock, forKey: .unlimitedStock)
            try container.encodeIfPresent(self.variantIds, forKey: .variantIds)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case accountId = "account_id"
            case amountOff = "amount_off"
            case baseCurrency = "base_currency"
            case churnedUsersOnly = "churned_users_only"
            case code
            case existingMembershipsOnly = "existing_memberships_only"
            case expiresAt = "expires_at"
            case newUsersOnly = "new_users_only"
            case onePerCustomer = "one_per_customer"
            case productId = "product_id"
            case promoDurationMonths = "promo_duration_months"
            case promoType = "promo_type"
            case stock
            case unlimitedStock = "unlimited_stock"
            case variantIds = "variant_ids"
        }
    }
}
import Foundation

public struct MembershipCancelDiscount: Codable, Hashable, Sendable {
    /// The code that gives the discount. Send it as `promo_code` to `apply_promo_code` to apply the discount.
    public let code: String
    /// How many upcoming payments the discount covers, starting with the next one. `null` when it covers every future payment.
    public let discountedPayments: Nullable<Int>
    /// The renewal price for each payment that the discount covers.
    public let discountedRenewalPrice: Money
    /// The discount as a percentage, rounded to a whole number. For example, `40` is 40% off. `null` for a fixed-amount discount.
    public let percentage: Nullable<Int>
    /// The promo code that gives the discount, prefixed `promo_`.
    public let promoCodeId: String
    /// The renewal price before the discount.
    public let renewalPrice: Money
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        code: String,
        discountedPayments: Nullable<Int>,
        discountedRenewalPrice: Money,
        percentage: Nullable<Int>,
        promoCodeId: String,
        renewalPrice: Money,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.code = code
        self.discountedPayments = discountedPayments
        self.discountedRenewalPrice = discountedRenewalPrice
        self.percentage = percentage
        self.promoCodeId = promoCodeId
        self.renewalPrice = renewalPrice
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.code = try container.decode(String.self, forKey: .code)
        self.discountedPayments = try container.decode(Nullable<Int>.self, forKey: .discountedPayments)
        self.discountedRenewalPrice = try container.decode(Money.self, forKey: .discountedRenewalPrice)
        self.percentage = try container.decode(Nullable<Int>.self, forKey: .percentage)
        self.promoCodeId = try container.decode(String.self, forKey: .promoCodeId)
        self.renewalPrice = try container.decode(Money.self, forKey: .renewalPrice)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.code, forKey: .code)
        try container.encode(self.discountedPayments, forKey: .discountedPayments)
        try container.encode(self.discountedRenewalPrice, forKey: .discountedRenewalPrice)
        try container.encode(self.percentage, forKey: .percentage)
        try container.encode(self.promoCodeId, forKey: .promoCodeId)
        try container.encode(self.renewalPrice, forKey: .renewalPrice)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case code
        case discountedPayments = "discounted_payments"
        case discountedRenewalPrice = "discounted_renewal_price"
        case percentage
        case promoCodeId = "promo_code_id"
        case renewalPrice = "renewal_price"
    }
}
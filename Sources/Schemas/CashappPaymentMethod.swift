import Foundation

public struct CashappPaymentMethod: Codable, Hashable, Sendable {
    /// The cashtag and Cash App ID of the buyer.
    public let cashapp: PaymentMethodCashapp
    /// When the payment method was saved, as an ISO 8601 timestamp.
    public let createdAt: String
    /// Every rendition of the icon for this payment method. A saved card has the icon of its brand, such as Visa, and not the generic card icon.
    public let icons: PaymentMethodIcons
    /// The ID of the saved payment method, prefixed `payt_`.
    public let id: String
    /// The type of payment method saved, such as `card` or `us_bank_account`.
    public let paymentMethodType: PaymentMethodTypes
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        cashapp: PaymentMethodCashapp,
        createdAt: String,
        icons: PaymentMethodIcons,
        id: String,
        paymentMethodType: PaymentMethodTypes,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.cashapp = cashapp
        self.createdAt = createdAt
        self.icons = icons
        self.id = id
        self.paymentMethodType = paymentMethodType
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.cashapp = try container.decode(PaymentMethodCashapp.self, forKey: .cashapp)
        self.createdAt = try container.decode(String.self, forKey: .createdAt)
        self.icons = try container.decode(PaymentMethodIcons.self, forKey: .icons)
        self.id = try container.decode(String.self, forKey: .id)
        self.paymentMethodType = try container.decode(PaymentMethodTypes.self, forKey: .paymentMethodType)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.cashapp, forKey: .cashapp)
        try container.encode(self.createdAt, forKey: .createdAt)
        try container.encode(self.icons, forKey: .icons)
        try container.encode(self.id, forKey: .id)
        try container.encode(self.paymentMethodType, forKey: .paymentMethodType)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case cashapp
        case createdAt = "created_at"
        case icons
        case id
        case paymentMethodType = "payment_method_type"
    }
}
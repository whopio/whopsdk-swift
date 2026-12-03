import Foundation

public struct PaymentInstrument: Codable, Hashable, Sendable {
    /// Card, Apple Pay, and Google Pay payments only: the card's network, last four, issuer identification number, issuing country, expiry, and network transaction id.
    public let card: Nullable<PaymentInstrumentCard>
    /// Crypto payments only: the on-chain transaction that the buyer sent. List responses and objects that embed a payment set only `transaction_hash`.
    public let crypto: Nullable<PaymentInstrumentCrypto>
    /// Buyer-facing instrument name — "Visa •••• 4242" when the card surfaced, else the method's own name ("Klarna").
    public let displayName: String
    /// The standard icon set: square and card shapes, each in light and dark colorways.
    public let icons: PaymentMethodIcons
    /// Installment methods only: how many payments the charge splits into. Data, not copy — compose and translate the label client-side.
    public let installmentCount: Nullable<Double>
    /// The payment method type identifier, e.g. `card`, `klarna`, `apple_pay`.
    public let paymentMethodType: String
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        card: Nullable<PaymentInstrumentCard>,
        crypto: Nullable<PaymentInstrumentCrypto>,
        displayName: String,
        icons: PaymentMethodIcons,
        installmentCount: Nullable<Double>,
        paymentMethodType: String,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.card = card
        self.crypto = crypto
        self.displayName = displayName
        self.icons = icons
        self.installmentCount = installmentCount
        self.paymentMethodType = paymentMethodType
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.card = try container.decode(Nullable<PaymentInstrumentCard>.self, forKey: .card)
        self.crypto = try container.decode(Nullable<PaymentInstrumentCrypto>.self, forKey: .crypto)
        self.displayName = try container.decode(String.self, forKey: .displayName)
        self.icons = try container.decode(PaymentMethodIcons.self, forKey: .icons)
        self.installmentCount = try container.decode(Nullable<Double>.self, forKey: .installmentCount)
        self.paymentMethodType = try container.decode(String.self, forKey: .paymentMethodType)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.card, forKey: .card)
        try container.encode(self.crypto, forKey: .crypto)
        try container.encode(self.displayName, forKey: .displayName)
        try container.encode(self.icons, forKey: .icons)
        try container.encode(self.installmentCount, forKey: .installmentCount)
        try container.encode(self.paymentMethodType, forKey: .paymentMethodType)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case card
        case crypto
        case displayName = "display_name"
        case icons
        case installmentCount = "installment_count"
        case paymentMethodType = "payment_method_type"
    }
}
import Foundation

public struct RecommendedActionCheckoutPreviewSide: Codable, Hashable, Sendable {
    /// The checkout's appearance, resolved plan first, then account. `null` when nobody set any.
    public let branding: Nullable<CheckoutSessionBranding>
    /// The configuration governing the checkout's payment methods, resolved plan first, then account. Apply it over the payment method types catalogue for the offerable set. `null` means platform defaults apply.
    public let paymentMethodConfiguration: Nullable<CheckoutSessionPaymentMethodConfiguration>
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        branding: Nullable<CheckoutSessionBranding>,
        paymentMethodConfiguration: Nullable<CheckoutSessionPaymentMethodConfiguration>,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.branding = branding
        self.paymentMethodConfiguration = paymentMethodConfiguration
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.branding = try container.decode(Nullable<CheckoutSessionBranding>.self, forKey: .branding)
        self.paymentMethodConfiguration = try container.decode(Nullable<CheckoutSessionPaymentMethodConfiguration>.self, forKey: .paymentMethodConfiguration)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.branding, forKey: .branding)
        try container.encode(self.paymentMethodConfiguration, forKey: .paymentMethodConfiguration)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case branding
        case paymentMethodConfiguration = "payment_method_configuration"
    }
}
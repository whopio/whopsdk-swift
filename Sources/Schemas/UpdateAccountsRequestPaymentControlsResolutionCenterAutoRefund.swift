import Foundation

/// Settings for automatic refunds of Resolution Center cases. Fields you leave out keep their value. A threshold change while `locked` is `true` returns a `403`. You can send back the object from `GET` unchanged.
public struct UpdateAccountsRequestPaymentControlsResolutionCenterAutoRefund: Codable, Hashable, Sendable {
    /// Whop automatically refunds Resolution Center cases on card payments up to this amount in USD. Card payments include Visa, Mastercard, American Express and Discover. Send `null` or `0` to turn it off. Otherwise it must be at least `1`. Whop rounds it to cents.
    public let cardThresholdUsd: Nullable<Double>?
    /// Whop automatically refunds Resolution Center cases on financing payments up to this amount in USD. Financing payments include Klarna, Affirm, Zip, Afterpay, Splitit and Sezzle. Send `null` or `0` to turn it off. Otherwise it must be at least `1`. Whop rounds it to cents.
    public let financingThresholdUsd: Nullable<Double>?
    /// Whether the thresholds are locked. You cannot change this field. Whop ignores it when you send it.
    public let locked: Bool?
    /// Message the customer gets when Whop automatically refunds their case. A message is required while any threshold is set. You can also change it while `locked` is `true`.
    public let message: Nullable<String>?
    /// Whop automatically refunds Resolution Center cases on PayPal and Venmo payments up to this amount in USD. Send `null` or `0` to turn it off. Otherwise it must be at least `1`. Whop rounds it to cents.
    public let paypalThresholdUsd: Nullable<Double>?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        cardThresholdUsd: Nullable<Double>? = nil,
        financingThresholdUsd: Nullable<Double>? = nil,
        locked: Bool? = nil,
        message: Nullable<String>? = nil,
        paypalThresholdUsd: Nullable<Double>? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.cardThresholdUsd = cardThresholdUsd
        self.financingThresholdUsd = financingThresholdUsd
        self.locked = locked
        self.message = message
        self.paypalThresholdUsd = paypalThresholdUsd
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.cardThresholdUsd = try container.decodeNullableIfPresent(Double.self, forKey: .cardThresholdUsd)
        self.financingThresholdUsd = try container.decodeNullableIfPresent(Double.self, forKey: .financingThresholdUsd)
        self.locked = try container.decodeIfPresent(Bool.self, forKey: .locked)
        self.message = try container.decodeNullableIfPresent(String.self, forKey: .message)
        self.paypalThresholdUsd = try container.decodeNullableIfPresent(Double.self, forKey: .paypalThresholdUsd)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeNullableIfPresent(self.cardThresholdUsd, forKey: .cardThresholdUsd)
        try container.encodeNullableIfPresent(self.financingThresholdUsd, forKey: .financingThresholdUsd)
        try container.encodeIfPresent(self.locked, forKey: .locked)
        try container.encodeNullableIfPresent(self.message, forKey: .message)
        try container.encodeNullableIfPresent(self.paypalThresholdUsd, forKey: .paypalThresholdUsd)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case cardThresholdUsd = "card_threshold_usd"
        case financingThresholdUsd = "financing_threshold_usd"
        case locked
        case message
        case paypalThresholdUsd = "paypal_threshold_usd"
    }
}
import Foundation

public struct AccountResolutionCenterAutoRefundControl: Codable, Hashable, Sendable {
    /// Whop automatically refunds Resolution Center cases on card payments up to this amount in USD. Card payments include Visa, Mastercard, American Express and Discover. `null` when Whop does not automatically refund card cases. You can change it with `PATCH /accounts/{id}` while `locked` is `false`.
    public let cardThresholdUsd: Nullable<Double>
    /// Whop automatically refunds Resolution Center cases on financing payments up to this amount in USD. Financing payments include Klarna, Affirm, Zip, Afterpay, Splitit and Sezzle. `null` when Whop does not automatically refund financing cases. You can change it with `PATCH /accounts/{id}` while `locked` is `false`.
    public let financingThresholdUsd: Nullable<Double>
    /// Whether the thresholds are locked. While `true`, `PATCH /accounts/{id}` refuses a threshold change with a `403`. You cannot change this field.
    public let locked: Bool
    /// Message the customer gets when Whop automatically refunds their case. `null` when no message is set. You can change it with `PATCH /accounts/{id}`. You can also change it while `locked` is `true`.
    public let message: Nullable<String>
    /// Whop automatically refunds Resolution Center cases on PayPal and Venmo payments up to this amount in USD. `null` when Whop does not automatically refund these cases. You can change it with `PATCH /accounts/{id}` while `locked` is `false`.
    public let paypalThresholdUsd: Nullable<Double>
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        cardThresholdUsd: Nullable<Double>,
        financingThresholdUsd: Nullable<Double>,
        locked: Bool,
        message: Nullable<String>,
        paypalThresholdUsd: Nullable<Double>,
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
        self.cardThresholdUsd = try container.decode(Nullable<Double>.self, forKey: .cardThresholdUsd)
        self.financingThresholdUsd = try container.decode(Nullable<Double>.self, forKey: .financingThresholdUsd)
        self.locked = try container.decode(Bool.self, forKey: .locked)
        self.message = try container.decode(Nullable<String>.self, forKey: .message)
        self.paypalThresholdUsd = try container.decode(Nullable<Double>.self, forKey: .paypalThresholdUsd)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.cardThresholdUsd, forKey: .cardThresholdUsd)
        try container.encode(self.financingThresholdUsd, forKey: .financingThresholdUsd)
        try container.encode(self.locked, forKey: .locked)
        try container.encode(self.message, forKey: .message)
        try container.encode(self.paypalThresholdUsd, forKey: .paypalThresholdUsd)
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
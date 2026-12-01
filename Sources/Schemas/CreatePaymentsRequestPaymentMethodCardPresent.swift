import Foundation

/// Required when `type` is `card_present`.
public struct CreatePaymentsRequestPaymentMethodCardPresent: Codable, Hashable, Sendable {
    /// The platform the reader runs on. Tap to Pay is offered in different countries on each platform, so Whop checks the account against the named one, as the card_present session does.
    public let platform: CreatePaymentsRequestPaymentMethodCardPresentPlatform
    /// The reader that collects the payment. Use `tap_to_pay` for the phone or tablet itself. Use `bluetooth_reader` for a card reader paired over Bluetooth. Use `smart_reader` for an internet-connected reader paired with a code. Omit it when the point of sale doesn't know.
    public let reader: CreatePaymentsRequestPaymentMethodCardPresentReader?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        platform: CreatePaymentsRequestPaymentMethodCardPresentPlatform,
        reader: CreatePaymentsRequestPaymentMethodCardPresentReader? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.platform = platform
        self.reader = reader
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.platform = try container.decode(CreatePaymentsRequestPaymentMethodCardPresentPlatform.self, forKey: .platform)
        self.reader = try container.decodeIfPresent(CreatePaymentsRequestPaymentMethodCardPresentReader.self, forKey: .reader)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.platform, forKey: .platform)
        try container.encodeIfPresent(self.reader, forKey: .reader)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case platform
        case reader
    }
}
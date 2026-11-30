import Foundation

/// Required when `type` is `card_present`.
public struct CreatePaymentsRequestPaymentMethodCardPresent: Codable, Hashable, Sendable {
    /// The platform the reader runs on. Tap to Pay is offered in different countries on each platform, so Whop checks the account against the named one, as the card_present session does.
    public let platform: CreatePaymentsRequestPaymentMethodCardPresentPlatform
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        platform: CreatePaymentsRequestPaymentMethodCardPresentPlatform,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.platform = platform
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.platform = try container.decode(CreatePaymentsRequestPaymentMethodCardPresentPlatform.self, forKey: .platform)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.platform, forKey: .platform)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case platform
    }
}
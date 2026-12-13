import Foundation

public struct PaymentMethodTypeSessionCardPresentReader: Codable, Hashable, Sendable {
    /// The location the reader registers against. Pass it with `secret` when the reader connects. Treat the value as opaque.
    public let locationId: String
    /// The merchant name the reader shows the buyer. It is the account's current name, or the person's name for a personal account. It is `Whop Tap to Pay` when no name is set. A test-mode session returns a fixed name. Pass it as the merchant display name when the reader connects.
    public let merchantName: String
    /// The account the reader settles payments on. Pass it with `secret` when the reader connects. `null` when Whop settles the payment in the seller's country. Treat the value as opaque.
    public let onBehalfOfAccount: Nullable<String>
    /// The platform the session was created for.
    public let platform: PaymentMethodTypeSessionCardPresentReaderPlatform
    /// The short-lived secret the reader connects with. It expires after one hour. Create a new session for each reader connection. Treat the value as opaque.
    public let secret: String
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        locationId: String,
        merchantName: String,
        onBehalfOfAccount: Nullable<String>,
        platform: PaymentMethodTypeSessionCardPresentReaderPlatform,
        secret: String,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.locationId = locationId
        self.merchantName = merchantName
        self.onBehalfOfAccount = onBehalfOfAccount
        self.platform = platform
        self.secret = secret
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.locationId = try container.decode(String.self, forKey: .locationId)
        self.merchantName = try container.decode(String.self, forKey: .merchantName)
        self.onBehalfOfAccount = try container.decode(Nullable<String>.self, forKey: .onBehalfOfAccount)
        self.platform = try container.decode(PaymentMethodTypeSessionCardPresentReaderPlatform.self, forKey: .platform)
        self.secret = try container.decode(String.self, forKey: .secret)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.locationId, forKey: .locationId)
        try container.encode(self.merchantName, forKey: .merchantName)
        try container.encode(self.onBehalfOfAccount, forKey: .onBehalfOfAccount)
        try container.encode(self.platform, forKey: .platform)
        try container.encode(self.secret, forKey: .secret)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case locationId = "location_id"
        case merchantName = "merchant_name"
        case onBehalfOfAccount = "on_behalf_of_account"
        case platform
        case secret
    }
}
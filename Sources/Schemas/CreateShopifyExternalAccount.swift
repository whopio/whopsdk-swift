import Foundation

/// Connects the account's Shopify store with the client ID and secret of an app the merchant created for their own store, so Whop can read its Shopify Payments history. The app needs the `read_shopify_payments_accounts`, `read_shopify_payments_payouts` and `read_shopify_payments_disputes` scopes; `read_orders` is optional and lets Whop leave out disputes on test orders. Requires the `payout:account:update` scope instead of `social_account:create`.
public struct CreateShopifyExternalAccount: Codable, Hashable, Sendable {
    /// The account ID, prefixed `biz_`. For an account-scoped API key, omit this field to use its account.
    public let accountId: String?
    /// The client ID of the merchant's Shopify app.
    public let clientId: String
    /// The client secret of the merchant's Shopify app. Whop checks it with Shopify before connecting and never returns it. Connecting again replaces the saved secret.
    public let clientSecret: String
    /// The store's URL, admin URL or myshopify.com handle.
    public let storeUrl: String
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        accountId: String? = nil,
        clientId: String,
        clientSecret: String,
        storeUrl: String,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.accountId = accountId
        self.clientId = clientId
        self.clientSecret = clientSecret
        self.storeUrl = storeUrl
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.accountId = try container.decodeIfPresent(String.self, forKey: .accountId)
        self.clientId = try container.decode(String.self, forKey: .clientId)
        self.clientSecret = try container.decode(String.self, forKey: .clientSecret)
        self.storeUrl = try container.decode(String.self, forKey: .storeUrl)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.accountId, forKey: .accountId)
        try container.encode(self.clientId, forKey: .clientId)
        try container.encode(self.clientSecret, forKey: .clientSecret)
        try container.encode(self.storeUrl, forKey: .storeUrl)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case accountId = "account_id"
        case clientId = "client_id"
        case clientSecret = "client_secret"
        case storeUrl = "store_url"
    }
}
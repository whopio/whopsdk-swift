import Foundation

public struct LedgerActivityResourceAuthorizationMethod: Codable, Hashable, Sendable {
    /// How the card was used. `presentment` is a normal purchase at a staffed terminal. `ecommerce` is online and `moto` is by mail or phone. Null for other methods. Null when the caller cannot read this card. Reading it needs the payout:account:read scope, and a caller limited to their own cards cannot read other cards.
    public let authorizationMethod: Nullable<LedgerActivityResourceAuthorizationMethodAuthorizationMethod>
    /// Amount the card network authorized, in USD. It can differ from `usd_amount`, which is the amount that settled. Null when the network sent no authorized amount. Null when the caller cannot read this card. Reading it needs the payout:account:read scope, and a caller limited to their own cards cannot read other cards.
    public let authorizedAmount: Nullable<Money>
    /// ISO 8601 timestamp the transaction was authorized.
    public let authorizedAt: Nullable<Date>
    /// Identifier of the card that the transaction was charged to.
    public let cardId: Nullable<String>
    /// Last four digits of the card this transaction was charged to. Null when the caller cannot read this card. Reading it needs the payout:account:read scope, and a caller limited to their own cards cannot read other cards.
    public let cardLast4: Nullable<String>
    /// Name of the card this transaction was charged to. Null when the card has no name, or when `card_last4` is null.
    public let cardName: Nullable<String>
    /// Cashback earned on this transaction as a USD decimal string. Zero for declined or ineligible transactions; null when cashback has not been computed yet.
    public let cashbackUsd: Nullable<String>
    /// Reason the transaction was declined (when status is declined).
    public let declinedReason: Nullable<String>
    /// Card transaction ID.
    public let id: String
    /// True when the merchant is outside the card's home country. Null when the caller cannot read this card. Reading it needs the payout:account:read scope, and a caller limited to their own cards cannot read other cards.
    public let international: Nullable<Bool>
    /// Whop Levels points this transaction earned for the business, as a decimal string. Negative for a refund that takes them back. Null when it earns none: a transaction that hasn't settled, was declined, or was made on a personal card.
    public let levelsPoints: Nullable<String>
    /// Amount the merchant charged in their local currency, as a decimal string. Pair with local_currency.
    public let localAmount: Nullable<String>
    /// ISO 4217 currency code of the merchant-charged amount in local_amount.
    public let localCurrency: Nullable<String>
    /// Merchant category.
    public let merchantCategory: Nullable<String>
    /// Four-digit ISO 18245 merchant category code (MCC). Null when the caller cannot read this card. Reading it needs the payout:account:read scope, and a caller limited to their own cards cannot read other cards.
    public let merchantCategoryCode: Nullable<String>
    /// City of the merchant as the card network reported it. Null when the network sent a phone number, website or email address in its place. Null when the caller cannot read this card. Reading it needs the payout:account:read scope, and a caller limited to their own cards cannot read other cards.
    public let merchantCity: Nullable<String>
    /// Country of the merchant, as an ISO 3166-1 alpha-2 code. Null when the card network sent no valid country. Null when the caller cannot read this card. Reading it needs the payout:account:read scope, and a caller limited to their own cards cannot read other cards.
    public let merchantCountry: Nullable<String>
    /// The card issuer's identifier for the merchant. It is the same for every transaction at that merchant. Null when the card issuer sent none. Null when the caller cannot read this card. Reading it needs the payout:account:read scope, and a caller limited to their own cards cannot read other cards.
    public let merchantExternalId: Nullable<String>
    /// Merchant icon URL.
    public let merchantIconUrl: Nullable<String>
    /// Merchant display name.
    public let merchantName: Nullable<String>
    public let object: LedgerActivityResourceAuthorizationMethodObject
    /// ISO 8601 timestamp the transaction was settled by the card network.
    public let postedAt: Nullable<Date>
    /// Merchant name exactly as the card network reported it, before enrichment. Bank statements usually show this text. Null when the caller cannot read this card. Reading it needs the payout:account:read scope, and a caller limited to their own cards cannot read other cards.
    public let statementDescriptor: Nullable<String>
    /// Current card transaction status.
    public let status: Nullable<String>
    /// The processor-settled USD amount as a decimal string.
    public let usdAmount: Nullable<String>
    /// Digital wallet used for the purchase, as the card network reported it. Null when the network reported no wallet. Null when the caller cannot read this card. Reading it needs the payout:account:read scope, and a caller limited to their own cards cannot read other cards.
    public let walletName: Nullable<String>
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        authorizationMethod: Nullable<LedgerActivityResourceAuthorizationMethodAuthorizationMethod>,
        authorizedAmount: Nullable<Money>,
        authorizedAt: Nullable<Date>,
        cardId: Nullable<String>,
        cardLast4: Nullable<String>,
        cardName: Nullable<String>,
        cashbackUsd: Nullable<String>,
        declinedReason: Nullable<String>,
        id: String,
        international: Nullable<Bool>,
        levelsPoints: Nullable<String>,
        localAmount: Nullable<String>,
        localCurrency: Nullable<String>,
        merchantCategory: Nullable<String>,
        merchantCategoryCode: Nullable<String>,
        merchantCity: Nullable<String>,
        merchantCountry: Nullable<String>,
        merchantExternalId: Nullable<String>,
        merchantIconUrl: Nullable<String>,
        merchantName: Nullable<String>,
        object: LedgerActivityResourceAuthorizationMethodObject,
        postedAt: Nullable<Date>,
        statementDescriptor: Nullable<String>,
        status: Nullable<String>,
        usdAmount: Nullable<String>,
        walletName: Nullable<String>,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.authorizationMethod = authorizationMethod
        self.authorizedAmount = authorizedAmount
        self.authorizedAt = authorizedAt
        self.cardId = cardId
        self.cardLast4 = cardLast4
        self.cardName = cardName
        self.cashbackUsd = cashbackUsd
        self.declinedReason = declinedReason
        self.id = id
        self.international = international
        self.levelsPoints = levelsPoints
        self.localAmount = localAmount
        self.localCurrency = localCurrency
        self.merchantCategory = merchantCategory
        self.merchantCategoryCode = merchantCategoryCode
        self.merchantCity = merchantCity
        self.merchantCountry = merchantCountry
        self.merchantExternalId = merchantExternalId
        self.merchantIconUrl = merchantIconUrl
        self.merchantName = merchantName
        self.object = object
        self.postedAt = postedAt
        self.statementDescriptor = statementDescriptor
        self.status = status
        self.usdAmount = usdAmount
        self.walletName = walletName
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.authorizationMethod = try container.decode(Nullable<LedgerActivityResourceAuthorizationMethodAuthorizationMethod>.self, forKey: .authorizationMethod)
        self.authorizedAmount = try container.decode(Nullable<Money>.self, forKey: .authorizedAmount)
        self.authorizedAt = try container.decode(Nullable<Date>.self, forKey: .authorizedAt)
        self.cardId = try container.decode(Nullable<String>.self, forKey: .cardId)
        self.cardLast4 = try container.decode(Nullable<String>.self, forKey: .cardLast4)
        self.cardName = try container.decode(Nullable<String>.self, forKey: .cardName)
        self.cashbackUsd = try container.decode(Nullable<String>.self, forKey: .cashbackUsd)
        self.declinedReason = try container.decode(Nullable<String>.self, forKey: .declinedReason)
        self.id = try container.decode(String.self, forKey: .id)
        self.international = try container.decode(Nullable<Bool>.self, forKey: .international)
        self.levelsPoints = try container.decode(Nullable<String>.self, forKey: .levelsPoints)
        self.localAmount = try container.decode(Nullable<String>.self, forKey: .localAmount)
        self.localCurrency = try container.decode(Nullable<String>.self, forKey: .localCurrency)
        self.merchantCategory = try container.decode(Nullable<String>.self, forKey: .merchantCategory)
        self.merchantCategoryCode = try container.decode(Nullable<String>.self, forKey: .merchantCategoryCode)
        self.merchantCity = try container.decode(Nullable<String>.self, forKey: .merchantCity)
        self.merchantCountry = try container.decode(Nullable<String>.self, forKey: .merchantCountry)
        self.merchantExternalId = try container.decode(Nullable<String>.self, forKey: .merchantExternalId)
        self.merchantIconUrl = try container.decode(Nullable<String>.self, forKey: .merchantIconUrl)
        self.merchantName = try container.decode(Nullable<String>.self, forKey: .merchantName)
        self.object = try container.decode(LedgerActivityResourceAuthorizationMethodObject.self, forKey: .object)
        self.postedAt = try container.decode(Nullable<Date>.self, forKey: .postedAt)
        self.statementDescriptor = try container.decode(Nullable<String>.self, forKey: .statementDescriptor)
        self.status = try container.decode(Nullable<String>.self, forKey: .status)
        self.usdAmount = try container.decode(Nullable<String>.self, forKey: .usdAmount)
        self.walletName = try container.decode(Nullable<String>.self, forKey: .walletName)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.authorizationMethod, forKey: .authorizationMethod)
        try container.encode(self.authorizedAmount, forKey: .authorizedAmount)
        try container.encode(self.authorizedAt, forKey: .authorizedAt)
        try container.encode(self.cardId, forKey: .cardId)
        try container.encode(self.cardLast4, forKey: .cardLast4)
        try container.encode(self.cardName, forKey: .cardName)
        try container.encode(self.cashbackUsd, forKey: .cashbackUsd)
        try container.encode(self.declinedReason, forKey: .declinedReason)
        try container.encode(self.id, forKey: .id)
        try container.encode(self.international, forKey: .international)
        try container.encode(self.levelsPoints, forKey: .levelsPoints)
        try container.encode(self.localAmount, forKey: .localAmount)
        try container.encode(self.localCurrency, forKey: .localCurrency)
        try container.encode(self.merchantCategory, forKey: .merchantCategory)
        try container.encode(self.merchantCategoryCode, forKey: .merchantCategoryCode)
        try container.encode(self.merchantCity, forKey: .merchantCity)
        try container.encode(self.merchantCountry, forKey: .merchantCountry)
        try container.encode(self.merchantExternalId, forKey: .merchantExternalId)
        try container.encode(self.merchantIconUrl, forKey: .merchantIconUrl)
        try container.encode(self.merchantName, forKey: .merchantName)
        try container.encode(self.object, forKey: .object)
        try container.encode(self.postedAt, forKey: .postedAt)
        try container.encode(self.statementDescriptor, forKey: .statementDescriptor)
        try container.encode(self.status, forKey: .status)
        try container.encode(self.usdAmount, forKey: .usdAmount)
        try container.encode(self.walletName, forKey: .walletName)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case authorizationMethod = "authorization_method"
        case authorizedAmount = "authorized_amount"
        case authorizedAt = "authorized_at"
        case cardId = "card_id"
        case cardLast4 = "card_last4"
        case cardName = "card_name"
        case cashbackUsd = "cashback_usd"
        case declinedReason = "declined_reason"
        case id
        case international
        case levelsPoints = "levels_points"
        case localAmount = "local_amount"
        case localCurrency = "local_currency"
        case merchantCategory = "merchant_category"
        case merchantCategoryCode = "merchant_category_code"
        case merchantCity = "merchant_city"
        case merchantCountry = "merchant_country"
        case merchantExternalId = "merchant_external_id"
        case merchantIconUrl = "merchant_icon_url"
        case merchantName = "merchant_name"
        case object
        case postedAt = "posted_at"
        case statementDescriptor = "statement_descriptor"
        case status
        case usdAmount = "usd_amount"
        case walletName = "wallet_name"
    }
}
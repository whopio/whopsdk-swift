import Foundation

public struct CardTransaction: Codable, Hashable, Sendable {
    /// How the card was used. `presentment` is a normal purchase at a staffed terminal. `ecommerce` is online and `moto` is by mail or phone. Null for other methods.
    public let authorizationMethod: Nullable<CardTransactionAuthorizationMethod>
    /// Amount the card network authorized, in USD. It can differ from `usd_amount`, which is the amount that settled. Null when the network sent no authorized amount.
    public let authorizedAmount: Nullable<Money>
    /// The card this transaction was charged to, prefixed `icrd_`.
    public let cardId: String
    /// Last four digits of the card this transaction was charged to.
    public let cardLast4: Nullable<String>
    /// Name of the card this transaction was charged to. Null when the card has no name.
    public let cardName: Nullable<String>
    /// The user the card is assigned to, prefixed `user_`. Null when the card has no assigned cardholder.
    public let cardholderId: Nullable<String>
    /// Cashback earned on this transaction as a USD amount. Zero for declined or ineligible transactions, and null when cashback has not been computed yet.
    public let cashbackUsdAmount: Nullable<Double>
    /// When the transaction was authorized, as an ISO 8601 timestamp.
    public let createdAt: String
    /// ISO 4217 currency code the merchant charged in.
    public let currency: Nullable<String>
    /// Why the transaction was declined. Null unless `status` is `declined`.
    public let declinedReason: Nullable<String>
    /// Card transaction ID, prefixed `citx_`.
    public let id: String
    /// True when the merchant is outside the card's home country.
    public let international: Bool
    /// Whop Levels points this transaction earned for the business. Negative for a refund that takes them back. For a pending transaction, the points it will earn once it settles. Null when it earns none, such as a declined transaction.
    public let levelsPoints: Nullable<Double>
    /// Amount the merchant charged in their own currency. Pair with `currency`.
    public let localAmount: Nullable<Double>
    /// Merchant category label, enriched where available and otherwise as the card network reported it.
    public let merchantCategory: Nullable<String>
    /// Four-digit ISO 18245 merchant category code (MCC).
    public let merchantCategoryCode: Nullable<String>
    /// City of the merchant as the card network reported it. Null when the network sent a phone number, website or email address in its place.
    public let merchantCity: Nullable<String>
    /// Country of the merchant, as an ISO 3166-1 alpha-2 code. Null when the card network sent no valid country.
    public let merchantCountry: Nullable<String>
    /// The card issuer's identifier for the merchant. It is the same for every transaction at that merchant. Null when the card issuer sent none.
    public let merchantExternalId: Nullable<String>
    /// URL of the enriched merchant logo. Null when no logo was matched.
    public let merchantIconUrl: Nullable<String>
    /// Merchant name, enriched where available and otherwise as the card network reported it.
    public let merchantName: Nullable<String>
    /// When the card network settled the transaction, as an ISO 8601 timestamp. Null until it settles.
    public let postedAt: Nullable<String>
    /// Merchant name exactly as the card network reported it, before enrichment. Bank statements usually show this text.
    public let statementDescriptor: Nullable<String>
    /// Current status of the transaction.
    public let status: CardTransactionStatus
    /// The kind of card transaction. Always `spend` today.
    public let transactionType: CardTransactionTransactionType
    /// Amount charged in USD. Negative when the merchant refunded the card.
    public let usdAmount: Nullable<Double>
    /// Digital wallet used for the purchase, as the card network reported it. Null when the network reported no wallet.
    public let walletName: Nullable<String>
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        authorizationMethod: Nullable<CardTransactionAuthorizationMethod>,
        authorizedAmount: Nullable<Money>,
        cardId: String,
        cardLast4: Nullable<String>,
        cardName: Nullable<String>,
        cardholderId: Nullable<String>,
        cashbackUsdAmount: Nullable<Double>,
        createdAt: String,
        currency: Nullable<String>,
        declinedReason: Nullable<String>,
        id: String,
        international: Bool,
        levelsPoints: Nullable<Double>,
        localAmount: Nullable<Double>,
        merchantCategory: Nullable<String>,
        merchantCategoryCode: Nullable<String>,
        merchantCity: Nullable<String>,
        merchantCountry: Nullable<String>,
        merchantExternalId: Nullable<String>,
        merchantIconUrl: Nullable<String>,
        merchantName: Nullable<String>,
        postedAt: Nullable<String>,
        statementDescriptor: Nullable<String>,
        status: CardTransactionStatus,
        transactionType: CardTransactionTransactionType,
        usdAmount: Nullable<Double>,
        walletName: Nullable<String>,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.authorizationMethod = authorizationMethod
        self.authorizedAmount = authorizedAmount
        self.cardId = cardId
        self.cardLast4 = cardLast4
        self.cardName = cardName
        self.cardholderId = cardholderId
        self.cashbackUsdAmount = cashbackUsdAmount
        self.createdAt = createdAt
        self.currency = currency
        self.declinedReason = declinedReason
        self.id = id
        self.international = international
        self.levelsPoints = levelsPoints
        self.localAmount = localAmount
        self.merchantCategory = merchantCategory
        self.merchantCategoryCode = merchantCategoryCode
        self.merchantCity = merchantCity
        self.merchantCountry = merchantCountry
        self.merchantExternalId = merchantExternalId
        self.merchantIconUrl = merchantIconUrl
        self.merchantName = merchantName
        self.postedAt = postedAt
        self.statementDescriptor = statementDescriptor
        self.status = status
        self.transactionType = transactionType
        self.usdAmount = usdAmount
        self.walletName = walletName
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.authorizationMethod = try container.decode(Nullable<CardTransactionAuthorizationMethod>.self, forKey: .authorizationMethod)
        self.authorizedAmount = try container.decode(Nullable<Money>.self, forKey: .authorizedAmount)
        self.cardId = try container.decode(String.self, forKey: .cardId)
        self.cardLast4 = try container.decode(Nullable<String>.self, forKey: .cardLast4)
        self.cardName = try container.decode(Nullable<String>.self, forKey: .cardName)
        self.cardholderId = try container.decode(Nullable<String>.self, forKey: .cardholderId)
        self.cashbackUsdAmount = try container.decode(Nullable<Double>.self, forKey: .cashbackUsdAmount)
        self.createdAt = try container.decode(String.self, forKey: .createdAt)
        self.currency = try container.decode(Nullable<String>.self, forKey: .currency)
        self.declinedReason = try container.decode(Nullable<String>.self, forKey: .declinedReason)
        self.id = try container.decode(String.self, forKey: .id)
        self.international = try container.decode(Bool.self, forKey: .international)
        self.levelsPoints = try container.decode(Nullable<Double>.self, forKey: .levelsPoints)
        self.localAmount = try container.decode(Nullable<Double>.self, forKey: .localAmount)
        self.merchantCategory = try container.decode(Nullable<String>.self, forKey: .merchantCategory)
        self.merchantCategoryCode = try container.decode(Nullable<String>.self, forKey: .merchantCategoryCode)
        self.merchantCity = try container.decode(Nullable<String>.self, forKey: .merchantCity)
        self.merchantCountry = try container.decode(Nullable<String>.self, forKey: .merchantCountry)
        self.merchantExternalId = try container.decode(Nullable<String>.self, forKey: .merchantExternalId)
        self.merchantIconUrl = try container.decode(Nullable<String>.self, forKey: .merchantIconUrl)
        self.merchantName = try container.decode(Nullable<String>.self, forKey: .merchantName)
        self.postedAt = try container.decode(Nullable<String>.self, forKey: .postedAt)
        self.statementDescriptor = try container.decode(Nullable<String>.self, forKey: .statementDescriptor)
        self.status = try container.decode(CardTransactionStatus.self, forKey: .status)
        self.transactionType = try container.decode(CardTransactionTransactionType.self, forKey: .transactionType)
        self.usdAmount = try container.decode(Nullable<Double>.self, forKey: .usdAmount)
        self.walletName = try container.decode(Nullable<String>.self, forKey: .walletName)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.authorizationMethod, forKey: .authorizationMethod)
        try container.encode(self.authorizedAmount, forKey: .authorizedAmount)
        try container.encode(self.cardId, forKey: .cardId)
        try container.encode(self.cardLast4, forKey: .cardLast4)
        try container.encode(self.cardName, forKey: .cardName)
        try container.encode(self.cardholderId, forKey: .cardholderId)
        try container.encode(self.cashbackUsdAmount, forKey: .cashbackUsdAmount)
        try container.encode(self.createdAt, forKey: .createdAt)
        try container.encode(self.currency, forKey: .currency)
        try container.encode(self.declinedReason, forKey: .declinedReason)
        try container.encode(self.id, forKey: .id)
        try container.encode(self.international, forKey: .international)
        try container.encode(self.levelsPoints, forKey: .levelsPoints)
        try container.encode(self.localAmount, forKey: .localAmount)
        try container.encode(self.merchantCategory, forKey: .merchantCategory)
        try container.encode(self.merchantCategoryCode, forKey: .merchantCategoryCode)
        try container.encode(self.merchantCity, forKey: .merchantCity)
        try container.encode(self.merchantCountry, forKey: .merchantCountry)
        try container.encode(self.merchantExternalId, forKey: .merchantExternalId)
        try container.encode(self.merchantIconUrl, forKey: .merchantIconUrl)
        try container.encode(self.merchantName, forKey: .merchantName)
        try container.encode(self.postedAt, forKey: .postedAt)
        try container.encode(self.statementDescriptor, forKey: .statementDescriptor)
        try container.encode(self.status, forKey: .status)
        try container.encode(self.transactionType, forKey: .transactionType)
        try container.encode(self.usdAmount, forKey: .usdAmount)
        try container.encode(self.walletName, forKey: .walletName)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case authorizationMethod = "authorization_method"
        case authorizedAmount = "authorized_amount"
        case cardId = "card_id"
        case cardLast4 = "card_last4"
        case cardName = "card_name"
        case cardholderId = "cardholder_id"
        case cashbackUsdAmount = "cashback_usd_amount"
        case createdAt = "created_at"
        case currency
        case declinedReason = "declined_reason"
        case id
        case international
        case levelsPoints = "levels_points"
        case localAmount = "local_amount"
        case merchantCategory = "merchant_category"
        case merchantCategoryCode = "merchant_category_code"
        case merchantCity = "merchant_city"
        case merchantCountry = "merchant_country"
        case merchantExternalId = "merchant_external_id"
        case merchantIconUrl = "merchant_icon_url"
        case merchantName = "merchant_name"
        case postedAt = "posted_at"
        case statementDescriptor = "statement_descriptor"
        case status
        case transactionType = "transaction_type"
        case usdAmount = "usd_amount"
        case walletName = "wallet_name"
    }
}
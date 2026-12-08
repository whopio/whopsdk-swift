import Foundation

public struct PostCardCanceledPayloadData: Codable, Hashable, Sendable {
    /// The billing address.
    public let billing: Nullable<PostCardCanceledPayloadDataBilling>
    /// When the card was canceled.
    public let canceledAt: Nullable<Date>
    /// When the card was created.
    public let createdAt: Nullable<Date>
    /// The digital wallets the card has been added to. List Cards, Update Card, and webhook payloads return `null`, as does Retrieve Card when the wallets cannot be retrieved.
    public let digitalWallets: Nullable<[PostCardCanceledPayloadDataDigitalWalletsItem]>
    /// Card expiration month.
    public let expirationMonth: Nullable<String>
    /// Card expiration year.
    public let expirationYear: Nullable<String>
    /// Card ID, prefixed `icrd_`.
    public let id: String
    /// `true` once the issuer has issued the card. `false` for an invited card still waiting on its cardholder's onboarding or review, or one the issuer declined; it has no card number until it is issued.
    public let issued: Bool
    /// Last four digits of the card number. `null` for pending invitation cards.
    public let last4: Nullable<String>
    /// The spending limit configuration.
    public let limit: Nullable<PostCardCanceledPayloadDataLimit>
    /// Card display name.
    public let name: Nullable<String>
    public let object: PostCardCanceledPayloadDataObject
    /// Sensitive card details. Present only on `GET /cards/:id` for active cards; `null` when the card is inactive or details cannot be retrieved.
    public let secrets: Nullable<PostCardCanceledPayloadDataSecrets>?
    /// Total spend in the last 30 days, in cents.
    public let spentLastMonth: Nullable<Int>
    /// The card status. `frozen` cards decline every purchase until unfrozen. `invited`, `pending` and `manual_review` mean the card is waiting for the cardholder to finish onboarding or review. `denied` means the issuer declined the cardholder, so the card will never be issued.
    public let status: Nullable<PostCardCanceledPayloadDataStatus>
    /// The card type.
    public let type: Nullable<PostCardCanceledPayloadDataType>
    /// Cardholder user ID, prefixed `user_`, when assigned.
    public let userId: Nullable<String>
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        billing: Nullable<PostCardCanceledPayloadDataBilling>,
        canceledAt: Nullable<Date>,
        createdAt: Nullable<Date>,
        digitalWallets: Nullable<[PostCardCanceledPayloadDataDigitalWalletsItem]>,
        expirationMonth: Nullable<String>,
        expirationYear: Nullable<String>,
        id: String,
        issued: Bool,
        last4: Nullable<String>,
        limit: Nullable<PostCardCanceledPayloadDataLimit>,
        name: Nullable<String>,
        object: PostCardCanceledPayloadDataObject,
        secrets: Nullable<PostCardCanceledPayloadDataSecrets>? = nil,
        spentLastMonth: Nullable<Int>,
        status: Nullable<PostCardCanceledPayloadDataStatus>,
        type: Nullable<PostCardCanceledPayloadDataType>,
        userId: Nullable<String>,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.billing = billing
        self.canceledAt = canceledAt
        self.createdAt = createdAt
        self.digitalWallets = digitalWallets
        self.expirationMonth = expirationMonth
        self.expirationYear = expirationYear
        self.id = id
        self.issued = issued
        self.last4 = last4
        self.limit = limit
        self.name = name
        self.object = object
        self.secrets = secrets
        self.spentLastMonth = spentLastMonth
        self.status = status
        self.type = type
        self.userId = userId
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.billing = try container.decode(Nullable<PostCardCanceledPayloadDataBilling>.self, forKey: .billing)
        self.canceledAt = try container.decode(Nullable<Date>.self, forKey: .canceledAt)
        self.createdAt = try container.decode(Nullable<Date>.self, forKey: .createdAt)
        self.digitalWallets = try container.decode(Nullable<[PostCardCanceledPayloadDataDigitalWalletsItem]>.self, forKey: .digitalWallets)
        self.expirationMonth = try container.decode(Nullable<String>.self, forKey: .expirationMonth)
        self.expirationYear = try container.decode(Nullable<String>.self, forKey: .expirationYear)
        self.id = try container.decode(String.self, forKey: .id)
        self.issued = try container.decode(Bool.self, forKey: .issued)
        self.last4 = try container.decode(Nullable<String>.self, forKey: .last4)
        self.limit = try container.decode(Nullable<PostCardCanceledPayloadDataLimit>.self, forKey: .limit)
        self.name = try container.decode(Nullable<String>.self, forKey: .name)
        self.object = try container.decode(PostCardCanceledPayloadDataObject.self, forKey: .object)
        self.secrets = try container.decodeNullableIfPresent(PostCardCanceledPayloadDataSecrets.self, forKey: .secrets)
        self.spentLastMonth = try container.decode(Nullable<Int>.self, forKey: .spentLastMonth)
        self.status = try container.decode(Nullable<PostCardCanceledPayloadDataStatus>.self, forKey: .status)
        self.type = try container.decode(Nullable<PostCardCanceledPayloadDataType>.self, forKey: .type)
        self.userId = try container.decode(Nullable<String>.self, forKey: .userId)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.billing, forKey: .billing)
        try container.encode(self.canceledAt, forKey: .canceledAt)
        try container.encode(self.createdAt, forKey: .createdAt)
        try container.encode(self.digitalWallets, forKey: .digitalWallets)
        try container.encode(self.expirationMonth, forKey: .expirationMonth)
        try container.encode(self.expirationYear, forKey: .expirationYear)
        try container.encode(self.id, forKey: .id)
        try container.encode(self.issued, forKey: .issued)
        try container.encode(self.last4, forKey: .last4)
        try container.encode(self.limit, forKey: .limit)
        try container.encode(self.name, forKey: .name)
        try container.encode(self.object, forKey: .object)
        try container.encodeNullableIfPresent(self.secrets, forKey: .secrets)
        try container.encode(self.spentLastMonth, forKey: .spentLastMonth)
        try container.encode(self.status, forKey: .status)
        try container.encode(self.type, forKey: .type)
        try container.encode(self.userId, forKey: .userId)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case billing
        case canceledAt = "canceled_at"
        case createdAt = "created_at"
        case digitalWallets = "digital_wallets"
        case expirationMonth = "expiration_month"
        case expirationYear = "expiration_year"
        case id
        case issued
        case last4
        case limit
        case name
        case object
        case secrets
        case spentLastMonth = "spent_last_month"
        case status
        case type
        case userId = "user_id"
    }
}
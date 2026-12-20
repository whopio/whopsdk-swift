import Foundation

public struct AccountTax: Codable, Hashable, Sendable {
    /// The account's saved preference for offering optional buyer VAT/tax ID entry. Checkouts where Whop collects and remits tax offer entry automatically, regardless of this preference. Does not require a VAT ID to purchase. Set it with `collect_vat_id` on update.
    public let collectBuyerTaxId: Bool
    public let collectionEnabledStates: [String]
    /// Default tax code for the account's products. Set it with `product_tax_code_id` on update. `null` when the account has no default tax code.
    public let defaultProductTaxCode: Nullable<AccountDefaultProductTaxCode>
    public let identifiers: [AccountTaxRegistration]
    /// How tax is applied to the account's prices: `inclusive` (tax included in the listed price) or `exclusive` (tax added on top). Defaults to `exclusive` when unset. Set it with `tax_type` on update. `null` when the account has no payment connection that supports a tax setting.
    public let priceBehavior: Nullable<AccountTaxPriceBehavior>
    /// Who calculates and remits tax for the account. `whop` means Whop calculates and remits. `self` means Whop calculates, and the account collects and remits. `none` means neither, and the account is responsible. New businesses start on `whop`, and new connected accounts start on `none`. Set it with `tax_remitted_by` on update. `null` means the account has no setting yet.
    public let remittedBy: Nullable<AccountTaxRemittedBy>
    /// Whether the business confirmed it is registered for VAT, GST or a similar tax. `unanswered` until someone confirms, and again after a tax ID change contradicts the answer. `null` when the account has no payments setup.
    public let vatRegistrationStatus: Nullable<AccountTaxVatRegistrationStatus>
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        collectBuyerTaxId: Bool,
        collectionEnabledStates: [String],
        defaultProductTaxCode: Nullable<AccountDefaultProductTaxCode>,
        identifiers: [AccountTaxRegistration],
        priceBehavior: Nullable<AccountTaxPriceBehavior>,
        remittedBy: Nullable<AccountTaxRemittedBy>,
        vatRegistrationStatus: Nullable<AccountTaxVatRegistrationStatus>,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.collectBuyerTaxId = collectBuyerTaxId
        self.collectionEnabledStates = collectionEnabledStates
        self.defaultProductTaxCode = defaultProductTaxCode
        self.identifiers = identifiers
        self.priceBehavior = priceBehavior
        self.remittedBy = remittedBy
        self.vatRegistrationStatus = vatRegistrationStatus
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.collectBuyerTaxId = try container.decode(Bool.self, forKey: .collectBuyerTaxId)
        self.collectionEnabledStates = try container.decode([String].self, forKey: .collectionEnabledStates)
        self.defaultProductTaxCode = try container.decode(Nullable<AccountDefaultProductTaxCode>.self, forKey: .defaultProductTaxCode)
        self.identifiers = try container.decode([AccountTaxRegistration].self, forKey: .identifiers)
        self.priceBehavior = try container.decode(Nullable<AccountTaxPriceBehavior>.self, forKey: .priceBehavior)
        self.remittedBy = try container.decode(Nullable<AccountTaxRemittedBy>.self, forKey: .remittedBy)
        self.vatRegistrationStatus = try container.decode(Nullable<AccountTaxVatRegistrationStatus>.self, forKey: .vatRegistrationStatus)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.collectBuyerTaxId, forKey: .collectBuyerTaxId)
        try container.encode(self.collectionEnabledStates, forKey: .collectionEnabledStates)
        try container.encode(self.defaultProductTaxCode, forKey: .defaultProductTaxCode)
        try container.encode(self.identifiers, forKey: .identifiers)
        try container.encode(self.priceBehavior, forKey: .priceBehavior)
        try container.encode(self.remittedBy, forKey: .remittedBy)
        try container.encode(self.vatRegistrationStatus, forKey: .vatRegistrationStatus)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case collectBuyerTaxId = "collect_buyer_tax_id"
        case collectionEnabledStates = "collection_enabled_states"
        case defaultProductTaxCode = "default_product_tax_code"
        case identifiers
        case priceBehavior = "price_behavior"
        case remittedBy = "remitted_by"
        case vatRegistrationStatus = "vat_registration_status"
    }
}
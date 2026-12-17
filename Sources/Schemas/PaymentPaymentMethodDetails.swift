import Foundation

public struct PaymentPaymentMethodDetails: Codable, Hashable, Sendable {
    /// The issuing bank's currency, as an ISO 4217 code. Null when it is not known.
    public let cardIssuerCurrency: Nullable<String>
    /// Whether the card is prepaid. Null when it is not known.
    public let cardPrepaid: Nullable<Bool>
    /// Whether the card's interchange fees are regulated. Null when it is not known.
    public let cardRegulated: Nullable<Bool>
    /// Whether the issuer requires Strong Customer Authentication. Null when it is not known.
    public let cardScaRequired: Nullable<Bool>
    /// The card product segment, such as consumer or commercial. Null when it is not known.
    public let cardSegment: Nullable<String>
    /// Whether 3D Secure shifted fraud liability to the issuer, based on the PARes status and then the electronic commerce indicator for the card network. Null when the result is unknown, such as an unfinished challenge (PARes `C`).
    public let liabilityShifted: Nullable<Bool>
    /// The 3D Secure electronic commerce indicator, such as `05` or `06`. Null when the processor did not return one.
    public let threeDsElectronicCommerceIndicator: Nullable<String>
    /// The 3D Secure PARes status of the charge, such as `Y` or `N`. Null when the processor did not return one.
    public let threeDsParesStatus: Nullable<String>
    /// The 3D Secure version of the charge. Null when the processor did not return one.
    public let threeDsVersion: Nullable<String>
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        cardIssuerCurrency: Nullable<String>,
        cardPrepaid: Nullable<Bool>,
        cardRegulated: Nullable<Bool>,
        cardScaRequired: Nullable<Bool>,
        cardSegment: Nullable<String>,
        liabilityShifted: Nullable<Bool>,
        threeDsElectronicCommerceIndicator: Nullable<String>,
        threeDsParesStatus: Nullable<String>,
        threeDsVersion: Nullable<String>,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.cardIssuerCurrency = cardIssuerCurrency
        self.cardPrepaid = cardPrepaid
        self.cardRegulated = cardRegulated
        self.cardScaRequired = cardScaRequired
        self.cardSegment = cardSegment
        self.liabilityShifted = liabilityShifted
        self.threeDsElectronicCommerceIndicator = threeDsElectronicCommerceIndicator
        self.threeDsParesStatus = threeDsParesStatus
        self.threeDsVersion = threeDsVersion
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.cardIssuerCurrency = try container.decode(Nullable<String>.self, forKey: .cardIssuerCurrency)
        self.cardPrepaid = try container.decode(Nullable<Bool>.self, forKey: .cardPrepaid)
        self.cardRegulated = try container.decode(Nullable<Bool>.self, forKey: .cardRegulated)
        self.cardScaRequired = try container.decode(Nullable<Bool>.self, forKey: .cardScaRequired)
        self.cardSegment = try container.decode(Nullable<String>.self, forKey: .cardSegment)
        self.liabilityShifted = try container.decode(Nullable<Bool>.self, forKey: .liabilityShifted)
        self.threeDsElectronicCommerceIndicator = try container.decode(Nullable<String>.self, forKey: .threeDsElectronicCommerceIndicator)
        self.threeDsParesStatus = try container.decode(Nullable<String>.self, forKey: .threeDsParesStatus)
        self.threeDsVersion = try container.decode(Nullable<String>.self, forKey: .threeDsVersion)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.cardIssuerCurrency, forKey: .cardIssuerCurrency)
        try container.encode(self.cardPrepaid, forKey: .cardPrepaid)
        try container.encode(self.cardRegulated, forKey: .cardRegulated)
        try container.encode(self.cardScaRequired, forKey: .cardScaRequired)
        try container.encode(self.cardSegment, forKey: .cardSegment)
        try container.encode(self.liabilityShifted, forKey: .liabilityShifted)
        try container.encode(self.threeDsElectronicCommerceIndicator, forKey: .threeDsElectronicCommerceIndicator)
        try container.encode(self.threeDsParesStatus, forKey: .threeDsParesStatus)
        try container.encode(self.threeDsVersion, forKey: .threeDsVersion)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case cardIssuerCurrency = "card_issuer_currency"
        case cardPrepaid = "card_prepaid"
        case cardRegulated = "card_regulated"
        case cardScaRequired = "card_sca_required"
        case cardSegment = "card_segment"
        case liabilityShifted = "liability_shifted"
        case threeDsElectronicCommerceIndicator = "three_ds_electronic_commerce_indicator"
        case threeDsParesStatus = "three_ds_pares_status"
        case threeDsVersion = "three_ds_version"
    }
}
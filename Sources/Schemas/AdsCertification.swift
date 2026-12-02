import Foundation

public struct AdsCertification: Codable, Hashable, Sendable {
    /// The business name on the certification.
    public let businessName: Nullable<String>
    /// The kind of certified business.
    public let businessType: Nullable<AdsCertificationBusinessType>
    /// The certification, such as `prescription_drug_ads` for a LegitScript certification.
    public let certificationType: AdsCertificationCertificationType
    public let countries: [String]
    /// The LegitScript-certified website. Every ad on the account links to this domain.
    public let url: Nullable<String>
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        businessName: Nullable<String>,
        businessType: Nullable<AdsCertificationBusinessType>,
        certificationType: AdsCertificationCertificationType,
        countries: [String],
        url: Nullable<String>,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.businessName = businessName
        self.businessType = businessType
        self.certificationType = certificationType
        self.countries = countries
        self.url = url
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.businessName = try container.decode(Nullable<String>.self, forKey: .businessName)
        self.businessType = try container.decode(Nullable<AdsCertificationBusinessType>.self, forKey: .businessType)
        self.certificationType = try container.decode(AdsCertificationCertificationType.self, forKey: .certificationType)
        self.countries = try container.decode([String].self, forKey: .countries)
        self.url = try container.decode(Nullable<String>.self, forKey: .url)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.businessName, forKey: .businessName)
        try container.encode(self.businessType, forKey: .businessType)
        try container.encode(self.certificationType, forKey: .certificationType)
        try container.encode(self.countries, forKey: .countries)
        try container.encode(self.url, forKey: .url)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case businessName = "business_name"
        case businessType = "business_type"
        case certificationType = "certification_type"
        case countries
        case url
    }
}
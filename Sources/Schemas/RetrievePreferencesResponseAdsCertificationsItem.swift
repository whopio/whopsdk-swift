import Foundation

public struct RetrievePreferencesResponseAdsCertificationsItem: Codable, Hashable, Sendable {
    /// The business name on the latest application.
    public let businessName: Nullable<String>
    /// The kind of business on the latest application. `null` until the account applies.
    public let businessType: Nullable<RetrievePreferencesResponseAdsCertificationsItemBusinessType>
    /// The certification this entry describes.
    public let certificationType: RetrievePreferencesResponseAdsCertificationsItemCertificationType
    /// Countries the latest application covers, as ISO 3166-1 alpha-2 codes.
    public let countries: [String]
    /// Why the latest application was denied. `null` unless `status` is `denied`.
    public let denialReason: Nullable<String>
    /// The latest application's request ID, prefixed `inrq_`. `null` until the account applies.
    public let requestId: Nullable<String>
    /// `not_started` until the account applies, `pending_information` while an application waits for answers, and `approved` once every field is answered. `denied` appears only on applications Whop closed.
    public let status: RetrievePreferencesResponseAdsCertificationsItemStatus
    /// The LegitScript-certified website on the latest application. While the certification is approved, every ad on the account must link to this domain.
    public let url: Nullable<String>
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        businessName: Nullable<String>,
        businessType: Nullable<RetrievePreferencesResponseAdsCertificationsItemBusinessType>,
        certificationType: RetrievePreferencesResponseAdsCertificationsItemCertificationType,
        countries: [String],
        denialReason: Nullable<String>,
        requestId: Nullable<String>,
        status: RetrievePreferencesResponseAdsCertificationsItemStatus,
        url: Nullable<String>,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.businessName = businessName
        self.businessType = businessType
        self.certificationType = certificationType
        self.countries = countries
        self.denialReason = denialReason
        self.requestId = requestId
        self.status = status
        self.url = url
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.businessName = try container.decode(Nullable<String>.self, forKey: .businessName)
        self.businessType = try container.decode(Nullable<RetrievePreferencesResponseAdsCertificationsItemBusinessType>.self, forKey: .businessType)
        self.certificationType = try container.decode(RetrievePreferencesResponseAdsCertificationsItemCertificationType.self, forKey: .certificationType)
        self.countries = try container.decode([String].self, forKey: .countries)
        self.denialReason = try container.decode(Nullable<String>.self, forKey: .denialReason)
        self.requestId = try container.decode(Nullable<String>.self, forKey: .requestId)
        self.status = try container.decode(RetrievePreferencesResponseAdsCertificationsItemStatus.self, forKey: .status)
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
        try container.encode(self.denialReason, forKey: .denialReason)
        try container.encode(self.requestId, forKey: .requestId)
        try container.encode(self.status, forKey: .status)
        try container.encode(self.url, forKey: .url)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case businessName = "business_name"
        case businessType = "business_type"
        case certificationType = "certification_type"
        case countries
        case denialReason = "denial_reason"
        case requestId = "request_id"
        case status
        case url
    }
}
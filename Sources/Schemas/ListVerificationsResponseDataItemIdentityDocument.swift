import Foundation

/// Identity document on file for the person. Individual verifications only. `null` until the person sends a document.
public struct ListVerificationsResponseDataItemIdentityDocument: Codable, Hashable, Sendable {
    /// Two-letter ISO 3166-1 code of the country that issued the document.
    public let country: Nullable<String>
    /// Review result of the document. `pending` until the review ends.
    public let status: ListVerificationsResponseDataItemIdentityDocumentStatus
    /// Kind of identity document.
    public let type: ListVerificationsResponseDataItemIdentityDocumentType
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        country: Nullable<String>,
        status: ListVerificationsResponseDataItemIdentityDocumentStatus,
        type: ListVerificationsResponseDataItemIdentityDocumentType,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.country = country
        self.status = status
        self.type = type
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.country = try container.decode(Nullable<String>.self, forKey: .country)
        self.status = try container.decode(ListVerificationsResponseDataItemIdentityDocumentStatus.self, forKey: .status)
        self.type = try container.decode(ListVerificationsResponseDataItemIdentityDocumentType.self, forKey: .type)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.country, forKey: .country)
        try container.encode(self.status, forKey: .status)
        try container.encode(self.type, forKey: .type)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case country
        case status
        case type
    }
}
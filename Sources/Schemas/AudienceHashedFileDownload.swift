import Foundation

public struct AudienceHashedFileDownload: Codable, Hashable, Sendable {
    /// Hashed row counts keyed by uppercase ISO 3166-1 alpha-2 country code (or `UNKNOWN` when absent).
    public let countsByCountry: [String: JSONValue]
    /// When `url` expires, as an ISO 8601 timestamp.
    public let expiresAt: String
    /// Suggested filename for the downloaded CSV.
    public let filename: String
    /// Column layout of the hashed CSV (`sha256_customer_list`: `email,phone,fn,ln,ct,st,zip,country`).
    public let format: AudienceHashedFileDownloadFormat
    /// Intended use for this hashed customer list: `targeting`, `lookalike_seed`, or `exclusion`.
    public let purpose: AudienceHashedFileDownloadPurpose
    /// Deduplicated hashed rows in the CSV.
    public let rowCount: Double
    /// Short-lived presigned download URL for the SHA-256 hashed customer list CSV. Expires in 15 minutes.
    public let url: String
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        countsByCountry: [String: JSONValue],
        expiresAt: String,
        filename: String,
        format: AudienceHashedFileDownloadFormat,
        purpose: AudienceHashedFileDownloadPurpose,
        rowCount: Double,
        url: String,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.countsByCountry = countsByCountry
        self.expiresAt = expiresAt
        self.filename = filename
        self.format = format
        self.purpose = purpose
        self.rowCount = rowCount
        self.url = url
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.countsByCountry = try container.decode([String: JSONValue].self, forKey: .countsByCountry)
        self.expiresAt = try container.decode(String.self, forKey: .expiresAt)
        self.filename = try container.decode(String.self, forKey: .filename)
        self.format = try container.decode(AudienceHashedFileDownloadFormat.self, forKey: .format)
        self.purpose = try container.decode(AudienceHashedFileDownloadPurpose.self, forKey: .purpose)
        self.rowCount = try container.decode(Double.self, forKey: .rowCount)
        self.url = try container.decode(String.self, forKey: .url)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.countsByCountry, forKey: .countsByCountry)
        try container.encode(self.expiresAt, forKey: .expiresAt)
        try container.encode(self.filename, forKey: .filename)
        try container.encode(self.format, forKey: .format)
        try container.encode(self.purpose, forKey: .purpose)
        try container.encode(self.rowCount, forKey: .rowCount)
        try container.encode(self.url, forKey: .url)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case countsByCountry = "counts_by_country"
        case expiresAt = "expires_at"
        case filename
        case format
        case purpose
        case rowCount = "row_count"
        case url
    }
}
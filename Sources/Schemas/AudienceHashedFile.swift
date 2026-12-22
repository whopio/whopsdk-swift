import Foundation

public struct AudienceHashedFile: Codable, Hashable, Sendable {
    /// When the hashed CSV was last built, as an ISO 8601 timestamp.
    public let builtAt: Nullable<String>
    /// Hashed row counts keyed by uppercase ISO 3166-1 alpha-2 country code (or `UNKNOWN` when absent).
    public let countsByCountry: [String: JSONValue]
    /// Column layout of the hashed CSV (`sha256_customer_list`: `email,phone,fn,ln,ct,st,zip,country`).
    public let format: AudienceHashedFileFormat
    /// Intended use for this hashed customer list: `targeting`, `lookalike_seed`, or `exclusion`.
    public let purpose: AudienceHashedFilePurpose
    /// Whether a downloadable SHA-256 hashed customer list CSV is built and meets the privacy floor.
    public let ready: Bool
    /// Hashed rows in the CSV after exact-line deduplication of the first 2,000,000 unique lines (later rows are kept as written).
    public let rowCount: Double
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        builtAt: Nullable<String>,
        countsByCountry: [String: JSONValue],
        format: AudienceHashedFileFormat,
        purpose: AudienceHashedFilePurpose,
        ready: Bool,
        rowCount: Double,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.builtAt = builtAt
        self.countsByCountry = countsByCountry
        self.format = format
        self.purpose = purpose
        self.ready = ready
        self.rowCount = rowCount
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.builtAt = try container.decode(Nullable<String>.self, forKey: .builtAt)
        self.countsByCountry = try container.decode([String: JSONValue].self, forKey: .countsByCountry)
        self.format = try container.decode(AudienceHashedFileFormat.self, forKey: .format)
        self.purpose = try container.decode(AudienceHashedFilePurpose.self, forKey: .purpose)
        self.ready = try container.decode(Bool.self, forKey: .ready)
        self.rowCount = try container.decode(Double.self, forKey: .rowCount)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.builtAt, forKey: .builtAt)
        try container.encode(self.countsByCountry, forKey: .countsByCountry)
        try container.encode(self.format, forKey: .format)
        try container.encode(self.purpose, forKey: .purpose)
        try container.encode(self.ready, forKey: .ready)
        try container.encode(self.rowCount, forKey: .rowCount)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case builtAt = "built_at"
        case countsByCountry = "counts_by_country"
        case format
        case purpose
        case ready
        case rowCount = "row_count"
    }
}
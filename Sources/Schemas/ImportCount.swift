import Foundation

public struct ImportCount: Codable, Hashable, Sendable {
    /// Records newly added.
    public let created: Int
    /// Records that could not be imported. See `errors`.
    public let failed: Int
    /// Records left as they were: already imported, or without the data needed to import them.
    public let skipped: Int
    /// Records the source reported for this type.
    public let total: Int
    /// The data type these counts are for.
    public let type: ImportCountType
    /// Records that already existed and were updated.
    public let updated: Int
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        created: Int,
        failed: Int,
        skipped: Int,
        total: Int,
        type: ImportCountType,
        updated: Int,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.created = created
        self.failed = failed
        self.skipped = skipped
        self.total = total
        self.type = type
        self.updated = updated
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.created = try container.decode(Int.self, forKey: .created)
        self.failed = try container.decode(Int.self, forKey: .failed)
        self.skipped = try container.decode(Int.self, forKey: .skipped)
        self.total = try container.decode(Int.self, forKey: .total)
        self.type = try container.decode(ImportCountType.self, forKey: .type)
        self.updated = try container.decode(Int.self, forKey: .updated)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.created, forKey: .created)
        try container.encode(self.failed, forKey: .failed)
        try container.encode(self.skipped, forKey: .skipped)
        try container.encode(self.total, forKey: .total)
        try container.encode(self.type, forKey: .type)
        try container.encode(self.updated, forKey: .updated)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case created
        case failed
        case skipped
        case total
        case type
        case updated
    }
}
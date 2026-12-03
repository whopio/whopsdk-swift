import Foundation

public struct TeamReports: Codable, Hashable, Sendable {
    /// How many team members report directly, with no manager in between.
    public let directCount: Int
    /// How many team members report at every level, directly or through a manager in between.
    public let totalCount: Int
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        directCount: Int,
        totalCount: Int,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.directCount = directCount
        self.totalCount = totalCount
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.directCount = try container.decode(Int.self, forKey: .directCount)
        self.totalCount = try container.decode(Int.self, forKey: .totalCount)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.directCount, forKey: .directCount)
        try container.encode(self.totalCount, forKey: .totalCount)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case directCount = "direct_count"
        case totalCount = "total_count"
    }
}
import Foundation

public struct ImportFailure: Codable, Hashable, Sendable {
    /// Why the record was not imported.
    public let message: String
    /// The record's ID in the source.
    public let sourceId: String
    /// The data type of the record that failed.
    public let type: ImportFailureType
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        message: String,
        sourceId: String,
        type: ImportFailureType,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.message = message
        self.sourceId = sourceId
        self.type = type
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.message = try container.decode(String.self, forKey: .message)
        self.sourceId = try container.decode(String.self, forKey: .sourceId)
        self.type = try container.decode(ImportFailureType.self, forKey: .type)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.message, forKey: .message)
        try container.encode(self.sourceId, forKey: .sourceId)
        try container.encode(self.type, forKey: .type)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case message
        case sourceId = "source_id"
        case type
    }
}
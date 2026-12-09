import Foundation

public struct DomainPixelAuditRecording: Codable, Hashable, Sendable {
    /// How long the recording runs, in seconds.
    public let durationSeconds: Double
    /// The ID fixes use to point at this recording.
    public let id: String
    /// A link to the recording's browser events as JSON, valid for an hour.
    public let url: String
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        durationSeconds: Double,
        id: String,
        url: String,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.durationSeconds = durationSeconds
        self.id = id
        self.url = url
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.durationSeconds = try container.decode(Double.self, forKey: .durationSeconds)
        self.id = try container.decode(String.self, forKey: .id)
        self.url = try container.decode(String.self, forKey: .url)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.durationSeconds, forKey: .durationSeconds)
        try container.encode(self.id, forKey: .id)
        try container.encode(self.url, forKey: .url)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case durationSeconds = "duration_seconds"
        case id
        case url
    }
}
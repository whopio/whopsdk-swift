import Foundation

/// The period that answered, with the bounds of its data.
public struct StatsPeriod: Codable, Hashable, Sendable {
    /// Start of the period, as an ISO 8601 timestamp. `null` for `all_time`.
    public let from: Nullable<String>
    /// The `period` you passed, or `previous_period` or `previous_year` for the comparison. `null` with `from` and `to`.
    public let key: Nullable<String>
    /// IANA time zone of the bounds of the period.
    public let timeZone: String
    /// End of the period, as an ISO 8601 timestamp.
    public let to: String
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        from: Nullable<String>,
        key: Nullable<String>,
        timeZone: String,
        to: String,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.from = from
        self.key = key
        self.timeZone = timeZone
        self.to = to
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.from = try container.decode(Nullable<String>.self, forKey: .from)
        self.key = try container.decode(Nullable<String>.self, forKey: .key)
        self.timeZone = try container.decode(String.self, forKey: .timeZone)
        self.to = try container.decode(String.self, forKey: .to)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.from, forKey: .from)
        try container.encode(self.key, forKey: .key)
        try container.encode(self.timeZone, forKey: .timeZone)
        try container.encode(self.to, forKey: .to)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case from
        case key
        case timeZone = "time_zone"
        case to
    }
}
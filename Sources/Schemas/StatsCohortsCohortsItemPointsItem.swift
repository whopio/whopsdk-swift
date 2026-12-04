import Foundation

public struct StatsCohortsCohortsItemPointsItem: Codable, Hashable, Sendable {
    /// Whole intervals since the start of the cohort.
    public let age: Int
    /// Whether the age has ended. The value of an age that has not ended can still grow.
    public let complete: Bool
    /// Start of the age, as an ISO 8601 timestamp in UTC.
    public let from: String
    /// End of the age, as an ISO 8601 timestamp in UTC.
    public let to: String
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        age: Int,
        complete: Bool,
        from: String,
        to: String,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.age = age
        self.complete = complete
        self.from = from
        self.to = to
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.age = try container.decode(Int.self, forKey: .age)
        self.complete = try container.decode(Bool.self, forKey: .complete)
        self.from = try container.decode(String.self, forKey: .from)
        self.to = try container.decode(String.self, forKey: .to)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.age, forKey: .age)
        try container.encode(self.complete, forKey: .complete)
        try container.encode(self.from, forKey: .from)
        try container.encode(self.to, forKey: .to)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case age
        case complete
        case from
        case to
    }
}
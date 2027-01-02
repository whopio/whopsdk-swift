import Foundation

public struct CreateOidcTrustsRequestSubjectPatternsItem: Codable, Hashable, Sendable {
    /// How `value` is compared with the token's `sub`. `exact` requires the same string. `wildcard` lets `*` match any run of characters and `?` one character, and `\` escapes the next character.
    public let match: CreateOidcTrustsRequestSubjectPatternsItemMatch
    /// The subject to accept, for example `repo:shinetime/deploy:ref:refs/heads/main`.
    public let value: String
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        match: CreateOidcTrustsRequestSubjectPatternsItemMatch,
        value: String,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.match = match
        self.value = value
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.match = try container.decode(CreateOidcTrustsRequestSubjectPatternsItemMatch.self, forKey: .match)
        self.value = try container.decode(String.self, forKey: .value)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.match, forKey: .match)
        try container.encode(self.value, forKey: .value)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case match
        case value
    }
}
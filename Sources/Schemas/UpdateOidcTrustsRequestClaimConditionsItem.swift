import Foundation

public struct UpdateOidcTrustsRequestClaimConditionsItem: Codable, Hashable, Sendable {
    /// The name of the token claim to check, for example `repository_owner`.
    public let claim: String
    /// How each value is compared with the claim. `exact` requires the same string. `wildcard` lets `*` match any run of characters and `?` one character, and `\` escapes the next character.
    public let match: UpdateOidcTrustsRequestClaimConditionsItemMatch
    /// Values the claim may have. The claim matches when it matches any one of them.
    public let values: [String]
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        claim: String,
        match: UpdateOidcTrustsRequestClaimConditionsItemMatch,
        values: [String],
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.claim = claim
        self.match = match
        self.values = values
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.claim = try container.decode(String.self, forKey: .claim)
        self.match = try container.decode(UpdateOidcTrustsRequestClaimConditionsItemMatch.self, forKey: .match)
        self.values = try container.decode([String].self, forKey: .values)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.claim, forKey: .claim)
        try container.encode(self.match, forKey: .match)
        try container.encode(self.values, forKey: .values)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case claim
        case match
        case values
    }
}
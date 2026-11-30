import Foundation

public struct CreateSuspensionAppealsRequestSuspensionAppealSubmissionAccountsItem: Codable, Hashable, Sendable {
    public let id: String
    public let suspendedAt: String
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        id: String,
        suspendedAt: String,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.id = id
        self.suspendedAt = suspendedAt
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.id = try container.decode(String.self, forKey: .id)
        self.suspendedAt = try container.decode(String.self, forKey: .suspendedAt)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.id, forKey: .id)
        try container.encode(self.suspendedAt, forKey: .suspendedAt)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case id
        case suspendedAt = "suspended_at"
    }
}
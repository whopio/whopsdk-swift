import Foundation

public struct LivestreamRecapMessage: Codable, Hashable, Sendable {
    /// Message text, with whitespace collapsed and cut to at most 280 characters.
    public let content: String
    /// ID of the chat message.
    public let id: String
    /// Display name of the person who sent the message. `null` when their account no longer exists.
    public let userName: Nullable<String>
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        content: String,
        id: String,
        userName: Nullable<String>,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.content = content
        self.id = id
        self.userName = userName
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.content = try container.decode(String.self, forKey: .content)
        self.id = try container.decode(String.self, forKey: .id)
        self.userName = try container.decode(Nullable<String>.self, forKey: .userName)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.content, forKey: .content)
        try container.encode(self.id, forKey: .id)
        try container.encode(self.userName, forKey: .userName)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case content
        case id
        case userName = "user_name"
    }
}
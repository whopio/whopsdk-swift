import Foundation

public struct AiChatMessage: Codable, Hashable, Sendable {
    /// ID of the AI chat that the message belongs to, prefixed `aich_`.
    public let aiChatId: String
    /// When the message was sent, as an ISO 8601 timestamp.
    public let createdAt: String
    /// ID of the message, prefixed `msg_`.
    public let id: String
    /// Who sent the message.
    public let role: AiChatMessageRole
    /// Text of the message. `null` when the message has no text.
    public let text: Nullable<String>
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        aiChatId: String,
        createdAt: String,
        id: String,
        role: AiChatMessageRole,
        text: Nullable<String>,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.aiChatId = aiChatId
        self.createdAt = createdAt
        self.id = id
        self.role = role
        self.text = text
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.aiChatId = try container.decode(String.self, forKey: .aiChatId)
        self.createdAt = try container.decode(String.self, forKey: .createdAt)
        self.id = try container.decode(String.self, forKey: .id)
        self.role = try container.decode(AiChatMessageRole.self, forKey: .role)
        self.text = try container.decode(Nullable<String>.self, forKey: .text)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.aiChatId, forKey: .aiChatId)
        try container.encode(self.createdAt, forKey: .createdAt)
        try container.encode(self.id, forKey: .id)
        try container.encode(self.role, forKey: .role)
        try container.encode(self.text, forKey: .text)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case aiChatId = "ai_chat_id"
        case createdAt = "created_at"
        case id
        case role
        case text
    }
}
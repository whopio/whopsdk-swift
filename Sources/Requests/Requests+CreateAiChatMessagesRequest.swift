import Foundation

extension Requests {
    public struct CreateAiChatMessagesRequest: Codable, Hashable, Sendable {
        /// The AI chat to send a message to, prefixed `aich_`.
        public let aiChatId: String
        /// Text of the message to send to the AI agent.
        public let text: String
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            aiChatId: String,
            text: String,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.aiChatId = aiChatId
            self.text = text
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.aiChatId = try container.decode(String.self, forKey: .aiChatId)
            self.text = try container.decode(String.self, forKey: .text)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encode(self.aiChatId, forKey: .aiChatId)
            try container.encode(self.text, forKey: .text)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case aiChatId = "ai_chat_id"
            case text
        }
    }
}
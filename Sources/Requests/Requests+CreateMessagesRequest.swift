import Foundation

extension Requests {
    public struct CreateMessagesRequest: Codable, Hashable, Sendable {
        /// Files to attach to the message.
        public let attachments: [CreateMessagesRequestAttachmentsItem]?
        /// Generate previews for URLs in content. Mutually exclusive with link_previews.
        public let autoDetectLinks: Bool?
        /// Public channel ID, or an experience ID for experience chat. A livestream ID, prefixed `lfeed_`, sends the message to the chat of that livestream.
        public let channelId: String
        /// Markdown content. May be empty when the message contains media or a poll.
        public let content: String
        /// Send this message as an email from this email address. The customer does not see it in the chat. Pass the address, like `support@example.com`, or its ID, prefixed `emaddr_`.
        public let emailAddress: String?
        /// Mail `content` to the customer as a handwritten card. The customer does not see it in the chat. Works only in a support chat, with up to 500 characters and no emoji. The text can't be edited later. The account pays $3 with its `handwritten_cards_payment_method` preference, and gets a refund if the card can't be mailed. Requires `payment:manage`.
        public let externalMessage: CreateMessagesRequestExternalMessage?
        /// Up to 10 GIFs to attach. URLs must use HTTPS on static.klipy.com, static1.klipy.com, or static2.klipy.com. Omit to preserve on edit; an empty list clears them.
        public let gifs: [CreateMessagesRequestGifsItem]?
        /// Optional, for clients that show a message before the server confirms it. Use `post_` followed by 22 Base58 characters. Omit to generate an ID. Reuse the same ID and `Idempotency-Key` when retrying a send.
        public let id: String?
        /// Explicit URLs for the server to preview.
        public let linkPreviews: [CreateMessagesRequestLinkPreviewsItem]?
        public let poll: CreateMessagesRequestPoll?
        /// A live message in the same channel to reply to.
        public let replyingToMessageId: String?
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            attachments: [CreateMessagesRequestAttachmentsItem]? = nil,
            autoDetectLinks: Bool? = nil,
            channelId: String,
            content: String,
            emailAddress: String? = nil,
            externalMessage: CreateMessagesRequestExternalMessage? = nil,
            gifs: [CreateMessagesRequestGifsItem]? = nil,
            id: String? = nil,
            linkPreviews: [CreateMessagesRequestLinkPreviewsItem]? = nil,
            poll: CreateMessagesRequestPoll? = nil,
            replyingToMessageId: String? = nil,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.attachments = attachments
            self.autoDetectLinks = autoDetectLinks
            self.channelId = channelId
            self.content = content
            self.emailAddress = emailAddress
            self.externalMessage = externalMessage
            self.gifs = gifs
            self.id = id
            self.linkPreviews = linkPreviews
            self.poll = poll
            self.replyingToMessageId = replyingToMessageId
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.attachments = try container.decodeIfPresent([CreateMessagesRequestAttachmentsItem].self, forKey: .attachments)
            self.autoDetectLinks = try container.decodeIfPresent(Bool.self, forKey: .autoDetectLinks)
            self.channelId = try container.decode(String.self, forKey: .channelId)
            self.content = try container.decode(String.self, forKey: .content)
            self.emailAddress = try container.decodeIfPresent(String.self, forKey: .emailAddress)
            self.externalMessage = try container.decodeIfPresent(CreateMessagesRequestExternalMessage.self, forKey: .externalMessage)
            self.gifs = try container.decodeIfPresent([CreateMessagesRequestGifsItem].self, forKey: .gifs)
            self.id = try container.decodeIfPresent(String.self, forKey: .id)
            self.linkPreviews = try container.decodeIfPresent([CreateMessagesRequestLinkPreviewsItem].self, forKey: .linkPreviews)
            self.poll = try container.decodeIfPresent(CreateMessagesRequestPoll.self, forKey: .poll)
            self.replyingToMessageId = try container.decodeIfPresent(String.self, forKey: .replyingToMessageId)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encodeIfPresent(self.attachments, forKey: .attachments)
            try container.encodeIfPresent(self.autoDetectLinks, forKey: .autoDetectLinks)
            try container.encode(self.channelId, forKey: .channelId)
            try container.encode(self.content, forKey: .content)
            try container.encodeIfPresent(self.emailAddress, forKey: .emailAddress)
            try container.encodeIfPresent(self.externalMessage, forKey: .externalMessage)
            try container.encodeIfPresent(self.gifs, forKey: .gifs)
            try container.encodeIfPresent(self.id, forKey: .id)
            try container.encodeIfPresent(self.linkPreviews, forKey: .linkPreviews)
            try container.encodeIfPresent(self.poll, forKey: .poll)
            try container.encodeIfPresent(self.replyingToMessageId, forKey: .replyingToMessageId)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case attachments
            case autoDetectLinks = "auto_detect_links"
            case channelId = "channel_id"
            case content
            case emailAddress = "email_address"
            case externalMessage = "external_message"
            case gifs
            case id
            case linkPreviews = "link_previews"
            case poll
            case replyingToMessageId = "replying_to_message_id"
        }
    }
}
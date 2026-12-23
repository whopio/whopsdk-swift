import Foundation

public struct CreateSessionCardsResponse: Codable, Hashable, Sendable {
    /// The ID of the card, prefixed `icrd_`.
    public let cardId: String
    /// The type of this object. Always `card_session`.
    public let object: CreateSessionCardsResponseObject
    /// The Basis Theory token that holds the card details.
    public let session: CreateSessionCardsResponseSession
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        cardId: String,
        object: CreateSessionCardsResponseObject,
        session: CreateSessionCardsResponseSession,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.cardId = cardId
        self.object = object
        self.session = session
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.cardId = try container.decode(String.self, forKey: .cardId)
        self.object = try container.decode(CreateSessionCardsResponseObject.self, forKey: .object)
        self.session = try container.decode(CreateSessionCardsResponseSession.self, forKey: .session)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.cardId, forKey: .cardId)
        try container.encode(self.object, forKey: .object)
        try container.encode(self.session, forKey: .session)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case cardId = "card_id"
        case object
        case session
    }
}
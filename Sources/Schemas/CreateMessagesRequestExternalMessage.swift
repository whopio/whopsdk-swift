import Foundation

/// Mail `content` to the customer as a handwritten card. The customer does not see it in the chat. Works only in a support chat, with up to 500 characters and no emoji. The text can't be edited later. The account pays $3 with its `handwritten_cards_payment_method` preference, and gets a refund if the card can't be mailed. Requires `payment:manage`.
public struct CreateMessagesRequestExternalMessage: Codable, Hashable, Sendable {
    /// The design for the front of the card: a product ID from `GET /products?account_id=biz_bCrnmdXBrGX4vB`, prefixed `prod_`.
    public let designId: String
    /// The address to mail the card to, from `GET /mailing_addresses?member_id=`, prefixed `ma_`.
    public let mailingAddressId: String
    /// Always `handwritten_card`.
    public let object: CreateMessagesRequestExternalMessageObject
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        designId: String,
        mailingAddressId: String,
        object: CreateMessagesRequestExternalMessageObject,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.designId = designId
        self.mailingAddressId = mailingAddressId
        self.object = object
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.designId = try container.decode(String.self, forKey: .designId)
        self.mailingAddressId = try container.decode(String.self, forKey: .mailingAddressId)
        self.object = try container.decode(CreateMessagesRequestExternalMessageObject.self, forKey: .object)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.designId, forKey: .designId)
        try container.encode(self.mailingAddressId, forKey: .mailingAddressId)
        try container.encode(self.object, forKey: .object)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case designId = "design_id"
        case mailingAddressId = "mailing_address_id"
        case object
    }
}
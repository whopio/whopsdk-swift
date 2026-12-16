import Foundation

/// The card image on the hosted card application of this account and its subaccounts, in place of the Whop Card, replaced as a whole. Pass a JSON object containing an `id` from [Create File](/api-reference/files/create-file). Use a PNG, JPEG or WebP of at most 5 MB. It is cropped to the card's 330:208 shape, so 1320 × 832 pixels fits best. Pass `null` to remove it, so the account shows its parent's image or the Whop Card. The account needs custom cards turned on by Whop first. Until then, setting an image is refused. Requires the `payout:account:update` scope on your API key.
public struct UpdatePreferencesRequestCardApplicationImage: Codable, Hashable, Sendable {
    /// The ID of an uploaded file, prefixed `file_`.
    public let id: String
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        id: String,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.id = id
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.id = try container.decode(String.self, forKey: .id)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.id, forKey: .id)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case id
    }
}
import Foundation

public struct UpdatePaymentsRequestLineItemsItem: Codable, Hashable, Sendable {
    /// A line already on the payment to keep, prefixed `li_`.
    public let id: String?
    /// A line to add. Each product holds one added line, so a new line for the same product replaces it.
    public let variant: UpdatePaymentsRequestLineItemsItemVariant?
    /// Variant ID, prefixed `plan_`, to move the line with this `id` to. Only on a paid payment that isn't `card_present`.
    public let variantId: String?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        id: String? = nil,
        variant: UpdatePaymentsRequestLineItemsItemVariant? = nil,
        variantId: String? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.id = id
        self.variant = variant
        self.variantId = variantId
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.id = try container.decodeIfPresent(String.self, forKey: .id)
        self.variant = try container.decodeIfPresent(UpdatePaymentsRequestLineItemsItemVariant.self, forKey: .variant)
        self.variantId = try container.decodeIfPresent(String.self, forKey: .variantId)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.id, forKey: .id)
        try container.encodeIfPresent(self.variant, forKey: .variant)
        try container.encodeIfPresent(self.variantId, forKey: .variantId)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case id
        case variant
        case variantId = "variant_id"
    }
}
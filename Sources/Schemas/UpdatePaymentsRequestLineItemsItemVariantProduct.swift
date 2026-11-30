import Foundation

/// Product for the line, matched by `external_identifier`. Created hidden if it doesn't exist. An existing product must be hidden.
public struct UpdatePaymentsRequestLineItemsItemVariantProduct: Codable, Hashable, Sendable {
    /// Your identifier for the product.
    public let externalIdentifier: String
    /// Product name, shown as the line's label on the receipt.
    public let title: String
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        externalIdentifier: String,
        title: String,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.externalIdentifier = externalIdentifier
        self.title = title
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.externalIdentifier = try container.decode(String.self, forKey: .externalIdentifier)
        self.title = try container.decode(String.self, forKey: .title)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.externalIdentifier, forKey: .externalIdentifier)
        try container.encode(self.title, forKey: .title)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case externalIdentifier = "external_identifier"
        case title
    }
}
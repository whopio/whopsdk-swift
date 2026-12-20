import Foundation

public struct AccountDefaultProductTaxCode: Codable, Hashable, Sendable {
    /// Product tax code ID, prefixed `ptc_`.
    public let id: String
    /// Name of the tax code.
    public let name: String
    /// Kind of product the tax code applies to.
    public let productType: AccountDefaultProductTaxCodeProductType
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        id: String,
        name: String,
        productType: AccountDefaultProductTaxCodeProductType,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.id = id
        self.name = name
        self.productType = productType
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.id = try container.decode(String.self, forKey: .id)
        self.name = try container.decode(String.self, forKey: .name)
        self.productType = try container.decode(AccountDefaultProductTaxCodeProductType.self, forKey: .productType)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.id, forKey: .id)
        try container.encode(self.name, forKey: .name)
        try container.encode(self.productType, forKey: .productType)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case id
        case name
        case productType = "product_type"
    }
}
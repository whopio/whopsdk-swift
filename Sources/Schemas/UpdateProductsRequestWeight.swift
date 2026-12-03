import Foundation

/// Weight of one item, excluding packaging. Replaces the whole weight. Send `null` to clear it.
public struct UpdateProductsRequestWeight: Codable, Hashable, Sendable {
    /// Unit of weight.
    public let unit: UpdateProductsRequestWeightUnit
    /// Weight in the specified unit, with up to six decimal places.
    public let value: Double
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        unit: UpdateProductsRequestWeightUnit,
        value: Double,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.unit = unit
        self.value = value
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.unit = try container.decode(UpdateProductsRequestWeightUnit.self, forKey: .unit)
        self.value = try container.decode(Double.self, forKey: .value)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.unit, forKey: .unit)
        try container.encode(self.value, forKey: .value)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case unit
        case value
    }
}
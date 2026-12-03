import Foundation

/// Dimensions of one item, excluding packaging. Replaces all dimensions. Send `null` to clear them.
public struct CreateProductsRequestDimensions: Codable, Hashable, Sendable {
    /// Item height in the specified unit.
    public let height: Double
    /// Item length in the specified unit.
    public let length: Double
    /// Unit for length, width, and height.
    public let unit: CreateProductsRequestDimensionsUnit
    /// Item width in the specified unit.
    public let width: Double
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        height: Double,
        length: Double,
        unit: CreateProductsRequestDimensionsUnit,
        width: Double,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.height = height
        self.length = length
        self.unit = unit
        self.width = width
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.height = try container.decode(Double.self, forKey: .height)
        self.length = try container.decode(Double.self, forKey: .length)
        self.unit = try container.decode(CreateProductsRequestDimensionsUnit.self, forKey: .unit)
        self.width = try container.decode(Double.self, forKey: .width)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.height, forKey: .height)
        try container.encode(self.length, forKey: .length)
        try container.encode(self.unit, forKey: .unit)
        try container.encode(self.width, forKey: .width)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case height
        case length
        case unit
        case width
    }
}
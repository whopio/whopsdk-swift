import Foundation

public struct CreateQuoteShipmentsRequestParcel: Codable, Hashable, Sendable {
    public let dimensionUnit: CreateQuoteShipmentsRequestParcelDimensionUnit
    public let height: Double?
    public let length: Double
    /// Defaults to `box`. A `poly_mailer` needs no `height`.
    public let packageType: CreateQuoteShipmentsRequestParcelPackageType?
    public let weight: Double
    public let weightUnit: CreateQuoteShipmentsRequestParcelWeightUnit
    public let width: Double
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        dimensionUnit: CreateQuoteShipmentsRequestParcelDimensionUnit,
        height: Double? = nil,
        length: Double,
        packageType: CreateQuoteShipmentsRequestParcelPackageType? = nil,
        weight: Double,
        weightUnit: CreateQuoteShipmentsRequestParcelWeightUnit,
        width: Double,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.dimensionUnit = dimensionUnit
        self.height = height
        self.length = length
        self.packageType = packageType
        self.weight = weight
        self.weightUnit = weightUnit
        self.width = width
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.dimensionUnit = try container.decode(CreateQuoteShipmentsRequestParcelDimensionUnit.self, forKey: .dimensionUnit)
        self.height = try container.decodeIfPresent(Double.self, forKey: .height)
        self.length = try container.decode(Double.self, forKey: .length)
        self.packageType = try container.decodeIfPresent(CreateQuoteShipmentsRequestParcelPackageType.self, forKey: .packageType)
        self.weight = try container.decode(Double.self, forKey: .weight)
        self.weightUnit = try container.decode(CreateQuoteShipmentsRequestParcelWeightUnit.self, forKey: .weightUnit)
        self.width = try container.decode(Double.self, forKey: .width)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.dimensionUnit, forKey: .dimensionUnit)
        try container.encodeIfPresent(self.height, forKey: .height)
        try container.encode(self.length, forKey: .length)
        try container.encodeIfPresent(self.packageType, forKey: .packageType)
        try container.encode(self.weight, forKey: .weight)
        try container.encode(self.weightUnit, forKey: .weightUnit)
        try container.encode(self.width, forKey: .width)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case dimensionUnit = "dimension_unit"
        case height
        case length
        case packageType = "package_type"
        case weight
        case weightUnit = "weight_unit"
        case width
    }
}
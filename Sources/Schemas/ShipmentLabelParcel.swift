import Foundation

public struct ShipmentLabelParcel: Codable, Hashable, Sendable {
    /// The unit of `length`, `width` and `height`.
    public let dimensionUnit: ShipmentLabelParcelDimensionUnit
    /// The parcel's height.
    public let height: Double
    /// The parcel's length.
    public let length: Double
    /// How the parcel is packed. A `poly_mailer` sent without a `height` is rated at the carriers' minimum height.
    public let packageType: ShipmentLabelParcelPackageType
    /// The parcel's weight.
    public let weight: Double
    /// The unit of `weight`.
    public let weightUnit: ShipmentLabelParcelWeightUnit
    /// The parcel's width.
    public let width: Double
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        dimensionUnit: ShipmentLabelParcelDimensionUnit,
        height: Double,
        length: Double,
        packageType: ShipmentLabelParcelPackageType,
        weight: Double,
        weightUnit: ShipmentLabelParcelWeightUnit,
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
        self.dimensionUnit = try container.decode(ShipmentLabelParcelDimensionUnit.self, forKey: .dimensionUnit)
        self.height = try container.decode(Double.self, forKey: .height)
        self.length = try container.decode(Double.self, forKey: .length)
        self.packageType = try container.decode(ShipmentLabelParcelPackageType.self, forKey: .packageType)
        self.weight = try container.decode(Double.self, forKey: .weight)
        self.weightUnit = try container.decode(ShipmentLabelParcelWeightUnit.self, forKey: .weightUnit)
        self.width = try container.decode(Double.self, forKey: .width)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.dimensionUnit, forKey: .dimensionUnit)
        try container.encode(self.height, forKey: .height)
        try container.encode(self.length, forKey: .length)
        try container.encode(self.packageType, forKey: .packageType)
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
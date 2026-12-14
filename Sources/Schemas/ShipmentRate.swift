import Foundation

public struct ShipmentRate: Codable, Hashable, Sendable {
    /// What the payer pays for the label.
    public let amount: Money
    /// The carrier, such as `USPS`.
    public let carrier: String
    /// Estimated days in transit. `null` when the carrier gives no estimate.
    public let estimatedDays: Nullable<Int>
    /// The rate id, prefixed `rate_`. Pass it as `label.rate_id` to create or update a shipment within 30 minutes.
    public let id: String
    /// The rate as a person reads it, such as `USPS Ground Advantage`.
    public let name: String
    /// The carrier's own name for the service, such as `GroundAdvantage`.
    public let service: String
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        amount: Money,
        carrier: String,
        estimatedDays: Nullable<Int>,
        id: String,
        name: String,
        service: String,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.amount = amount
        self.carrier = carrier
        self.estimatedDays = estimatedDays
        self.id = id
        self.name = name
        self.service = service
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.amount = try container.decode(Money.self, forKey: .amount)
        self.carrier = try container.decode(String.self, forKey: .carrier)
        self.estimatedDays = try container.decode(Nullable<Int>.self, forKey: .estimatedDays)
        self.id = try container.decode(String.self, forKey: .id)
        self.name = try container.decode(String.self, forKey: .name)
        self.service = try container.decode(String.self, forKey: .service)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.amount, forKey: .amount)
        try container.encode(self.carrier, forKey: .carrier)
        try container.encode(self.estimatedDays, forKey: .estimatedDays)
        try container.encode(self.id, forKey: .id)
        try container.encode(self.name, forKey: .name)
        try container.encode(self.service, forKey: .service)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case amount
        case carrier
        case estimatedDays = "estimated_days"
        case id
        case name
        case service
    }
}
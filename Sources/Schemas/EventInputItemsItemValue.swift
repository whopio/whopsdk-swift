import Foundation

/// What the line is worth for all its units, in the kind and the unit of the event's `value`.
public struct EventInputItemsItemValue: Codable, Hashable, Sendable {
    /// The amount, in `unit`. Money is in major units, so 29.99 USD is `29.99`.
    public let amount: Double
    /// What the amount measures. Use `currency` for money.
    public let kind: EventInputItemsItemValueKind
    /// The unit of `amount`. Money takes an ISO 4217 currency code, such as `USD`. A `count` takes the thing counted in the singular, such as `seat`. Each other kind takes one of its units, such as `second`, `meter`, `byte`, `gram`, `joule`, `liter` or `square_meter`.
    public let unit: String
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        amount: Double,
        kind: EventInputItemsItemValueKind,
        unit: String,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.amount = amount
        self.kind = kind
        self.unit = unit
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.amount = try container.decode(Double.self, forKey: .amount)
        self.kind = try container.decode(EventInputItemsItemValueKind.self, forKey: .kind)
        self.unit = try container.decode(String.self, forKey: .unit)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.amount, forKey: .amount)
        try container.encode(self.kind, forKey: .kind)
        try container.encode(self.unit, forKey: .unit)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case amount
        case kind
        case unit
    }
}
import Foundation

/// Takes a percentage off.
public struct PaymentRegisterDiscountPercentage: Codable, Hashable, Sendable {
    /// The percentage taken off. It must be more than 0 and at most 100. Whop rounds the amount to the smallest unit of the currency, half up.
    public let percentage: Double
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        percentage: Double,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.percentage = percentage
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.percentage = try container.decode(Double.self, forKey: .percentage)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.percentage, forKey: .percentage)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case percentage
    }
}
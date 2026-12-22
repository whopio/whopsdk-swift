import Foundation

public struct PaymentRuleCheckShare: Codable, Hashable, Sendable {
    /// How many payments in this sample had a result for this check. At most 1,000.
    public let count: Int
    /// How many of those payments had a Not available result.
    public let unavailableCount: Int
    /// The fraction of this sample whose bank result is Not available. A number from 0 to 1. `null` when `count` is under 50.
    public let unavailableShare: Nullable<Double>
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        count: Int,
        unavailableCount: Int,
        unavailableShare: Nullable<Double>,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.count = count
        self.unavailableCount = unavailableCount
        self.unavailableShare = unavailableShare
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.count = try container.decode(Int.self, forKey: .count)
        self.unavailableCount = try container.decode(Int.self, forKey: .unavailableCount)
        self.unavailableShare = try container.decode(Nullable<Double>.self, forKey: .unavailableShare)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.count, forKey: .count)
        try container.encode(self.unavailableCount, forKey: .unavailableCount)
        try container.encode(self.unavailableShare, forKey: .unavailableShare)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case count
        case unavailableCount = "unavailable_count"
        case unavailableShare = "unavailable_share"
    }
}
import Foundation

/// Pass exactly one of `tracking_number` or `rate_id`.
public struct UpdateShipmentsRequestLabel: Codable, Hashable, Sendable {
    /// Rate ID from Create Shipment Quote, prefixed `rate_`. The rate expires after 30 minutes.
    public let rateId: String?
    /// Carrier tracking number for an external label.
    public let trackingNumber: String?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        rateId: String? = nil,
        trackingNumber: String? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.rateId = rateId
        self.trackingNumber = trackingNumber
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.rateId = try container.decodeIfPresent(String.self, forKey: .rateId)
        self.trackingNumber = try container.decodeIfPresent(String.self, forKey: .trackingNumber)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.rateId, forKey: .rateId)
        try container.encodeIfPresent(self.trackingNumber, forKey: .trackingNumber)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case rateId = "rate_id"
        case trackingNumber = "tracking_number"
    }
}
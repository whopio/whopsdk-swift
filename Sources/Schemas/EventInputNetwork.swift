import Foundation

/// The client's connection, as the client rates it. Whop sets the IP address and the location from the request.
public struct EventInputNetwork: Codable, Hashable, Sendable {
    /// The download speed that the client estimates, in megabits per second.
    public let downlinkMbps: Double?
    /// The class of the connection, as the Network Information API reports it.
    public let effectiveType: EventInputNetworkEffectiveType?
    /// The round-trip time that the client estimates, in milliseconds.
    public let rttMs: Int?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        downlinkMbps: Double? = nil,
        effectiveType: EventInputNetworkEffectiveType? = nil,
        rttMs: Int? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.downlinkMbps = downlinkMbps
        self.effectiveType = effectiveType
        self.rttMs = rttMs
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.downlinkMbps = try container.decodeIfPresent(Double.self, forKey: .downlinkMbps)
        self.effectiveType = try container.decodeIfPresent(EventInputNetworkEffectiveType.self, forKey: .effectiveType)
        self.rttMs = try container.decodeIfPresent(Int.self, forKey: .rttMs)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.downlinkMbps, forKey: .downlinkMbps)
        try container.encodeIfPresent(self.effectiveType, forKey: .effectiveType)
        try container.encodeIfPresent(self.rttMs, forKey: .rttMs)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case downlinkMbps = "downlink_mbps"
        case effectiveType = "effective_type"
        case rttMs = "rtt_ms"
    }
}
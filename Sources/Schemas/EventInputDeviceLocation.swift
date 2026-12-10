import Foundation

/// Where the device was when the event happened, as its location services report it. Send it only after the person allows location access. Whop sets the location of the IP address itself.
public struct EventInputDeviceLocation: Codable, Hashable, Sendable {
    /// The radius around the point, in meters, that holds the true position, as the device estimates it.
    public let accuracyMeters: Double?
    /// Degrees north of the equator.
    public let latitude: Double
    /// Degrees east of the prime meridian.
    public let longitude: Double
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        accuracyMeters: Double? = nil,
        latitude: Double,
        longitude: Double,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.accuracyMeters = accuracyMeters
        self.latitude = latitude
        self.longitude = longitude
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.accuracyMeters = try container.decodeIfPresent(Double.self, forKey: .accuracyMeters)
        self.latitude = try container.decode(Double.self, forKey: .latitude)
        self.longitude = try container.decode(Double.self, forKey: .longitude)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.accuracyMeters, forKey: .accuracyMeters)
        try container.encode(self.latitude, forKey: .latitude)
        try container.encode(self.longitude, forKey: .longitude)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case accuracyMeters = "accuracy_meters"
        case latitude
        case longitude
    }
}
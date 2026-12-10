import Foundation

/// The device that ran the client.
public struct EventInputDevice: Codable, Hashable, Sendable {
    /// The number of logical processors that the client can use.
    public let hardwareConcurrency: Int?
    /// An ID that the client makes and keeps on the device.
    public let id: String?
    /// The BCP 47 language tag, such as `en-US`.
    public let locale: String?
    /// Where the device was when the event happened, as its location services report it. Send it only after the person allows location access. Whop sets the location of the IP address itself.
    public let location: EventInputDeviceLocation?
    /// The memory of the device, in gigabytes.
    public let memoryGb: Double?
    /// The hardware model, such as `iPhone16,2`.
    public let model: String?
    /// The operating system, such as `iOS`, `Android`, `macOS` or `Windows`.
    public let os: String?
    /// The version of the operating system.
    public let osVersion: String?
    /// The height of the screen, in logical pixels.
    public let screenHeight: Int?
    /// The width of the screen, in logical pixels.
    public let screenWidth: Int?
    /// The IANA time zone, such as `America/New_York`.
    public let timezone: String?
    /// The `User-Agent` header of the client. When a client sends the event with no credential, Whop reads it from the request if you leave it out.
    public let userAgent: String?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        hardwareConcurrency: Int? = nil,
        id: String? = nil,
        locale: String? = nil,
        location: EventInputDeviceLocation? = nil,
        memoryGb: Double? = nil,
        model: String? = nil,
        os: String? = nil,
        osVersion: String? = nil,
        screenHeight: Int? = nil,
        screenWidth: Int? = nil,
        timezone: String? = nil,
        userAgent: String? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.hardwareConcurrency = hardwareConcurrency
        self.id = id
        self.locale = locale
        self.location = location
        self.memoryGb = memoryGb
        self.model = model
        self.os = os
        self.osVersion = osVersion
        self.screenHeight = screenHeight
        self.screenWidth = screenWidth
        self.timezone = timezone
        self.userAgent = userAgent
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.hardwareConcurrency = try container.decodeIfPresent(Int.self, forKey: .hardwareConcurrency)
        self.id = try container.decodeIfPresent(String.self, forKey: .id)
        self.locale = try container.decodeIfPresent(String.self, forKey: .locale)
        self.location = try container.decodeIfPresent(EventInputDeviceLocation.self, forKey: .location)
        self.memoryGb = try container.decodeIfPresent(Double.self, forKey: .memoryGb)
        self.model = try container.decodeIfPresent(String.self, forKey: .model)
        self.os = try container.decodeIfPresent(String.self, forKey: .os)
        self.osVersion = try container.decodeIfPresent(String.self, forKey: .osVersion)
        self.screenHeight = try container.decodeIfPresent(Int.self, forKey: .screenHeight)
        self.screenWidth = try container.decodeIfPresent(Int.self, forKey: .screenWidth)
        self.timezone = try container.decodeIfPresent(String.self, forKey: .timezone)
        self.userAgent = try container.decodeIfPresent(String.self, forKey: .userAgent)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.hardwareConcurrency, forKey: .hardwareConcurrency)
        try container.encodeIfPresent(self.id, forKey: .id)
        try container.encodeIfPresent(self.locale, forKey: .locale)
        try container.encodeIfPresent(self.location, forKey: .location)
        try container.encodeIfPresent(self.memoryGb, forKey: .memoryGb)
        try container.encodeIfPresent(self.model, forKey: .model)
        try container.encodeIfPresent(self.os, forKey: .os)
        try container.encodeIfPresent(self.osVersion, forKey: .osVersion)
        try container.encodeIfPresent(self.screenHeight, forKey: .screenHeight)
        try container.encodeIfPresent(self.screenWidth, forKey: .screenWidth)
        try container.encodeIfPresent(self.timezone, forKey: .timezone)
        try container.encodeIfPresent(self.userAgent, forKey: .userAgent)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case hardwareConcurrency = "hardware_concurrency"
        case id
        case locale
        case location
        case memoryGb = "memory_gb"
        case model
        case os
        case osVersion = "os_version"
        case screenHeight = "screen_height"
        case screenWidth = "screen_width"
        case timezone
        case userAgent = "user_agent"
    }
}
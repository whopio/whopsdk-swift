import Foundation

public struct AppMigratedFromWebsite: Codable, Hashable, Sendable {
    /// Milliseconds this website's draft took to send its home page from Whop's servers, timed alongside `source_load_ms`. `null` while `building` or when it could not be timed.
    public let loadMs: Nullable<Int>
    /// Milliseconds the owner's own website took to send its home page from Whop's servers, the middle of five timings taken after two warm-up loads. `null` while `building` or when it could not be timed.
    public let sourceLoadMs: Nullable<Int>
    /// The address of the owner's own website that Whop rebuilt this website from, such as `https://shop.example.com`.
    public let sourceUrl: String
    /// `building` while Whop is still rebuilding the site, `ready` once the rebuilt site is drafted and waiting for the owner to publish it.
    public let status: AppMigratedFromWebsiteStatus
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        loadMs: Nullable<Int>,
        sourceLoadMs: Nullable<Int>,
        sourceUrl: String,
        status: AppMigratedFromWebsiteStatus,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.loadMs = loadMs
        self.sourceLoadMs = sourceLoadMs
        self.sourceUrl = sourceUrl
        self.status = status
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.loadMs = try container.decode(Nullable<Int>.self, forKey: .loadMs)
        self.sourceLoadMs = try container.decode(Nullable<Int>.self, forKey: .sourceLoadMs)
        self.sourceUrl = try container.decode(String.self, forKey: .sourceUrl)
        self.status = try container.decode(AppMigratedFromWebsiteStatus.self, forKey: .status)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.loadMs, forKey: .loadMs)
        try container.encode(self.sourceLoadMs, forKey: .sourceLoadMs)
        try container.encode(self.sourceUrl, forKey: .sourceUrl)
        try container.encode(self.status, forKey: .status)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case loadMs = "load_ms"
        case sourceLoadMs = "source_load_ms"
        case sourceUrl = "source_url"
        case status
    }
}
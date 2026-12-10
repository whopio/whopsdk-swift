import Foundation

/// The library that built the event.
public struct EventInputSource: Codable, Hashable, Sendable {
    /// The name of the library, such as `whop-pixel`.
    public let library: String?
    /// The version of the library.
    public let libraryVersion: String?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        library: String? = nil,
        libraryVersion: String? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.library = library
        self.libraryVersion = libraryVersion
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.library = try container.decodeIfPresent(String.self, forKey: .library)
        self.libraryVersion = try container.decodeIfPresent(String.self, forKey: .libraryVersion)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.library, forKey: .library)
        try container.encodeIfPresent(self.libraryVersion, forKey: .libraryVersion)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case library
        case libraryVersion = "library_version"
    }
}
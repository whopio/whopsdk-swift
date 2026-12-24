import Foundation

public struct RecommendedActionSeoChange: Codable, Hashable, Sendable {
    /// What search engines read on the drafted page.
    public let after: RecommendedActionSeoPage
    /// What search engines read on the live page.
    public let before: RecommendedActionSeoPage
    /// Path of the page, such as `/pricing`.
    public let path: String
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        after: RecommendedActionSeoPage,
        before: RecommendedActionSeoPage,
        path: String,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.after = after
        self.before = before
        self.path = path
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.after = try container.decode(RecommendedActionSeoPage.self, forKey: .after)
        self.before = try container.decode(RecommendedActionSeoPage.self, forKey: .before)
        self.path = try container.decode(String.self, forKey: .path)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.after, forKey: .after)
        try container.encode(self.before, forKey: .before)
        try container.encode(self.path, forKey: .path)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case after
        case before
        case path
    }
}
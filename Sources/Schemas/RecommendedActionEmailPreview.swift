import Foundation

public struct RecommendedActionEmailPreview: Codable, Hashable, Sendable {
    /// The email's HTML, as rendered for one of the account's members when the action was written.
    public let html: String
    /// The line an inbox shows after the subject. `null` when the email has none.
    public let preheader: Nullable<String>
    /// The email's subject line, as rendered for one of the account's members.
    public let subject: String
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        html: String,
        preheader: Nullable<String>,
        subject: String,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.html = html
        self.preheader = preheader
        self.subject = subject
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.html = try container.decode(String.self, forKey: .html)
        self.preheader = try container.decode(Nullable<String>.self, forKey: .preheader)
        self.subject = try container.decode(String.self, forKey: .subject)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.html, forKey: .html)
        try container.encode(self.preheader, forKey: .preheader)
        try container.encode(self.subject, forKey: .subject)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case html
        case preheader
        case subject
    }
}
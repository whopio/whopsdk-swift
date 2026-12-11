import Foundation

public struct RecommendedActionBlastPreview: Codable, Hashable, Sendable {
    /// The audience and recipient count prepared for approval.
    public let audience: RecommendedActionBlastAudience
    /// The final email, or null for a chat message.
    public let email: Nullable<RecommendedActionEmailPreview>
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        audience: RecommendedActionBlastAudience,
        email: Nullable<RecommendedActionEmailPreview>,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.audience = audience
        self.email = email
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.audience = try container.decode(RecommendedActionBlastAudience.self, forKey: .audience)
        self.email = try container.decode(Nullable<RecommendedActionEmailPreview>.self, forKey: .email)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.audience, forKey: .audience)
        try container.encode(self.email, forKey: .email)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case audience
        case email
    }
}
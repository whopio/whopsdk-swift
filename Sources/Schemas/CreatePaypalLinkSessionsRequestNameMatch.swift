import Foundation

/// Name matching for this PayPal login session on a business account.
public struct CreatePaypalLinkSessionsRequestNameMatch: Codable, Hashable, Sendable {
    /// Minimum name match score on a scale from 0 to 1. Use a higher value for a stricter match. Only applies when `on_mismatch` is `reject`.
    public let minimumSimilarity: Double?
    /// Use `reject` to require a name match or `accept` to skip matching for this session.
    public let onMismatch: CreatePaypalLinkSessionsRequestNameMatchOnMismatch
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        minimumSimilarity: Double? = nil,
        onMismatch: CreatePaypalLinkSessionsRequestNameMatchOnMismatch,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.minimumSimilarity = minimumSimilarity
        self.onMismatch = onMismatch
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.minimumSimilarity = try container.decodeIfPresent(Double.self, forKey: .minimumSimilarity)
        self.onMismatch = try container.decode(CreatePaypalLinkSessionsRequestNameMatchOnMismatch.self, forKey: .onMismatch)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.minimumSimilarity, forKey: .minimumSimilarity)
        try container.encode(self.onMismatch, forKey: .onMismatch)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case minimumSimilarity = "minimum_similarity"
        case onMismatch = "on_mismatch"
    }
}
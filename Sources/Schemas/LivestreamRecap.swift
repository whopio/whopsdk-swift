import Foundation

public struct LivestreamRecap: Codable, Hashable, Sendable {
    /// Chat activity during the livestream. Only callers with the `livestream:moderate` permission get it. `null` for other callers, while `status` is `pending`, before the livestream ends, or when the recap could not be started.
    public let chat: Nullable<LivestreamRecapChat>
    public let moments: [LivestreamRecapMoment]
    /// `pending` while the recap is being generated and `ready` once it is. `unavailable` when the livestream has not ended, had no chat, or the recap could not be started. Retrieve the livestream again later while it is `pending`, or to retry a recap that could not be started.
    public let status: LivestreamRecapStatus
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        chat: Nullable<LivestreamRecapChat>,
        moments: [LivestreamRecapMoment],
        status: LivestreamRecapStatus,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.chat = chat
        self.moments = moments
        self.status = status
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.chat = try container.decode(Nullable<LivestreamRecapChat>.self, forKey: .chat)
        self.moments = try container.decode([LivestreamRecapMoment].self, forKey: .moments)
        self.status = try container.decode(LivestreamRecapStatus.self, forKey: .status)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.chat, forKey: .chat)
        try container.encode(self.moments, forKey: .moments)
        try container.encode(self.status, forKey: .status)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case chat
        case moments
        case status
    }
}
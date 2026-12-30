import Foundation

public struct AutomationStepHandwrittenCardConfig: Codable, Hashable, Sendable {
    /// The design for the front of the card, as `external_message.design_id` on `POST /messages` takes it. Needed to publish.
    public let designId: Nullable<String>
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        designId: Nullable<String>,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.designId = designId
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.designId = try container.decode(Nullable<String>.self, forKey: .designId)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.designId, forKey: .designId)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case designId = "design_id"
    }
}